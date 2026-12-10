import 'dart:typed_data';

enum DroneCanTransferKind { broadcast, request, response }

enum DroneCanTransferIntegrity { singleFrame, verified, unverified, invalid }

/// Passive observation of a complete transfer, including services for other
/// nodes. This stream is diagnostic and never drives flight telemetry.
class DroneCanTransfer {
  const DroneCanTransfer({
    required this.receivedAt,
    required this.sourceNodeId,
    required this.destinationNodeId,
    required this.dataTypeId,
    required this.kind,
    required this.transferId,
    required this.priority,
    required this.payload,
    required this.integrity,
    this.canFd = false,
  });
  final DateTime receivedAt;
  final int sourceNodeId;

  /// Null is the broadcast destination (All).
  final int? destinationNodeId;
  final int dataTypeId, transferId, priority;
  final DroneCanTransferKind kind;
  final DroneCanTransferIntegrity integrity;
  final Uint8List payload;
  final bool canFd;
}
