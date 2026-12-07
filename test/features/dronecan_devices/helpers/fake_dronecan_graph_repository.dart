import 'dart:async';

import 'package:stork/features/dronecan_devices/domain/models/dronecan_graph.dart';
import 'package:stork/features/dronecan_devices/domain/repositories/dronecan_graph_repository.dart';

final graphTestTime = DateTime(2026, 12, 6, 14, 30);
DroneCanGraphFrame graphTestFrame({
  DateTime? at,
  int node = 7,
  int ecu = 0,
  double? rpm = 2500,
  double? cht = 150,
}) => DroneCanGraphFrame(
  at: at ?? graphTestTime,
  nodeId: node,
  typeId: 1120,
  name: 'Engine status',
  instance: 'ECU $ecu',
  values: [
    DroneCanGraphValue('engine_speed_rpm', 'rpm', rpm),
    DroneCanGraphValue('cylinders[0].cylinder_head_temperature', '°C', cht),
  ],
);

class FakeDroneCanGraphRepository implements DroneCanGraphRepository {
  final changes = StreamController<DroneCanGraphFrame?>.broadcast(sync: true);
  @override
  Stream<DroneCanGraphFrame?> watch() => Stream.multi((controller) {
    final sub = changes.stream.listen(
      controller.add,
      onError: controller.addError,
    );
    controller.onCancel = sub.cancel;
    controller.add(graphTestFrame());
  });
}
