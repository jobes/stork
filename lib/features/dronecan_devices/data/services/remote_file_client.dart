import 'dart:typed_data';

import 'package:stork/core/native/dronecan/file_management.dart';
import 'package:stork/core/native/dronecan/file_services.dart';
import 'package:stork/core/services/dronecan_file_transport.dart';

import 'file_editor_limits.dart';

export 'file_editor_limits.dart' show FileEditorLimitException;

class FileTransferCancelled implements Exception {
  const FileTransferCancelled();
}

class FileDirectoryLimitException implements Exception {
  const FileDirectoryLimitException();
}

typedef FileProgress = void Function(int completed, int total);

class FilePatch {
  const FilePatch(this.offset, this.bytes);
  final int offset;
  final Uint8List bytes;
}

/// Coalesced byte differences; also handles inserted/deleted content.
/// Shrinking a file is completed by the final empty Write, not a data patch.
Iterable<FilePatch> filePatches(List<int> original, Uint8List current) sync* {
  var offset = 0;
  while (offset < current.length) {
    if (offset < original.length && original[offset] == current[offset]) {
      offset++;
      continue;
    }
    final start = offset;
    var end = offset + 1;
    // Include unchanged gaps when the next change fits in the same Write.
    // Trim trailing unchanged bytes so isolated edits remain small.
    while (offset < current.length && offset - start < fileWriteChunkSize) {
      if (offset >= original.length || original[offset] != current[offset]) {
        end = offset + 1;
      }
      offset++;
    }
    yield FilePatch(start, Uint8List.sublistView(current, start, end));
  }
}

/// One client per open file manager; requests are awaited sequentially.
class RemoteFileClient {
  RemoteFileClient(this.transport, this.nodeId);
  final DroneCanFileTransport transport;
  final int nodeId;
  static const maxEditorBytes = maxFileEditorBytes;

  Future<RemoteFileEntry> info(String path) async => RemoteFileEntry.info(
    path,
    await transport.requestFile(
      nodeId,
      FileService.getInfo,
      filePathPayload(path),
    ),
  );

  Future<List<RemoteFileEntry>> list(
    String path, {
    bool Function()? cancelled,
    void Function(RemoteFileEntry)? onEntry,
  }) async {
    final entries = <RemoteFileEntry>[];
    for (var index = 0; index < 100000; index++) {
      _check(cancelled);
      final entry = RemoteFileEntry.directory(
        await transport.requestFile(
          nodeId,
          FileService.directory,
          fileDirectoryPayload(path, index),
        ),
      );
      _check(cancelled);
      if (entry == null) return entries;
      entries.add(entry);
      onEntry?.call(entry);
    }
    throw const FileDirectoryLimitException();
  }

  Future<Uint8List> read(
    String path, {
    bool Function()? cancelled,
    FileProgress? progress,
    int? expectedSize,
  }) async {
    if (expectedSize != null && expectedSize > maxEditorBytes) {
      throw const FileEditorLimitException();
    }
    final result = BytesBuilder(copy: false);
    while (true) {
      _check(cancelled);
      final reply = FileReadResponse.fromPayload(
        await transport.requestFile(
          nodeId,
          FileService.read,
          FileReadRequest(offset: result.length, path: path).toPayload(),
        ),
      );
      checkFileError(reply.error);
      _check(cancelled);
      if (result.length + reply.data.length > maxEditorBytes) {
        throw const FileEditorLimitException();
      }
      result.add(reply.data);
      progress?.call(result.length, expectedSize ?? 0);
      if (reply.data.length < fileReadChunkSize) return result.takeBytes();
    }
  }

  /// Only Write requests: no preflight reads, hash checks or read-back.
  Future<void> save(
    String path,
    Uint8List original,
    Uint8List current, {
    bool fullWrite = false,
    bool Function()? cancelled,
    FileProgress? progress,
  }) async {
    checkFileEditorSize(current.length);
    if (!fullWrite &&
        original.length == current.length &&
        !_different(original, current)) {
      return;
    }
    final patches = filePatches(fullWrite ? const [] : original, current);
    final total = patches.fold(0, (n, p) => n + p.bytes.length);
    var done = 0;
    for (final patch in patches) {
      _check(cancelled);
      checkFileResponse(
        await transport.requestFile(
          nodeId,
          FileService.write,
          fileWritePayload(path, patch.offset, patch.bytes),
        ),
      );
      done += patch.bytes.length;
      progress?.call(done, total);
    }
    _check(cancelled);
    // Mandatory even for a sparse patch: final offset is the full file length.
    checkFileResponse(
      await transport.requestFile(
        nodeId,
        FileService.write,
        fileWritePayload(path, current.length, const []),
      ),
    );
    // A successful final response means saved, even if Cancel arrived meanwhile.
    progress?.call(total, total);
  }

  Future<void> delete(String path) async => checkFileResponse(
    await transport.requestFile(
      nodeId,
      FileService.delete,
      filePathPayload(path),
    ),
  );

  static void _check(bool Function()? cancelled) {
    if (cancelled?.call() ?? false) throw const FileTransferCancelled();
  }

  static bool _different(List<int> a, List<int> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return true;
    }
    return false;
  }
}
