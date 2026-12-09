import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/native/dronecan/bit_reader.dart';
import 'package:stork/core/native/dronecan/file_management.dart';
import 'package:stork/core/native/dronecan/file_services.dart';
import 'package:stork/core/services/dronecan_file_transport.dart';
import 'package:stork/features/dronecan_devices/data/services/file_document.dart';
import 'package:stork/features/dronecan_devices/data/services/remote_file_client.dart';

class FakeFiles implements DroneCanFileTransport {
  final calls = <(FileService, Uint8List)>[];
  Uint8List Function(FileService service, Uint8List payload)? respond;
  @override
  Future<Uint8List> requestFile(
    int node,
    FileService service,
    Uint8List payload,
  ) async {
    expect(node, 42);
    calls.add((service, payload));
    return respond?.call(service, payload) ?? Uint8List.fromList([0, 0]);
  }
}

int offset(Uint8List payload) => BitReader(payload).readUint(40);
List<int> data(Uint8List payload) => payload.sublist(6 + payload[5]);

void main() {
  test(
    '32 KiB is accepted; larger downloads fail with or without a size hint',
    () async {
      expect(RemoteFileClient.maxEditorBytes, 32 * 1024);
      final transport = FakeFiles();
      final client = RemoteFileClient(transport, 42);
      transport.respond = (_, payload) => FileReadResponse(
        data: offset(payload) < 32 * 1024 ? List.filled(256, 7) : [],
      ).toPayload();
      expect(
        (await client.read('a', expectedSize: 32 * 1024)).length,
        32 * 1024,
      );
      transport.calls.clear();
      await expectLater(
        client.read('a', expectedSize: 32 * 1024 + 1),
        throwsA(isA<FileEditorLimitException>()),
      );
      expect(transport.calls, isEmpty);
      transport.respond = (_, _) =>
          FileReadResponse(data: List.filled(256, 7)).toPayload();
      await expectLater(
        client.read('a'),
        throwsA(isA<FileEditorLimitException>()),
      );
      expect(transport.calls.length, 129);
    },
  );

  test('oversized uploads fail before sending any request', () async {
    final transport = FakeFiles();
    await expectLater(
      RemoteFileClient(transport, 42).save(
        'large',
        Uint8List(0),
        Uint8List(RemoteFileClient.maxEditorBytes + 1),
        fullWrite: true,
      ),
      throwsA(isA<FileEditorLimitException>()),
    );
    expect(transport.calls, isEmpty);
  });

  test('small edit sends only changed ranges and a full-length finalizer; never reads', () async {
    final transport = FakeFiles();
    final client = RemoteFileClient(transport, 42);
    final original = Uint8List(500);
    final edited = Uint8List.fromList(original)
      ..setRange(20, 24, [1, 2, 3, 4])
      ..[300] = 9;
    await client.save('a.npy', original, edited);
    expect(transport.calls.map((c) => c.$1), everyElement(FileService.write));
    expect(transport.calls.map((c) => offset(c.$2)), [20, 300, 500]);
    expect(transport.calls.map((c) => data(c.$2)), [
      [1, 2, 3, 4],
      [9],
      [],
    ]);
  });
  test('long writes split at 192 bytes and acknowledge each block', () async {
    final transport = FakeFiles();
    await RemoteFileClient(
      transport,
      42,
    ).save('a', Uint8List(0), Uint8List(400));
    expect(transport.calls.map((c) => offset(c.$2)), [0, 192, 384, 400]);
    expect(transport.calls.map((c) => data(c.$2).length), [192, 192, 16, 0]);
  });
  test(
    'nearby edits include current gap bytes within the 192-byte limit',
    () async {
      final transport = FakeFiles();
      final original = Uint8List.fromList(List.filled(500, 7));
      final edited = Uint8List.fromList(original)
        ..[20] = 1
        ..[211] = 2
        ..[212] = 3;
      final progress = <(int, int)>[];
      await RemoteFileClient(transport, 42).save(
        'a',
        original,
        edited,
        progress: (done, total) => progress.add((done, total)),
      );
      expect(transport.calls.map((c) => offset(c.$2)), [20, 212, 500]);
      expect(transport.calls.map((c) => data(c.$2)), [
        edited.sublist(20, 212),
        [3],
        [],
      ]);
      expect(progress, [(192, 193), (193, 193), (193, 193)]);
    },
  );
  test('alternating changes in 30 KiB need only 160 data writes', () async {
    final transport = FakeFiles();
    final original = Uint8List(30 * 1024);
    final edited = Uint8List.fromList(original);
    for (var i = 0; i < edited.length; i += 2) {
      edited[i] = 1;
    }
    await RemoteFileClient(transport, 42).save('a', original, edited);
    expect(transport.calls.length, 161);
    final reconstructed = Uint8List.fromList(original);
    for (final call in transport.calls.take(160)) {
      final bytes = data(call.$2);
      expect(bytes.length, inInclusiveRange(1, 192));
      reconstructed.setRange(
        offset(call.$2),
        offset(call.$2) + bytes.length,
        bytes,
      );
    }
    expect(reconstructed, edited);
    expect(offset(transport.calls.last.$2), edited.length);
    expect(data(transport.calls.last.$2), isEmpty);
  });
  test(
    'no changes produce no requests; truncation still sends final length',
    () async {
      final transport = FakeFiles();
      final client = RemoteFileClient(transport, 42);
      await client.save(
        'a',
        Uint8List.fromList([1, 2, 3]),
        Uint8List.fromList([1, 2, 3]),
      );
      expect(transport.calls, isEmpty);
      await client.save(
        'a',
        Uint8List.fromList([1, 2, 3]),
        Uint8List.fromList([1]),
      );
      expect(transport.calls.length, 1);
      expect(offset(transport.calls.single.$2), 1);
      expect(data(transport.calls.single.$2), isEmpty);
    },
  );
  test('creating an empty file sends its finalizer', () async {
    final transport = FakeFiles();
    await RemoteFileClient(
      transport,
      42,
    ).save('a', Uint8List(0), Uint8List(0), fullWrite: true);
    expect(transport.calls.length, 1);
    expect(offset(transport.calls.single.$2), 0);
  });
  test(
    'error stops writes and failed document can retry after reverting edits',
    () async {
      final transport = FakeFiles();
      final client = RemoteFileClient(transport, 42);
      final doc = FileDocument('a', Uint8List(400));
      doc.edit(0, 400, List.filled(400, 7));
      transport.respond = (_, _) =>
          Uint8List.fromList(transport.calls.length == 2 ? [28, 0] : [0, 0]);
      await expectLater(
        client.save(doc.path, doc.original, doc.bytes),
        throwsA(isA<FileServiceException>()),
      );
      doc.saveFailed();
      expect(transport.calls.length, 2);
      doc.undo();
      expect(doc.bytes, Uint8List(400));
      expect(doc.dirty, isTrue);
      transport.calls.clear();
      transport.respond = null;
      await client.save(
        doc.path,
        doc.original,
        doc.bytes,
        fullWrite: doc.needsFullWrite,
      );
      doc.saved();
      expect(transport.calls.map((c) => data(c.$2).length), [192, 192, 16, 0]);
      expect(doc.dirty, isFalse);
      doc.dispose();
    },
  );
  test(
    'cancellation stops before the next write, without finalizing partial data',
    () async {
      final transport = FakeFiles();
      var cancel = false;
      await expectLater(
        RemoteFileClient(transport, 42).save(
          'a',
          Uint8List(0),
          Uint8List(400),
          cancelled: () => cancel,
          progress: (_, _) => cancel = true,
        ),
        throwsA(isA<FileTransferCancelled>()),
      );
      expect(transport.calls.length, 1);
      expect(data(transport.calls.single.$2).length, 192);
    },
  );
  test(
    'exact 256-byte reads request empty EOF and surface device errors',
    () async {
      final transport = FakeFiles();
      transport.respond = (_, payload) => FileReadResponse(
        data: offset(payload) == 0 ? List.filled(256, 42) : [],
      ).toPayload();
      final client = RemoteFileClient(transport, 42);
      expect((await client.read('a')).length, 256);
      expect(transport.calls.map((c) => offset(c.$2)), [0, 256]);
      transport.respond = (_, _) =>
          const FileReadResponse(error: 13).toPayload();
      await expectLater(client.read('a'), throwsA(isA<FileServiceException>()));
    },
  );
  test(
    'directory listing stops on NOT_FOUND, but access failures propagate',
    () async {
      final transport = FakeFiles();
      transport.respond = (_, _) => Uint8List.fromList(
        transport.calls.length == 1 ? [0, 0, 25, 97] : [2, 0, 0],
      );
      final client = RemoteFileClient(transport, 42);
      expect((await client.list('')).single.path, 'a');
      transport.respond = (_, _) => Uint8List.fromList([13, 0, 0]);
      await expectLater(client.list(''), throwsA(isA<FileServiceException>()));
    },
  );
  test(
    'insertion/deletion patches reconstruct the target including shifted tails',
    () {
      for (final next in [
        [1, 9, 2, 3, 4],
        [1, 3, 4],
        <int>[],
      ]) {
        final original = [1, 2, 3, 4];
        final target = Uint8List.fromList(next);
        final result = List<int>.from(original);
        while (result.length < target.length) {
          result.add(0);
        }
        for (final patch in filePatches(original, target)) {
          result.setRange(
            patch.offset,
            patch.offset + patch.bytes.length,
            patch.bytes,
          );
        }
        result.length = target.length;
        expect(result, target);
      }
    },
  );
}
