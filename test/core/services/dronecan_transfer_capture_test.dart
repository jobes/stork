import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/models/dronecan_transfer.dart';
import 'package:stork/core/services/dronecan_transfer_capture.dart';
import 'package:stork/core/services/cannelloni_service_io.dart';

int canId({
  int id = 341,
  int source = 7,
  int? destination,
  bool request = true,
}) =>
    0x80000000 |
    (16 << 24) |
    (destination == null
        ? id << 8
        : (id << 16) | (request ? 1 << 15 : 0) | (destination << 8) | 0x80) |
    source;
Uint8List packet(int id, List<int> frame, {bool fd = false}) {
  final bytes = Uint8List(10 + (fd ? 1 : 0) + frame.length);
  bytes.setRange(0, 5, [2, 0, 0, 0, 1]);
  ByteData.sublistView(bytes).setUint32(5, id, Endian.big);
  bytes[9] = frame.length | (fd ? 0x80 : 0);
  bytes.setRange(fd ? 11 : 10, bytes.length, frame);
  return bytes;
}

List<Uint8List> fragments(List<int> payload, {int tid = 5, int crc = 0xf6d0}) {
  final wire = [crc & 255, crc >> 8, ...payload], frames = <Uint8List>[];
  for (var i = 0; i < wire.length; i += 7) {
    final end = i + 7 >= wire.length;
    frames.add(
      Uint8List.fromList([
        ...wire.skip(i).take(7),
        (i == 0 ? 0x80 : 0) |
            (end ? 0x40 : 0) |
            ((i ~/ 7) % 2 == 1 ? 0x20 : 0) |
            tid,
      ]),
    );
  }
  return frames;
}

