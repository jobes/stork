import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/native/dronecan/fuel_tank_status.dart';
import 'package:stork/core/native/dronecan/ice_status.dart';
import 'package:stork/core/native/dronecan/indicated_airspeed.dart';
import 'package:stork/core/native/dronecan/stork_engine_rpm.dart';
import 'package:stork/features/dronecan_devices/data/repositories/dronecan_generator_repository_impl.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_generator.dart';

void main() {
  test('RPM payload is decoded with the requested fields', () {
    final message = encodeDroneCanTestMessage(
      DroneCanMessageTemplate.engineRpm,
      DroneCanMessageTemplate.engineRpm.defaults,
    );
    final rpm = StorkEngineRpm.fromPayload(message.payload);
    expect(message.id, StorkEngineRpm.messageId);
    expect(message.signature, StorkEngineRpm.messageSignature);
    expect(message.payload.length, 5);
    expect(rpm.engineSpeedRpm, 2500);
    expect(rpm.engineLoadPercent, 40);
    expect(rpm.throttlePositionPercent, 35);
    expect(rpm.ecuIndex, 0);
    expect(rpm.state, 2);
    expect(() => message.payload[0] = 0, throwsUnsupportedError);
  });

  test(
    'CHT encodes standard engine status with per-cylinder Kelvin values',
    () {
      final message = encodeDroneCanTestMessage(
        DroneCanMessageTemplate.engineStatus,
        DroneCanMessageTemplate.engineStatus.defaults,
      );
      final status = IceStatus.fromPayload(message.payload);
      expect(message.id, IceStatus.messageId);
      expect(message.signature, IceStatus.messageSignature);
      expect(
        message.payload.length,
        55,
      ); // 35-byte header + 2 TAO cylinder records.
      expect(status.cylinders.length, 2);
      expect(status.cylinderHeadTemperatures.first, closeTo(423.15, 0.13));
      expect(status.cylinderHeadTemperatures.last, closeTo(423.15, 0.13));
      expect(status.ecuIndex, 0);
      expect(status.engineSpeedRpm, 2500);
      expect(status.engineLoadPercent, 40);
      expect(status.throttlePositionPercent, 35);
      expect(status.state, IceStatus.stateRunning);
      expect(status.flags, IceStatus.flagTemperatureSupported);
      expect(status.hasError, false);
      expect(status.oilPressure, null);
      expect(status.oilTemperature, null);
      expect(status.coolantTemperature, null);
      expect(status.fuelConsumptionRateCm3pm, null);
      for (final cylinder in status.cylinders) {
        expect(cylinder.ignitionTimingDeg, null);
        expect(cylinder.injectionTimeMs, null);
        expect(cylinder.exhaustGasTemperature, null);
        expect(cylinder.lambdaCoefficient, null);
      }
    },
  );

  test('CHT supports one through sixteen cylinders and Celsius boundaries', () {
    expect(DroneCanMessageTemplate.maxCylinders, IceStatus.maxCylinders);
    for (final count in [1, 16]) {
      final message = encodeDroneCanTestMessage(
        DroneCanMessageTemplate.engineStatus,
        {
          ...DroneCanMessageTemplate.engineStatus.defaults,
          'cylinder_count': '$count',
          for (var i = 1; i <= count; i++) 'cht_$i': '${100 + i}',
          'cht_1': '-273.15',
          if (count > 1) 'cht_$count': '65230.85',
          'ecu_index': '63',
        },
      );
      final status = IceStatus.fromPayload(message.payload);
      expect(message.payload.length, 35 + 10 * count);
      expect(status.cylinders.length, count);
      expect(status.cylinderHeadTemperatures.first, 0);
      if (count > 1) expect(status.cylinderHeadTemperatures.last, 65504);
      expect(status.ecuIndex, 63);
    }
    final negative = encodeDroneCanTestMessage(
      DroneCanMessageTemplate.engineStatus,
      {...DroneCanMessageTemplate.engineStatus.defaults, 'cht_1': '-10,5'},
    );
    expect(
      IceStatus.fromPayload(negative.payload).cylinderHeadTemperatures.first,
      closeTo(262.65, 0.13),
    );
  });

  test('engine Status rejects invalid counts and out-of-range readings', () {
    for (final values in [
      {'cylinder_count': '-1'},
      {'cylinder_count': '17'},
      {'cylinder_count': '1.5'},
      {'cht_1': 'not a temperature'},
      {'cht_1': 'Infinity'},
      {'cht_1': '-273.16'},
      {'cht_1': '65231'},
    ]) {
      expect(
        () => encodeDroneCanTestMessage(DroneCanMessageTemplate.engineStatus, {
          ...DroneCanMessageTemplate.engineStatus.defaults,
          ...values,
        }),
        throwsA(isA<DroneCanGeneratorValidation>()),
      );
    }
  });

  test('all 1120 fields round-trip with independent cylinder records', () {
    final message = encodeDroneCanTestMessage(
      DroneCanMessageTemplate.engineStatus,
      {
        ...DroneCanMessageTemplate.engineStatus.defaults,
        'state': '3',
        'flags': '0x3fffffff',
        'engine_load_percent': '75',
        'engine_speed_rpm': '4200',
        'spark_dwell_time_ms': '2.5',
        'atmospheric_pressure_kpa': '101.25',
        'intake_manifold_pressure_kpa': '85.5',
        'intake_manifold_temperature': '30',
        'coolant_temperature': '85',
        'oil_pressure': '300',
        'oil_temperature': '95',
        'fuel_pressure': '250',
        'fuel_consumption_rate_cm3pm': '123.5',
        'estimated_consumed_fuel_volume_cm3': '9876.5',
        'throttle_position_percent': '60',
        'ecu_index': '7',
        'spark_plug_usage': '7',
        'cht_1': '150',
        'egt_1': '700',
        'ignition_timing_deg_1': '-15.25',
        'injection_time_ms_1': '3.5',
        'lambda_coefficient_1': '0.875',
        'cht_2': '160',
        'egt_2': '720',
        'ignition_timing_deg_2': '12.5',
        'injection_time_ms_2': '4.25',
        'lambda_coefficient_2': '1.125',
      },
    );
    final status = IceStatus.fromPayload(message.payload);
    expect(status.state, 3);
    expect(status.flags, 0x3fffffff);
    expect(status.engineLoadPercent, 75);
    expect(status.engineSpeedRpm, 4200);
    expect(status.sparkDwellTimeMs, 2.5);
    expect(status.atmosphericPressureKpa, 101.25);
    expect(status.intakeManifoldPressureKpa, 85.5);
    expect(status.intakeManifoldTemperature, closeTo(303.15, 0.13));
    expect(status.coolantTemperature, closeTo(358.15, 0.13));
    expect(status.oilPressure, 300);
    expect(status.oilTemperature, closeTo(368.15, 0.13));
    expect(status.fuelPressure, 250);
    expect(status.fuelConsumptionRateCm3pm, 123.5);
    expect(status.estimatedConsumedFuelVolumeCm3, 9876.5);
    expect(status.throttlePositionPercent, 60);
    expect(status.ecuIndex, 7);
    expect(status.sparkPlugUsage, 7);
    for (final (index, cht, egt, ignition, injection, lambda) in [
      (0, 150, 700, -15.25, 3.5, 0.875),
      (1, 160, 720, 12.5, 4.25, 1.125),
    ]) {
      final cylinder = status.cylinders[index];
      expect(cylinder.cylinderHeadTemperature, closeTo(cht + 273.15, 0.13));
      expect(cylinder.exhaustGasTemperature, closeTo(egt + 273.15, 0.26));
      expect(cylinder.ignitionTimingDeg, ignition);
      expect(cylinder.injectionTimeMs, injection);
      expect(cylinder.lambdaCoefficient, lambda);
    }
  });

  test('1120 supports zero cylinders and optional NaN readings', () {
    final header = encodeDroneCanTestMessage(
      DroneCanMessageTemplate.engineStatus,
      {
        ...DroneCanMessageTemplate.engineStatus.defaults,
        'cylinder_count': '0',
        'spark_dwell_time_ms': 'NaN',
        'cht_1': '',
      },
    );
    expect(header.payload.length, 35);
    final empty = IceStatus.fromPayload(header.payload);
    expect(empty.cylinders, isEmpty);
    expect(empty.sparkDwellTimeMs, null);
    final sensors = encodeDroneCanTestMessage(
      DroneCanMessageTemplate.engineStatus,
      {
        ...DroneCanMessageTemplate.engineStatus.defaults,
        'cht_1': '',
        'egt_1': 'NaN',
        'oil_temperature': '',
        'coolant_temperature': 'nan',
      },
    );
    final status = IceStatus.fromPayload(sensors.payload);
    expect(status.cylinders.first.cylinderHeadTemperature, null);
    expect(status.cylinders.first.exhaustGasTemperature, null);
    expect(status.oilTemperature, null);
    expect(status.coolantTemperature, null);
  });

  test('1120 validates flags, spark usage and all floating sensor ranges', () {
    for (final entry in {
      'flags': ['-1', '1073741824'],
      'spark_plug_usage': ['-1', '8'],
      'spark_dwell_time_ms': ['-1', '65505', 'Infinity'],
      'atmospheric_pressure_kpa': ['-1'],
      'intake_manifold_pressure_kpa': ['65505'],
      'intake_manifold_temperature': ['-273.16'],
      'coolant_temperature': ['65231'],
      'oil_pressure': ['-1'],
      'oil_temperature': ['Infinity'],
      'fuel_pressure': ['65505'],
      'fuel_consumption_rate_cm3pm': ['1e39'],
      'estimated_consumed_fuel_volume_cm3': ['-1'],
      'egt_1': ['65231'],
      'ignition_timing_deg_1': ['-65505', '65505'],
      'injection_time_ms_1': ['-1'],
      'lambda_coefficient_1': ['65505'],
    }.entries) {
      for (final value in entry.value) {
        expect(
          () =>
              encodeDroneCanTestMessage(DroneCanMessageTemplate.engineStatus, {
                ...DroneCanMessageTemplate.engineStatus.defaults,
                entry.key: value,
              }),
          throwsA(
            isA<DroneCanGeneratorValidation>().having(
              (error) => error.field,
              'field',
              entry.key,
            ),
          ),
        );
      }
    }
  });

  test('airspeed has a byte-exact binary16 payload', () {
    final message = encodeDroneCanTestMessage(
      DroneCanMessageTemplate.airspeed,
      DroneCanMessageTemplate.airspeed.defaults,
    );
    expect(message.payload, [0x40, 0x4e, 0, 0]); // 25 m/s, zero variance.
    expect(
      IndicatedAirspeed.fromPayload(message.payload).indicatedAirspeed,
      25,
    );
  });

  test('binary16 handles subnormals, maximum and ties to even', () {
    for (final (value, expected) in [
      ('0', [0, 0]),
      ('0.000000059604644775390625', [1, 0]),
      ('0.0000000298023223876953125', [0, 0]),
      ('0.00006103515625', [0, 4]),
      ('1.00048828125', [0, 0x3c]),
      ('1.00146484375', [2, 0x3c]),
      ('65504', [0xff, 0x7b]),
    ]) {
      final message = encodeDroneCanTestMessage(
        DroneCanMessageTemplate.airspeed,
        {
          ...DroneCanMessageTemplate.airspeed.defaults,
          'indicated_airspeed': value,
        },
      );
      expect(message.payload.take(2), expected, reason: value);
    }
  });

  test('fuel payload includes padding and every field', () {
    final message = encodeDroneCanTestMessage(
      DroneCanMessageTemplate.fuel,
      DroneCanMessageTemplate.fuel.defaults,
    );
    final fuel = FuelTankStatus.fromPayload(message.payload);
    expect(message.payload.length, 13);
    expect(fuel.availableFuelVolumePercent, 50);
    expect(fuel.availableFuelVolumeCm3, 20000);
    expect(fuel.fuelConsumptionRateCm3pm, 100);
    expect(fuel.fuelTemperature, closeTo(293.15, 0.13));
    expect(fuel.fuelTankId, 0);
  });

  test('custom payload accepts a full unsigned signature and whitespace', () {
    final message = encodeDroneCanTestMessage(DroneCanMessageTemplate.custom, {
      'id': '20120',
      'signature': '0xE615F33EF2D8D250',
      'payload': '00 01\nff',
    });
    expect(message.signature, StorkEngineRpm.messageSignature);
    expect(message.payload, [0, 1, 255]);
    expect(message.id, 20120);
  });

  test('rejects invalid numbers and out-of-range values before encoding', () {
    for (final value in ['-1', '131072', '1.2', 'NaN', 'Infinity', '']) {
      expect(
        () => encodeDroneCanTestMessage(DroneCanMessageTemplate.engineRpm, {
          ...DroneCanMessageTemplate.engineRpm.defaults,
          'engine_speed_rpm': value,
        }),
        throwsA(isA<DroneCanGeneratorValidation>()),
        reason: value,
      );
    }
    for (final value in ['65505', 'NaN', 'Infinity', '-1']) {
      expect(
        () => encodeDroneCanTestMessage(DroneCanMessageTemplate.airspeed, {
          ...DroneCanMessageTemplate.airspeed.defaults,
          'indicated_airspeed': value,
        }),
        throwsA(isA<DroneCanGeneratorValidation>()),
        reason: value,
      );
    }
  });

  test('custom validates ID, signature, byte pairs and transfer size', () {
    for (final override in [
      {'id': '65536'},
      {'signature': '10000000000000000'},
      {'signature': 'xyz'},
      {'payload': '0'},
      {'payload': 'zz'},
      {'payload': 'aa' * 1024},
    ]) {
      expect(
        () => encodeDroneCanTestMessage(DroneCanMessageTemplate.custom, {
          'id': '1',
          'signature': '1',
          'payload': '',
          ...override,
        }),
        throwsA(isA<DroneCanGeneratorValidation>()),
      );
    }
    expect(
      encodeDroneCanTestMessage(DroneCanMessageTemplate.custom, {
        'id': '65535',
        'signature': 'ffffffffffffffff',
        'payload': 'aa' * 1023,
      }).payload.length,
      1023,
    );
  });
}
