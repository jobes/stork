import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/services/cannelloni_traffic_counter.dart';

void main() {
  final now = DateTime.utc(2026, 12, 6, 12);
  final classic = Uint8List.fromList([2, 0, 0, 0, 1, 0, 0, 0, 1, 2, 10, 20]);

  test('counts datagrams and bytes, including malformed RX in totals', () {
    final counter = CannelloniTrafficCounter()..reset(now);
    counter.recordSent(classic.length);
    counter.recordReceived(classic, now);
    counter.recordReceived(Uint8List(0), now.add(const Duration(seconds: 1)));
    counter.recordSendError();
    counter.recordSocketError();
    final stats = counter.snapshot;
    expect(stats.sentPackets, 1);
    expect(stats.receivedPackets, 2);
    expect(stats.invalidPackets, 1);
    expect(stats.sentBytes, classic.length);
    expect(stats.receivedBytes, classic.length);
    expect(stats.sendErrors, 1);
    expect(stats.socketErrors, 1);
    expect(stats.startedAt, now);
    expect(stats.lastReceivedAt, now.add(const Duration(seconds: 1)));
    counter.recordSent(100);
    expect(stats.sentPackets, 1); // Published samples are immutable.
  });

  test('recognizes classic CAN, CAN FD and empty DATA packets', () {
    final counter = CannelloniTrafficCounter();
    for (final data in [
      classic,
      Uint8List.fromList([2, 0, 1, 0, 0]),
      Uint8List.fromList([2, 0, 2, 0, 1, 0, 0, 0, 1, 0x82, 0, 10, 20]),
    ]) {
      counter.recordReceived(data, now);
    }
    expect(counter.snapshot.receivedPackets, 3);
    expect(counter.snapshot.invalidPackets, 0);
  });

  test(
    'detects malformed headers, lengths, frame counts and oversized packets',
    () {
      final counter = CannelloniTrafficCounter();
      final badPackets = [
        [2, 0],
        [1, 0, 0, 0, 0], // Unsupported version.
        [2, 1, 0, 0, 0], // Unsupported opcode.
        [2, 0, 0, 0, 1], // Missing frame header.
        [2, 0, 0, 0, 1, 0, 0, 0, 1, 2, 10], // Missing payload byte.
        [2, 0, 0, 0, 1, 0, 0, 0, 1, 0x80], // Missing FD flags.
        [2, 0, 0, 0, 0, 99], // Trailing bytes.
        [
          2,
          0,
          0,
          0,
          1,
          0,
          0,
          0,
          1,
          9,
          ...List.filled(9, 0),
        ], // Classic DLC > 8.
        [2, 0, 0, 0, 1, 0, 0, 0, 1, 0xc1, 0, ...List.filled(65, 0)],
        List.filled(4097, 0),
      ];
      for (final packet in badPackets) {
        counter.recordReceived(Uint8List.fromList(packet), now);
      }
      expect(counter.snapshot.invalidPackets, badPackets.length);
      expect(counter.snapshot.receivedPackets, badPackets.length);
    },
  );

  test('reset starts a new gateway session and clears every counter', () {
    final counter = CannelloniTrafficCounter()..reset(now);
    counter.recordReceived(classic, now);
    counter.recordSent(10);
    counter.recordSendError();
    counter.recordSocketError();
    final later = now.add(const Duration(minutes: 1));
    counter.reset(later);
    expect(counter.snapshot.startedAt, later);
    expect(counter.snapshot.lastReceivedAt, null);
    expect(counter.snapshot.sentPackets, 0);
    expect(counter.snapshot.receivedPackets, 0);
    expect(counter.snapshot.invalidPackets, 0);
    expect(counter.snapshot.sentBytes, 0);
    expect(counter.snapshot.receivedBytes, 0);
    expect(counter.snapshot.sendErrors, 0);
    expect(counter.snapshot.socketErrors, 0);
  });
}
