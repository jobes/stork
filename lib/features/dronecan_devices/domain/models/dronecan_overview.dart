import 'package:flutter/foundation.dart';

import '../../../../core/models/cannelloni_traffic_statistics.dart';

@immutable
class DroneCanOverview {
  const DroneCanOverview({
    required this.connected,
    this.gatewayName,
    this.gatewayIp,
    this.gatewayPort,
    this.localPort,
    this.nodeId,
    this.traffic = const CannelloniTrafficStatistics(),
    this.sentBytesPerSecond = 0,
    this.receivedBytesPerSecond = 0,
  });

  final bool connected;
  final String? gatewayName;
  final String? gatewayIp;
  final int? gatewayPort;
  final int? localPort;
  final int? nodeId;
  final CannelloniTrafficStatistics traffic;
  final double sentBytesPerSecond;
  final double receivedBytesPerSecond;

  /// Rates use the actual sample duration and never span gateway sessions.
  DroneCanOverview measuredSince(DroneCanOverview previous, Duration elapsed) {
    final sameSession =
        gatewayIp == previous.gatewayIp &&
        gatewayPort == previous.gatewayPort &&
        traffic.startedAt == previous.traffic.startedAt;
    double rate(int before, int after) =>
        !sameSession || elapsed.inMicroseconds <= 0 || after < before
        ? 0
        : (after - before) *
              Duration.microsecondsPerSecond /
              elapsed.inMicroseconds;
    return DroneCanOverview(
      connected: connected,
      gatewayName: gatewayName,
      gatewayIp: gatewayIp,
      gatewayPort: gatewayPort,
      localPort: localPort,
      nodeId: nodeId,
      traffic: traffic,
      sentBytesPerSecond: rate(previous.traffic.sentBytes, traffic.sentBytes),
      receivedBytesPerSecond: rate(
        previous.traffic.receivedBytes,
        traffic.receivedBytes,
      ),
    );
  }
}
