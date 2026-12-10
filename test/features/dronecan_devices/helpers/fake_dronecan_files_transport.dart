import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:stork/core/native/dronecan/bit_reader.dart';
import 'package:stork/core/native/dronecan/file_management.dart';
import 'package:stork/core/native/dronecan/file_services.dart';
import 'package:stork/core/services/cannelloni_service_io.dart';

/// In-memory device filesystem. No sockets, native CAN or user files are used.
class FilesTransport extends CannelloniService {
  final calls = <(FileService, Uint8List)>[];
  final files = <String, Uint8List>{
    'config.txt': Uint8List.fromList(utf8.encode('hello\n')),
    'values.npy': File(
      'test/features/dronecan_devices/data/services/fixtures/c_float32.npy',
    ).readAsBytesSync(),
  };
  bool failWrite = false;
  Object? infoError;
  int infoFlags = 25;
  @override
  bool build() => true;
  @override
  Future<Uint8List> requestFile(
    int node,
    FileService service,
    Uint8List payload,
  ) async {
    calls.add((service, payload));
    if (service == FileService.directory) {
      final index = BitReader(payload).readUint(32);
      if (index >= files.length) return Uint8List.fromList([2, 0, 0]);
      return Uint8List.fromList([
        0,
        0,
        25,
        ...utf8.encode(files.keys.elementAt(index)),
      ]);
    }
    if (service == FileService.getInfo) {
      final error = infoError;
      if (error != null) throw error;
      final file = files[utf8.decode(payload)];
      if (file == null) return Uint8List.fromList([0, 0, 0, 0, 0, 2, 0, 0]);
      return Uint8List.fromList([
        for (var i = 0; i < 5; i++) (file.length >> (8 * i)) & 255,
        0,
        0,
        infoFlags,
      ]);
    }
    if (service == FileService.read) {
      final request = FileReadRequest.fromPayload(payload);
      final file = files[request.path]!;
      return FileReadResponse(
        data: file.sublist(
          request.offset,
          (request.offset + 256).clamp(0, file.length),
        ),
      ).toPayload();
    }
    if (service == FileService.write) {
      if (failWrite) {
        failWrite = false;
        return Uint8List.fromList([28, 0]);
      }
      final offset = BitReader(payload).readUint(40);
      final path = utf8.decode(payload.sublist(6, 6 + payload[5]));
      final data = payload.sublist(6 + payload[5]);
      final bytes = files[path]?.toList() ?? <int>[];
      final length = data.isEmpty
          ? offset
          : (offset + data.length > bytes.length
                ? offset + data.length
                : bytes.length);
      while (bytes.length < length) {
        bytes.add(0);
      }
      bytes.length = length;
      bytes.setRange(offset, offset + data.length, data);
      files[path] = Uint8List.fromList(bytes);
      return Uint8List(2);
    }
    if (service == FileService.delete) {
      files.remove(utf8.decode(payload));
      return Uint8List(2);
    }
    throw StateError('Unexpected request');
  }
}
