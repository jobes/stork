import 'dart:math' as math;

import '../../../../core/models/dronecan_broadcast.dart';
import '../../../../core/models/dronecan_transfer.dart';
import '../../../../core/native/dronecan/dronecan_broadcast_decoder.dart';
import '../../../../core/native/dronecan/dronecan_type_catalog.dart';
import '../../../../core/native/dronecan/fix2.dart';
import '../../../../core/native/dronecan/fuel_tank_status.dart';
import '../../../../core/services/cannelloni_service_io.dart';
import '../../domain/models/dronecan_graph.dart';
import '../../domain/repositories/dronecan_graph_repository.dart';

class DroneCanGraphRepositoryImpl implements DroneCanGraphRepository {
  const DroneCanGraphRepositoryImpl(this.service);
  final CannelloniService service;

  @override
  Stream<DroneCanGraphFrame?> watch() =>
      service.broadcastEvents.expand((event) {
        if (event == null) return <DroneCanGraphFrame?>[null];
        final frame = decodeDroneCanGraphFrame(event);
        return frame == null ? <DroneCanGraphFrame?>[] : [frame];
      });
}

/// Numeric projection of the same decoded fields used by Messages. Derived
/// GNSS values are computed explicitly, independently of flight telemetry.
DroneCanGraphFrame? decodeDroneCanGraphFrame(DroneCanBroadcast event) {
  final type = droneCanType(event.dataTypeId, DroneCanTransferKind.broadcast);
  if (type?.graphName == null) return null;
  try {
    final fields = decodeDroneCanBroadcastFields(
      event.dataTypeId,
      event.payload,
    );
    final raw = {for (final field in fields) field.name: field.value};
    final values = <DroneCanGraphValue>[];
    void add(String name, num? value, [String unit = '']) {
      final v = value?.toDouble();
      values.add(
        DroneCanGraphValue(name, unit, v?.isFinite == true ? v : null),
      );
    }

    for (final field in fields) {
      if (field.value != null && field.value is! num) continue;
      final unavailableFuel =
          event.dataTypeId == FuelTankStatus.messageId &&
          field.name == 'available_fuel_volume_percent' &&
          field.value == 127;
      add(field.name, unavailableFuel ? null : field.value as num?, field.unit);
    }
    if (event.dataTypeId == Fix2.messageId) {
      double number(String name) => (raw[name] as num).toDouble();
      final hasValidFix = raw['status'] == 2 || raw['status'] == 3;
      add(
        'latitude',
        hasValidFix ? number('latitude_deg_1e8') / 1e8 : null,
        '°',
      );
      add(
        'longitude',
        hasValidFix ? number('longitude_deg_1e8') / 1e8 : null,
        '°',
      );
      add('altitude', hasValidFix ? number('height_msl_mm') / 1000 : null, 'm');
      final north = number('ned_velocity[0]'), east = number('ned_velocity[1]');
      final speed = math.sqrt(north * north + east * east);
      add('ground_speed', speed, 'm/s');
      add(
        'heading',
        north.isFinite && east.isFinite && speed > .2
            ? (math.atan2(east, north) * 180 / math.pi) % 360
            : null,
        '°',
      );
      add('satellites', number('sats_used'));
      final covariance = [
        for (final field in fields)
          if (field.name.startsWith('covariance[')) field.value as double,
      ];
      // Six entries encode the N/E/D position and velocity diagonal. A full
      // 6x6 matrix interleaves position, velocity and their cross-covariance.
      // Other representations remain available under their raw DSDL names.
      final position = <double>[], velocity = <double>[];
      if (covariance.length == 6) {
        position.addAll(covariance.take(3));
        velocity.addAll(covariance.skip(3));
      } else if (covariance.length == 36) {
        for (var row = 0; row < 3; row++) {
          for (var column = 0; column < 3; column++) {
            position.add(covariance[row * 6 + column]);
            velocity.add(covariance[(row + 3) * 6 + column + 3]);
          }
        }
      }
      for (var i = 0; i < position.length; i++) {
        add('position_covariance[$i]', position[i], 'm²');
      }
      for (var i = 0; i < velocity.length; i++) {
        add('velocity_covariance[$i]', velocity[i], '(m/s)²');
      }
      final northVariance = position.isEmpty ? null : position[0];
      final eastVariance = position.isEmpty
          ? null
          : position[position.length == 3 ? 1 : 4];
      final downVariance = position.isEmpty ? null : position.last;
      double? deviation(double? variance) =>
          variance != null && variance >= 0 ? math.sqrt(variance) : null;
      add(
        'horizontal_accuracy',
        deviation(
          northVariance == null ||
                  eastVariance == null ||
                  northVariance < 0 ||
                  eastVariance < 0
              ? null
              : northVariance + eastVariance,
        ),
        'm',
      );
      add('vertical_accuracy', deviation(downVariance), 'm');
    }
    final instance = type!.instanceField == null
        ? ''
        : '${type.instanceLabel} ${(raw[type.instanceField] as num).toInt() + type.instanceOffset}';
    return DroneCanGraphFrame(
      at: event.receivedAt,
      nodeId: event.nodeId,
      typeId: event.dataTypeId,
      name: type.graphName!,
      instance: instance,
      values: values,
    );
  } on FormatException {
    return null;
  } on RangeError {
    return null;
  }
}
