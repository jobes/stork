import 'dart:typed_data';

import '../../../../core/native/dronecan/bit_writer.dart';
import '../../../../core/native/dronecan/dronecan_message.dart';
import '../../../../core/native/dronecan/fuel_tank_status.dart';
import '../../../../core/native/dronecan/ice_status.dart';
import '../../../../core/native/dronecan/indicated_airspeed.dart';
import '../../../../core/native/dronecan/stork_engine_rpm.dart';
import '../../../../core/services/cannelloni_service_io.dart';
import '../../domain/models/dronecan_generator.dart';
import '../../domain/repositories/dronecan_generator_repository.dart';

class DroneCanGeneratorRepositoryImpl implements DroneCanGeneratorRepository {
  DroneCanGeneratorRepositoryImpl(this._transport);
  final CannelloniService _transport;

  @override
  Stream<DroneCanGeneratorConnection> watchConnection() =>
      Stream<DroneCanGeneratorConnection>.multi((controller) {
        void emit() => controller.add(
          DroneCanGeneratorConnection(
            nodeId: _transport.localNodeId,
            gateway: _transport.gatewayAddress,
          ),
        );
        final subscription = _transport.localNodeIdEvents.listen(
          (nodeId) => controller.add(
            DroneCanGeneratorConnection(
              nodeId: nodeId,
              gateway: _transport.gatewayAddress,
            ),
          ),
          onError: controller.addError,
        );
        controller.onCancel = subscription.cancel;
        emit();
      });

  @override
  DroneCanGeneratedMessage prepare(
    DroneCanMessageTemplate template,
    Map<String, String> values,
  ) => encodeDroneCanTestMessage(template, values);

  @override
  void send(DroneCanGeneratedMessage message) =>
      _transport.sendTestBroadcast(_GeneratedBroadcast(message));
}

class _GeneratedBroadcast implements DroneCanRequestResponseMessage {
  _GeneratedBroadcast(this.message);
  final DroneCanGeneratedMessage message;
  @override
  int get id => message.id;
  @override
  int get signature => message.signature;
  @override
  bool get isService => false;
  @override
  Uint8List toPayload() => message.payload;
}