void main() {
  final at = DateTime(2026);
  test(
    'listener gaps discard partials without interrupting active listeners',
    () async {
      final service = CannelloniService();
      final capture = service.transferCaptureForTesting;
      final frames = fragments(List.filled(12, 1));
      Iterable<DroneCanTransfer> receive(Uint8List frame) =>
          capture.receive(packet(canId(id: 60000), frame), at).toList();

      final first = service.transferEvents.listen((_) {});
      receive(frames.first);
      final second = service.transferEvents.listen((_) {});
      await first.cancel();
      // Adding or removing a listener while another remains keeps the assembly.
      expect(receive(frames.last).single.payload, List.filled(12, 1));

      receive(frames.first);
      await second.cancel();
      // No datagram arrives during this gap to trigger the socket-side reset.
      final third = service.transferEvents.listen((_) {});
      addTearDown(third.cancel);
      expect(receive(frames.last), isEmpty);

      receive(frames.first);
      expect(receive(frames.last).single.payload, List.filled(12, 1));
    },
  );

  test(
    'captures broadcasts, services addressed to other nodes and anonymous IDs',
    () {
      final c = DroneCanTransferCapture();
      final b = c.receive(packet(canId(), [0, 0xc3]), at).single;
      expect(b.destinationNodeId, isNull);
      expect(b.dataTypeId, 341);
      expect(b.payload, [0]);
      final r = c
          .receive(packet(canId(id: 11, destination: 99), [0xc0]), at)
          .single;
      expect(r.kind, DroneCanTransferKind.request);
      expect(r.destinationNodeId, 99);
      expect(r.payload, isEmpty);
      final response = c
          .receive(
            packet(canId(id: 11, source: 99, destination: 7, request: false), [
              1,
              0xc4,
            ]),
            at,
          )
          .single;
      expect(response.kind, DroneCanTransferKind.response);
      expect(response.sourceNodeId, 99);
      final anon = c
          .receive(packet(0x80000000 | (1234 << 10) | (1 << 8), [2, 0xc0]), at)
          .single;
      expect(anon.sourceNodeId, 0);
      expect(anon.dataTypeId, 1);
    },
  );
  test(
    'known multi-frame CRC matches an independently generated CCITT fixture',
    () {
      final payload = List.generate(30, (i) => i),
          frames = fragments(List.generate(30, (i) => i));
      // Python binascii.crc_hqx(signature.to_bytes(8,'little')+bytes(range(30)),0xffff).
      final c = DroneCanTransferCapture();
      final results = <DroneCanTransfer>[];
      for (final f in frames) {
        results.addAll(
          c.receive(
            packet(canId(id: 1, destination: 42, request: false), f),
            at,
          ),
        );
      }
      expect(results.single.payload, payload);
      expect(results.single.integrity, DroneCanTransferIntegrity.verified);
      final bad = fragments(payload, crc: 0);
      final failures = <DroneCanTransfer>[];
      for (final f in bad) {
        failures.addAll(
          c.receive(
            packet(canId(id: 1, destination: 42, request: false), f),
            at,
          ),
        );
      }
      expect(failures.single.integrity, DroneCanTransferIntegrity.invalid);
    },
  );
  test(
    'unknown multi-frame transfer is retained and explicitly unverified',
    () {
      final c = DroneCanTransferCapture();
      final results = <DroneCanTransfer>[];
      for (final f in fragments(List.generate(20, (i) => i))) {
        results.addAll(c.receive(packet(canId(id: 60000), f), at));
      }
      expect(results.single.dataTypeId, 60000);
      expect(results.single.payload.length, 20);
      expect(results.single.integrity, DroneCanTransferIntegrity.unverified);
    },
  );
  test('interleaved streams stay separate, bad toggles, timeout and reset discard partials', () {
    final c = DroneCanTransferCapture(), f = fragments(List.filled(12, 1));
    c.receive(packet(canId(id: 60000), f.first), at).toList();
    c.receive(packet(canId(id: 60001), f.first), at).toList();
    expect(
      c.receive(packet(canId(id: 60001), f.last), at).single.dataTypeId,
      60001,
    );
    expect(
      c.receive(
        packet(canId(id: 60000), [
          ...f.last.take(f.last.length - 1),
          f.last.last ^ 0x20,
        ]),
        at,
      ),
      isEmpty,
    );
    c.receive(packet(canId(id: 60000), f.first), at).toList();
    expect(
      c.receive(
        packet(canId(id: 60000), f.last),
        at.add(const Duration(seconds: 3)),
      ),
      isEmpty,
    );
    c.receive(packet(canId(id: 60000), f.first), at).toList();
    c.reset();
    expect(c.receive(packet(canId(id: 60000), f.last), at), isEmpty);
  });
  test('malformed datagrams and non-data frames do not produce rows', () {
    final c = DroneCanTransferCapture();
    for (final bytes in [
      Uint8List(0),
      Uint8List.fromList([2, 0, 0, 0, 1]),
      packet(canId(), [0xc0])..[0] = 1,
      packet(canId(), [0xc0])..[4] = 2,
      packet(341 << 8 | 7, [0xc0]),
      packet(canId() | 0x40000000, [0xc0]),
      packet(canId() | 0x20000000, [0xc0]),
      packet(canId(), [0xe0]),
    ]) {
      expect(c.receive(bytes, at), isEmpty);
    }
  });
  test('bounds pending transfers and accepts a CAN-FD single frame', () {
    final c = DroneCanTransferCapture(), f = fragments(List.filled(12, 1));
    for (var i = 0; i < 129; i++) {
      c.receive(packet(canId(id: 40000 + i), f.first), at).toList();
    }
    expect(c.receive(packet(canId(id: 40000), f.last), at), isEmpty);
    expect(
      c.receive(packet(canId(id: 40128), f.last), at).single.payload.length,
      12,
    );
    final fd = c
        .receive(
          packet(canId(id: 60000), [...List.filled(20, 1), 0xc0], fd: true),
          at,
        )
        .single;
    expect(fd.canFd, isTrue);
    expect(fd.payload.length, 20);
  });
}
