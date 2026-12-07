import 'dart:typed_data';

/// An accepted broadcast with an owned payload; service transfers are excluded.
class DroneCanBroadcast {
  const DroneCanBroadcast({
    required this.receivedAt,
    required this.nodeId,
    required this.dataTypeId,
    required this.payload,
  });
  final DateTime receivedAt;
  final int nodeId;
  final int dataTypeId;
  final Uint8List payload;
}
