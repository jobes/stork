import 'dart:async';
import 'dart:typed_data';

import 'package:stork/core/models/dronecan_transfer.dart';
import 'package:stork/core/native/dronecan/node_status.dart';
import 'package:stork/core/services/dronecan_type_catalog.dart';
import 'package:stork/features/dronecan_devices/data/repositories/dronecan_messages_repository_impl.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_message_log.dart';
import 'package:stork/features/dronecan_devices/domain/repositories/dronecan_messages_repository.dart';

final messageTestTime = DateTime(2026, 12, 6, 14, 30, 12, 123);
DroneCanTransfer messageTestTransfer({
  int id = 341,
  int source = 7,
  int? destination,
  DroneCanTransferKind kind = DroneCanTransferKind.broadcast,
  DateTime? at,
  Uint8List? payload,
}) => DroneCanTransfer(
  receivedAt: at ?? messageTestTime,
  sourceNodeId: source,
  destinationNodeId: destination,
  dataTypeId: id,
  kind: kind,
  transferId: 3,
  priority: 16,
  integrity: (payload?.length ?? 0) > 7
      ? DroneCanTransferIntegrity.verified
      : DroneCanTransferIntegrity.singleFrame,
  payload:
      payload ??
      NodeStatus(
        uptimeSec: 123,
        health: NodeHealth.ok,
        mode: NodeMode.operational,
      ).toPayload(),
);

class FakeDroneCanMessagesRepository implements DroneCanMessagesRepository {
  FakeDroneCanMessagesRepository([this.initial = const []]);
  final List<DroneCanTransfer> initial;
  final changes = StreamController<DroneCanTransfer>.broadcast(sync: true);
  @override
  Stream<DroneCanTransfer> watch() => Stream.multi((controller) {
    final sub = changes.stream.listen(
      controller.add,
      onError: controller.addError,
    );
    controller.onCancel = sub.cancel;
    for (final t in initial) {
      controller.add(t);
    }
  });
  @override
  String? nameOf(DroneCanTransfer t) =>
      droneCanType(t.dataTypeId, t.kind)?.name;
  @override
  DroneCanMessageDetails decode(DroneCanTransfer t) => decodeDroneCanMessage(t);
}
