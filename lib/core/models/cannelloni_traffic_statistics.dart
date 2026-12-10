import 'package:flutter/foundation.dart';

/// Local UDP traffic since gateway selection, retained across reconnects.
@immutable
class CannelloniTrafficStatistics {
  const CannelloniTrafficStatistics({
    this.sentPackets = 0,
    this.receivedPackets = 0,
    this.invalidPackets = 0,
    this.sendErrors = 0,
    this.socketErrors = 0,
    this.sentBytes = 0,
    this.receivedBytes = 0,
    this.startedAt,
    this.lastReceivedAt,
  });

  final int sentPackets;
  final int receivedPackets;
  final int invalidPackets;
  final int sendErrors;
  final int socketErrors;
  final int sentBytes;
  final int receivedBytes;
  final DateTime? startedAt;
  final DateTime? lastReceivedAt;
}
