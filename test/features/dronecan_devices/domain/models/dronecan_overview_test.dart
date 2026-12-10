import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/models/cannelloni_traffic_statistics.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_overview.dart';

void main() {
  final since = DateTime(2026, 12, 6);
  DroneCanOverview sample(
    int tx,
    int rx, {
    String ip = '192.0.2.1',
    DateTime? start,
  }) => DroneCanOverview(
    connected: true,
    gatewayIp: ip,
    gatewayPort: 2000,
    traffic: CannelloniTrafficStatistics(
      sentBytes: tx,
      receivedBytes: rx,
      startedAt: start ?? since,
    ),
  );

  test('uses the actual sample interval for TX and RX rates', () {
    final next = sample(
      6144,
      10240,
    ).measuredSince(sample(2048, 2048), const Duration(seconds: 2));
    expect(next.sentBytesPerSecond, 2048);
    expect(next.receivedBytesPerSecond, 4096);
    final short = sample(
      2560,
      4096,
    ).measuredSince(sample(2048, 2048), const Duration(milliseconds: 500));
    expect(short.sentBytesPerSecond, 1024);
    expect(short.receivedBytesPerSecond, 4096);
  });

  test(
    'idle traffic, counter resets and invalid elapsed time produce zero',
    () {
      final previous = sample(2048, 2048);
      for (final elapsed in [
        Duration.zero,
        const Duration(seconds: -1),
        const Duration(seconds: 1),
      ]) {
        final next = sample(2048, 2048).measuredSince(previous, elapsed);
        expect(next.sentBytesPerSecond, 0);
        expect(next.receivedBytesPerSecond, 0);
      }
      final reset = sample(
        0,
        0,
      ).measuredSince(previous, const Duration(seconds: 1));
      expect(reset.sentBytesPerSecond, 0);
      expect(reset.receivedBytesPerSecond, 0);
    },
  );

  test('does not combine traffic across gateways or selection sessions', () {
    final previous = sample(0, 0);
    for (final next in [
      sample(99999, 99999, ip: '192.0.2.2'),
      sample(99999, 99999, start: since.add(const Duration(seconds: 1))),
    ]) {
      final measured = next.measuredSince(previous, const Duration(seconds: 1));
      expect(measured.sentBytesPerSecond, 0);
      expect(measured.receivedBytesPerSecond, 0);
    }
  });
}
