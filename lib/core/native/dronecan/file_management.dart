import 'dart:convert';
import 'dart:typed_data';

import 'bit_reader.dart';
import 'bit_writer.dart';
import 'file_services.dart';

/// Standard UAVCAN v0 file services, with independent transfer-ID counters.
const fileGetInfoId = 45;
const fileDirectoryId = 46;
const fileDeleteId = 47;
const fileWriteId = 49;

const fileGetInfoSignature = 0x5004891EE8A27531;
const fileDirectorySignature = 0x8C46E8AB568BDA79;
const fileDeleteSignature = 0x78648C99170B47AA;
const fileWriteSignature = 0x515AA1DC77E58429;

enum FileService {
  getInfo(fileGetInfoId, fileGetInfoSignature),
  directory(fileDirectoryId, fileDirectorySignature),
  delete(fileDeleteId, fileDeleteSignature),
  read(48, FileReadRequest.messageSignature),
  write(fileWriteId, fileWriteSignature);

  const FileService(this.id, this.signature);
  final int id;
  final int signature;

  Type get transferIdKey => switch (this) {
    getInfo => _InfoTransfer,
    directory => _DirectoryTransfer,
    delete => _DeleteTransfer,
    read => FileReadRequest,
    write => _WriteTransfer,
  };
}

class _InfoTransfer {}

class _DirectoryTransfer {}

class _DeleteTransfer {}

class _WriteTransfer {}

const fileWriteChunkSize = 192;

Uint8List filePathPayload(String path) {
  final bytes = utf8.encode(path);
  if (bytes.length > filePathMaxLength || path.contains('\u0000')) {
    throw ArgumentError('Invalid file path (maximum 200 UTF-8 bytes).');
  }
  return Uint8List.fromList(bytes);
}

Uint8List fileDirectoryPayload(String path, int index) {
  RangeError.checkValueInInterval(index, 0, 0xFFFFFFFF, 'index');
  final name = filePathPayload(path);
  final writer = BitWriter(Uint8List(4 + name.length))..writeUint(index, 32);
  for (final byte in name) {
    writer.writeUint(byte, 8);
  }
  return writer.toPayload();
}

Uint8List fileWritePayload(String path, int offset, List<int> data) {
  RangeError.checkValueInInterval(offset, 0, 0xFFFFFFFFFF, 'offset');
  if (data.length > fileWriteChunkSize) {
    throw ArgumentError('File writes are limited to 192 bytes.');
  }
  final name = filePathPayload(path);
  // Path is not the final field: its dynamic array length must be present.
  final writer = BitWriter(Uint8List(6 + name.length + data.length))
    ..writeUint(offset, 40)
    ..writeUint(name.length, 8);
  for (final byte in [...name, ...data]) {
    writer.writeUint(byte, 8);
  }
  return writer.toPayload();
}

class FileServiceException implements Exception {
  const FileServiceException(this.code);
  final int code;

  @override
  String toString() => switch (code) {
    2 => 'File or directory not found (2)',
    5 => 'Device I/O error (5)',
    13 => 'Access denied (13)',
    21 => 'Path is a directory (21)',
    22 => 'Invalid path or value (22)',
    27 => 'File too large (27)',
    28 => 'Device storage full (28)',
    38 => 'Operation not implemented by device (38)',
    _ => 'Device file error ($code)',
  };
}

void checkFileError(int error) {
  if (error != 0) throw FileServiceException(error);
}

void checkFileResponse(Uint8List payload) {
  if (payload.length != 2) throw const FormatException('Invalid file response');
  checkFileError(BitReader(payload).readInt(16));
}

class RemoteFileEntry {
  const RemoteFileEntry(this.path, this.flags, {this.size});
  final String path;
  final int flags;
  final int? size;
  bool get isDirectory => flags & 2 != 0;
  bool get readable => flags & 8 != 0;
  bool get writable => flags & 16 != 0;
  String get name =>
      path.split('/').where((p) => p.isNotEmpty).lastOrNull ?? path;

  static RemoteFileEntry info(String path, Uint8List payload) {
    if (payload.length != 8) throw const FormatException('Invalid file info');
    final reader = BitReader(payload);
    final size = reader.readUint(40);
    checkFileError(reader.readInt(16));
    return RemoteFileEntry(path, reader.readUint(8), size: size);
  }

  static RemoteFileEntry? directory(Uint8List payload) {
    if (payload.length < 3 || payload.length > 203) {
      throw const FormatException('Invalid directory entry');
    }
    final reader = BitReader(payload);
    final error = reader.readInt(16);
    final flags = reader.readUint(8);
    if (error == 2 || (error == 0 && flags == 0)) return null;
    checkFileError(error);
    final path = utf8.decode(payload.sublist(3));
    if (path.isEmpty || path.contains('\u0000')) {
      throw const FormatException('Invalid directory entry path');
    }
    return RemoteFileEntry(path, flags);
  }
}
