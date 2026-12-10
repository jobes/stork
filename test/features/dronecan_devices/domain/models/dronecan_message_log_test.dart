import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_message_log.dart';

import '../../helpers/fake_dronecan_messages_repository.dart';

void main() {
  test('filters exact numeric IDs, case-insensitive partial names and source/destination together', () {
    final row = DroneCanLogEntry(
      1,
      messageTestTransfer(id: 1120, source: 7, destination: 42),
      'uavcan.equipment.ice.reciprocating.Status',
    );
    expect(
      const DroneCanMessageFilter(
        message: '1120',
        source: '7',
        destination: '42',
      ).matches(row),
      isTrue,
    );
    expect(
      const DroneCanMessageFilter(message: ' RECIPROCATING ').matches(row),
      isTrue,
    );
    for (final f in [
      const DroneCanMessageFilter(message: '112'),
      const DroneCanMessageFilter(source: '8'),
      const DroneCanMessageFilter(destination: 'All'),
      const DroneCanMessageFilter(source: 'garbage'),
      const DroneCanMessageFilter(destination: '128'),
    ]) {
      expect(f.matches(row), isFalse);
    }
    final broadcast = DroneCanLogEntry(2, messageTestTransfer(), null);
    expect(
      const DroneCanMessageFilter(destination: 'aLL').matches(broadcast),
      isTrue,
    );
  });
  test('sorts by receive time, keeps equal timestamps stable, pause does not stop other captures', () {
    final log = DroneCanMessageLog();
    log.receive(
      messageTestTransfer(at: messageTestTime.add(const Duration(seconds: 1))),
      null,
    );
    log.receive(messageTestTransfer(), null);
    log.receive(messageTestTransfer(), null);
    expect(log.entries.map((e) => e.sequence), [2, 3, 1]);
    log.paused = true;
    log.receive(messageTestTransfer(), null);
    expect(log.entries.length, 3);
    log.paused = false;
    log.receive(messageTestTransfer(), null);
    expect(log.entries.length, 4);
  });
  test('retains bounded row count and payload bytes', () {
    final log = DroneCanMessageLog();
    for (var i = 0; i < 2001; i++) {
      log.receive(messageTestTransfer(), null);
    }
    expect(log.entries.length, 2000);
    expect(log.discarded, 1);
    final big = DroneCanMessageLog();
    for (var i = 0; i < 300; i++) {
      big.receive(messageTestTransfer(payload: Uint8List(8192)), null);
    }
    expect(big.entries.length, 256);
    expect(big.retainedBytes, 2 * 1024 * 1024);
  });
}