/// Encodes complete DSDL payloads; custom mode accepts an already encoded
/// transfer payload, without CAN frame headers, CRC or transfer tail bytes.
DroneCanGeneratedMessage encodeDroneCanTestMessage(
  DroneCanMessageTemplate template,
  Map<String, String> values,
) {
  int integer(String field, int max) {
    final value = int.tryParse(values[field]?.trim() ?? '');
    if (value == null || value < 0 || value > max) {
      throw DroneCanGeneratorValidation(field);
    }
    return value;
  }

  double real(String field, {double min = 0, double max = 3.402823466e38}) {
    final value = double.tryParse(
      (values[field] ?? '').trim().replaceAll(',', '.'),
    );
    if (value == null || !value.isFinite || value < min || value > max) {
      throw DroneCanGeneratorValidation(field);
    }
    return value;
  }

  double optionalReal(String field, {double min = 0, double max = 65504}) {
    final text = (values[field] ?? '').trim();
    if (text.isEmpty || text.toLowerCase() == 'nan') return double.nan;
    return real(field, min: min, max: max);
  }

  double temperature(String field) =>
      optionalReal(field, min: -273.15, max: 65504 - 273.15) + 273.15;

  final writer = BitWriter(Uint8List(35 + 10 * IceStatus.maxCylinders));
  switch (template) {
    case DroneCanMessageTemplate.engineRpm:
      writer.writeUint(integer('state', 3), 2);
      writer.writeUint(integer('ecu_index', 63), 6);
      writer.writeUint(integer('engine_load_percent', 100), 7);
      writer.writeUint(integer('engine_speed_rpm', 131071), 17);
      writer.writeUint(integer('throttle_position_percent', 100), 7);
      return DroneCanGeneratedMessage(
        id: StorkEngineRpm.messageId,
        signature: StorkEngineRpm.messageSignature,
        payload: writer.toPayload(),
      );
    case DroneCanMessageTemplate.engineStatus:
      final cylinderCount = integer('cylinder_count', IceStatus.maxCylinders);
      writer.writeUint(integer('state', 3), 2);
      writer.writeUint(integer('flags', (1 << 30) - 1), 30);
      writer.skip(16);
      writer.writeUint(integer('engine_load_percent', 100), 7);
      writer.writeUint(integer('engine_speed_rpm', 131071), 17);
      writer.writeUint(_float16(optionalReal('spark_dwell_time_ms')), 16);
      writer.writeUint(_float16(optionalReal('atmospheric_pressure_kpa')), 16);
      writer.writeUint(
        _float16(optionalReal('intake_manifold_pressure_kpa')),
        16,
      );
      writer.writeUint(
        _float16(temperature('intake_manifold_temperature')),
        16,
      );
      writer.writeUint(_float16(temperature('coolant_temperature')), 16);
      writer.writeUint(_float16(optionalReal('oil_pressure')), 16);
      writer.writeUint(_float16(temperature('oil_temperature')), 16);
      writer.writeUint(_float16(optionalReal('fuel_pressure')), 16);
      writer.writeFloat32(
        optionalReal('fuel_consumption_rate_cm3pm', max: 3.4028234663852886e38),
      );
      writer.writeFloat32(
        optionalReal(
          'estimated_consumed_fuel_volume_cm3',
          max: 3.4028234663852886e38,
        ),
      );
      writer.writeUint(integer('throttle_position_percent', 100), 7);
      writer.writeUint(integer('ecu_index', 63), 6);
      writer.writeUint(integer('spark_plug_usage', 7), 3);
      // Tail-array optimization: append cylinder records without a count prefix.
      for (var cylinder = 1; cylinder <= cylinderCount; cylinder++) {
        writer.writeUint(
          _float16(optionalReal('ignition_timing_deg_$cylinder', min: -65504)),
          16,
        );
        writer.writeUint(
          _float16(optionalReal('injection_time_ms_$cylinder')),
          16,
        );
        writer.writeUint(_float16(temperature('cht_$cylinder')), 16);
        writer.writeUint(_float16(temperature('egt_$cylinder')), 16);
        writer.writeUint(
          _float16(optionalReal('lambda_coefficient_$cylinder')),
          16,
        );
      }
      return DroneCanGeneratedMessage(
        id: IceStatus.messageId,
        signature: IceStatus.messageSignature,
        payload: writer.toPayload(),
      );
    case DroneCanMessageTemplate.airspeed:
      writer.writeUint(_float16(real('indicated_airspeed', max: 65504)), 16);
      writer.writeUint(
        _float16(real('indicated_airspeed_variance', max: 65504)),
        16,
      );
      return DroneCanGeneratedMessage(
        id: IndicatedAirspeed.messageId,
        signature: IndicatedAirspeed.messageSignature,
        payload: writer.toPayload(),
      );
    case DroneCanMessageTemplate.fuel:
      writer.skip(9);
      writer.writeUint(integer('available_fuel_volume_percent', 100), 7);
      writer.writeFloat32(real('available_fuel_volume_cm3'));
      writer.writeFloat32(real('fuel_consumption_rate_cm3pm'));
      writer.writeUint(_float16(real('fuel_temperature', max: 65504)), 16);
      writer.writeUint(integer('fuel_tank_id', 255), 8);
      return DroneCanGeneratedMessage(
        id: FuelTankStatus.messageId,
        signature: FuelTankStatus.messageSignature,
        payload: writer.toPayload(),
      );
    case DroneCanMessageTemplate.custom:
      final id = integer('id', 65535);
      final signatureText = (values['signature'] ?? '').trim().replaceFirst(
        RegExp(r'^0[xX]'),
        '',
      );
      if (!RegExp(r'^[0-9a-fA-F]{1,16}$').hasMatch(signatureText)) {
        throw const DroneCanGeneratorValidation('signature');
      }
      // Preserve unsigned signatures with bit 63 set in the native int64.
      final signature = BigInt.parse(
        signatureText,
        radix: 16,
      ).toSigned(64).toInt();
      final hex = (values['payload'] ?? '').replaceAll(RegExp(r'\s'), '');
      if (hex.length.isOdd ||
          hex.length > 2046 ||
          !RegExp(r'^[0-9a-fA-F]*$').hasMatch(hex)) {
        throw const DroneCanGeneratorValidation('payload');
      }
      return DroneCanGeneratedMessage(
        id: id,
        signature: signature,
        payload: [
          for (var i = 0; i < hex.length; i += 2)
            int.parse(hex.substring(i, i + 2), radix: 16),
        ],
      );
  }
}

/// Signed finite binary16 or canonical NaN, rounded to nearest with ties to
/// even. Range validation happens before encoding.
int _float16(double value) {
  if (value.isNaN) return 0x7e00;
  if (value.isNegative) return 0x8000 | _float16(-value);
  final bits = (ByteData(4)..setFloat32(0, value)).getUint32(0);
  final exponent = ((bits >> 23) & 0xff) - 127;
  if (exponent < -14) {
    final scaled = value * 16777216; // 2^24, the binary16 subnormal quantum.
    return _roundEven(scaled);
  }
  final significand = value / _powerOfTwo(exponent - 10);
  final rounded = _roundEven(significand);
  return ((exponent + 15) << 10) + rounded - 1024;
}

int _roundEven(double value) {
  final lower = value.floor();
  final fraction = value - lower;
  return fraction > 0.5 || (fraction == 0.5 && lower.isOdd) ? lower + 1 : lower;
}

double _powerOfTwo(int exponent) =>
    (ByteData(8)..setUint64(0, (exponent + 1023) << 52)).getFloat64(0);
