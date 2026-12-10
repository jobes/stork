import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/models/dronecan_transfer.dart';
import 'package:stork/core/native/dronecan/dronecan_type_catalog.dart';
import 'package:stork/core/native/dronecan/file_management.dart';

void main() {
  test(
    'write uses uint40 LE offset, explicit UTF-8 path length and tail data',
    () {
      expect(fileWritePayload('é/a', 0x0504030201, [0xAA, 0xBB]), [
        1,
        2,
        3,
        4,
        5,
        4,
        0xC3,
        0xA9,
        47,
        97,
        0xAA,
        0xBB,
      ]);
      expect(fileWritePayload('a', 123, []), [123, 0, 0, 0, 0, 1, 97]);
      expect(
        () => fileWritePayload('a', 0, List.filled(193, 1)),
        throwsArgumentError,
      );
      expect(() => fileWritePayload('a', -1, []), throwsRangeError);
      expect(() => fileWritePayload('a', 0x10000000000, []), throwsRangeError);
    },
  );
  test('validates paths by UTF-8 bytes and rejects embedded NUL', () {
    expect(filePathPayload('é' * 100).length, 200);
    expect(() => filePathPayload('é' * 101), throwsArgumentError);
    expect(() => filePathPayload('a\u0000b'), throwsArgumentError);
    expect(fileDirectoryPayload('dir', 0x12345678), [
      0x78,
      0x56,
      0x34,
      0x12,
      100,
      105,
      114,
    ]);
  });
  test('decodes metadata, UTF-8 directory entries, EOF and device errors', () {
    final info = RemoteFileEntry.info(
      'a',
      Uint8List.fromList([1, 2, 0, 0, 0, 0, 0, 25]),
    );
    expect(info.size, 513);
    expect(info.readable && info.writable && !info.isDirectory, isTrue);
    final entry = RemoteFileEntry.directory(
      Uint8List.fromList([0, 0, 26, ...utf8.encode('dir/ž')]),
    );
    expect(entry!.path, 'dir/ž');
    expect(entry.isDirectory, isTrue);
    expect(RemoteFileEntry.directory(Uint8List.fromList([2, 0, 0])), isNull);
    expect(
      () => RemoteFileEntry.directory(Uint8List.fromList([13, 0, 0])),
      throwsA(isA<FileServiceException>()),
    );
    expect(
      () => checkFileResponse(Uint8List.fromList([0])),
      throwsFormatException,
    );
    expect(
      () => checkFileResponse(Uint8List.fromList([28, 0])),
      throwsA(isA<FileServiceException>()),
    );
  });
  test(
    'native catalog accepts every file response with independent transfer IDs',
    () {
      expect(FileService.values.map((s) => s.transferIdKey).toSet().length, 5);
      for (final service in FileService.values) {
        final type = droneCanType(service.id, DroneCanTransferKind.response)!;
        expect(type.signature, service.signature);
        expect(type.acceptResponse, isTrue);
      }
      expect(
        droneCanType(48, DroneCanTransferKind.request)!.acceptRequest,
        isTrue,
      );
    },
  );
}
