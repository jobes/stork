import 'dart:typed_data';

import '../dronecan_types.dart';
import '../../models/dronecan_field.dart';

/// Message inspection retains transmitted fields and sentinel values, for both
/// message inspection and numeric graph projections.
List<DroneCanField> decodeDroneCanBroadcastFields(int typeId, Uint8List p) {
  final values = <DroneCanField>[];
  void add(String name, Object? value, [String unit = '']) {
    values.add(DroneCanField(name, value, unit: unit));
  }

  void temperature(String name, double? kelvin) =>
      add(name, kelvin == null ? null : kelvin - 273.15, '°C');
  switch (typeId) {
    case DynamicNodeIdAllocation.messageId:
      if (p.isEmpty || p.length > 17) {
        throw const FormatException('Invalid allocation payload');
      }
      add('node_id', p[0] >> 1);
      add('first_part_of_unique_id', p[0] & 1 != 0);
      add(
        'unique_id',
        p.skip(1).map((b) => b.toRadixString(16).padLeft(2, '0')).join(' '),
      );
    case NodeStatus.messageId:
      final m = NodeStatus.fromPayload(p);
      add('uptime_sec', m.uptimeSec, 's');
      add('health', m.health.value);
      // Telemetry's enum maps reserved modes to offline. Inspection must keep
      // all three transmitted bits, including modes unknown to this app.
      add('mode', (p[4] >> 3) & 7);
      add('sub_mode', p[4] & 7);
      add('vendor_specific_status_code', m.vendorSpecificStatusCode);
    case StorkEngineRpm.messageId:
      final m = StorkEngineRpm.fromPayload(p);
      add('state', m.state);
      add('ecu_index', m.ecuIndex);
      add('engine_speed_rpm', m.engineSpeedRpm, 'rpm');
      add('engine_load_percent', m.engineLoadPercent, '%');
      add('throttle_position_percent', m.throttlePositionPercent, '%');
    case IceStatus.messageId:
      if (p.length < 35 ||
          p.length > 35 + 10 * IceStatus.maxCylinders ||
          (p.length - 35) % 10 != 0) {
        throw const FormatException('Incomplete or oversized cylinder array');
      }
      final m = IceStatus.fromPayload(p);
      add('state', m.state);
      add('flags', m.flags);
      add('ecu_index', m.ecuIndex);
      add('engine_speed_rpm', m.engineSpeedRpm, 'rpm');
      add('engine_load_percent', m.engineLoadPercent, '%');
      add('throttle_position_percent', m.throttlePositionPercent, '%');
      add('spark_plug_usage', m.sparkPlugUsage);
      add('spark_dwell_time_ms', m.sparkDwellTimeMs, 'ms');
      add('atmospheric_pressure_kpa', m.atmosphericPressureKpa, 'kPa');
      add('intake_manifold_pressure_kpa', m.intakeManifoldPressureKpa, 'kPa');
      temperature('intake_manifold_temperature', m.intakeManifoldTemperature);
      temperature('coolant_temperature', m.coolantTemperature);
      temperature('oil_temperature', m.oilTemperature);
      add('oil_pressure', m.oilPressure, 'kPa');
      add('fuel_pressure', m.fuelPressure, 'kPa');
      add('fuel_consumption_rate_cm3pm', m.fuelConsumptionRateCm3pm, 'cm³/min');
      add(
        'estimated_consumed_fuel_volume_cm3',
        m.estimatedConsumedFuelVolumeCm3,
        'cm³',
      );
      add('cylinder_count', m.cylinders.length);
      for (var i = 0; i < m.cylinders.length; i++) {
        final c = m.cylinders[i];
        final prefix = 'cylinders[$i].';
        temperature(
          '${prefix}cylinder_head_temperature',
          c.cylinderHeadTemperature,
        );
        temperature(
          '${prefix}exhaust_gas_temperature',
          c.exhaustGasTemperature,
        );
        add('${prefix}ignition_timing_deg', c.ignitionTimingDeg, '°');
        add('${prefix}injection_time_ms', c.injectionTimeMs, 'ms');
        add('${prefix}lambda_coefficient', c.lambdaCoefficient);
      }
    case IndicatedAirspeed.messageId:
      final m = IndicatedAirspeed.fromPayload(p);
      add('indicated_airspeed', m.indicatedAirspeed, 'm/s');
      add('indicated_airspeed_variance', m.indicatedAirspeedVariance, '(m/s)²');
    case FuelTankStatus.messageId:
      final m = FuelTankStatus.fromPayload(p);
      add('fuel_tank_id', m.fuelTankId);
      add('available_fuel_volume_percent', m.availableFuelVolumePercent, '%');
      add('available_fuel_volume_cm3', m.availableFuelVolumeCm3, 'cm³');
      add('fuel_consumption_rate_cm3pm', m.fuelConsumptionRateCm3pm, 'cm³/min');
      temperature('fuel_temperature', m.fuelTemperature);
    case StaticPressure.messageId:
      final r = BitReader(p);
      add('static_pressure', r.readFloat32(), 'Pa');
      add('static_pressure_variance', r.readFloat16(), 'Pa²');
    case Fix2.messageId:
      final r = BitReader(p);
      add('timestamp', r.readUint(56), 'µs');
      add('gnss_timestamp', r.readUint(56), 'µs');
      add('gnss_time_standard', r.readUint(3));
      r.skip(13);
      add('num_leap_seconds', r.readUint(8));
      add('longitude_deg_1e8', r.readInt(37));
      add('latitude_deg_1e8', r.readInt(37));
      add('height_ellipsoid_mm', r.readInt(27), 'mm');
      add('height_msl_mm', r.readInt(27), 'mm');
      for (var i = 0; i < 3; i++) {
        add('ned_velocity[$i]', r.readFloat32(), 'm/s');
      }
      add('sats_used', r.readUint(6));
      add('status', r.readUint(2));
      add('mode', r.readUint(4));
      add('sub_mode', r.readUint(6));
      void covariance(String prefix) {
        final length = r.readUint(6);
        if (length > 36) {
          throw const FormatException('Invalid covariance length');
        }
        for (var i = 0; i < length; i++) {
          // Covariance can mix position and velocity: retain DSDL values
          // without assigning a single, potentially incorrect unit.
          add('$prefix[$i]', r.readFloat16());
        }
      }
      covariance('covariance');
      add('pdop', r.readFloat16());
      // Classic CAN omits the outer tail-array length. The single nested
      // ECEF item is serialized without TAO, including its covariance length.
      if (p.length * 8 - r.bitOffset >= 8) {
        for (var i = 0; i < 3; i++) {
          add(
            'ecef_position_velocity[0].velocity_xyz[$i]',
            r.readFloat32(),
            'm/s',
          );
        }
        for (var i = 0; i < 3; i++) {
          add(
            'ecef_position_velocity[0].position_xyz_mm[$i]',
            r.readInt(36),
            'mm',
          );
        }
        r.skip(6);
        covariance('ecef_position_velocity[0].covariance');
      }
      if (p.length * 8 - r.bitOffset >= 8) {
        throw const FormatException('Unexpected Fix2 tail');
      }
    case VhfRadioFastStatus.messageId:
      final m = VhfRadioFastStatus.fromPayload(p);
      add('radio_instance', m.radioInstance);
      add('flags', m.flags);
    case VhfRadioFullStatus.messageId:
      final m = VhfRadioFullStatus.fromPayload(p);
      add('radio_instance', m.radioInstance);
      add('flags', m.flags);
      add('active_frequency', m.activeFrequencyKhz, 'kHz');
      add('standby_frequency', m.standbyFrequencyKhz, 'kHz');
      add('volume', m.volume, '%');
      add('squelch', m.squelch, '%');
      add('vox', m.vox, '%');
      add('intercom', m.intercom, '%');
      add('active_station_name', m.activeStationName);
      add('standby_station_name', m.standbyStationName);
      for (var i = 0; i < m.micGain.length; i++) {
        add('mic_gain[$i]', m.micGain[i], '%');
      }
    default:
      throw const FormatException('Unsupported broadcast');
  }

  return values;
}
