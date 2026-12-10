import 'dart:async';
import 'dart:convert';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:stork/core/native/dronecan/file_management.dart';
import 'package:stork/core/services/cannelloni_service_io.dart';

import '../../data/services/remote_file_client.dart';
import '../models/file_editor_document.dart';

final droneCanFilesProvider = Provider.autoDispose
    .family<DroneCanFilesController, int>((ref, nodeId) {
      final controller = DroneCanFilesController(
        RemoteFileClient(ref.watch(cannelloniServiceProvider.notifier), nodeId),
      );
      ref.listen(cannelloniServiceProvider, (_, connected) {
        if (!connected) controller.cancel();
      });
      ref.onDispose(controller.dispose);
      return controller;
    });

enum FileOperationNotice { saved, cancelled, partial }

class FileUploadConflict implements Exception {
  const FileUploadConflict();
}

/// Owns the local workspace and sequential remote operations for one node.
/// Dialogs, navigation, localization and platform file pickers stay in the UI.
class DroneCanFilesController extends ChangeNotifier {
  DroneCanFilesController(this._client);
  final RemoteFileClient _client;
  final List<RemoteFileEntry> _entries = [];
  late final List<RemoteFileEntry> entries = UnmodifiableListView(_entries);
  String directory = '';
  FileEditorDocument? document;
  bool writable = true;
  bool busy = false;
  bool prompting = false;
  bool cancelled = false;
  bool _disposed = false;
  Object? error;
  FileOperationNotice? notice;
  int completed = 0;
  int total = 0;
  int _editor = 0;
  bool get dirty => document?.dirty ?? false;
  bool get canSave {
    final doc = document;
    return !_disposed &&
        !busy &&
        writable &&
        doc != null &&
        doc.dirty &&
        !doc.npyDrafts.hasChanges;
  }

  int get editor => _editor;
  set editor(int value) {
    _editor = value;
    _changed();
  }

  void _changed() {
    if (!_disposed) notifyListeners();
  }

  void cancel() {
    cancelled = true;
    _changed();
  }

  void clearNotice() {
    error = null;
    notice = null;
    _changed();
  }

  void setDocument(FileEditorDocument? next, {bool writable = true}) {
    if (_disposed) {
      next?.dispose();
      return;
    }
    document?.removeListener(_changed);
    document?.dispose();
    document = next;
    next?.addListener(_changed);
    this.writable = writable;
    if (next != null) {
      if (next.path.toLowerCase().endsWith('.npy')) {
        _editor = 2;
      } else {
        try {
          _editor = utf8.decode(next.bytes).contains('\u0000') ? 1 : 0;
        } on FormatException {
          _editor = 1;
        }
      }
    }
    _changed();
  }

  void _progress(int done, int count) {
    completed = done;
    total = count;
    _changed();
  }

  Future<void> run(Future<void> Function() work) async {
    if (busy || _disposed) return;
    busy = true;
    cancelled = false;
    error = null;
    notice = null;
    completed = total = 0;
    _changed();
    try {
      await work();
    } on FileTransferCancelled {
      notice ??= FileOperationNotice.cancelled;
    } catch (e, stack) {
      error = e;
      debugPrint('DroneCAN file operation failed: $e\n$stack');
    } finally {
      busy = false;
      _changed();
    }
  }

  Future<T> prompt<T>(Future<T> Function() action) async {
    prompting = true;
    _changed();
    try {
      return await action();
    } finally {
      prompting = false;
      _changed();
    }
  }

  Future<void> _list(String path) async {
    directory = path;
    _entries.clear();
    _changed();
    await _client.list(
      path,
      cancelled: () => cancelled,
      onEntry: (entry) {
        if (!_disposed) {
          _entries.add(entry);
          _changed();
        }
      },
    );
  }

  Future<void> browse(String path) => run(() => _list(path));

  /// GetInfo is optional on devices that implement only file reads.
  Future<RemoteFileEntry?> info(String path) async {
    try {
      return await _client.info(path);
    } on TimeoutException {
      return null;
    } on FileServiceException catch (e) {
      if (e.code == 38) return null;
      rethrow;
    }
  }

  Future<void> open(String path, {RemoteFileEntry? entry}) => run(() async {
    final metadata = await info(path);
    if (cancelled) throw const FileTransferCancelled();
    final selected = metadata ?? entry;
    if (metadata != null) {
      final index = _entries.indexWhere((e) => e.path == path);
      if (index >= 0) _entries[index] = metadata;
    }
    if (selected?.isDirectory ?? false) {
      await _list(path);
      return;
    }
    final bytes = await _client.read(
      path,
      expectedSize: selected?.size,
      cancelled: () => cancelled,
      progress: _progress,
    );
    setDocument(
      FileEditorDocument(path, bytes),
      writable: selected?.writable ?? true,
    );
  });

  Future<void> save({Future<bool> Function(String path)? mayReplace}) {
    if (!canSave) return Future.value();
    return run(() async {
      final doc = document!;
      // Recheck immediately before writing; metadata and Write are not atomic.
      // A declined/failed preflight must not mark the document partially saved.
      if (mayReplace != null && !await mayReplace(doc.path)) return;
      if (cancelled || _disposed) throw const FileTransferCancelled();
      Future<void> verify(List<int> expected) async {
        try {
          final remote = await _client.read(
            doc.path,
            cancelled: () => cancelled,
          );
          if (!listEquals(remote, expected)) throw const FileUploadConflict();
        } on FileTransferCancelled {
          rethrow;
        } catch (_) {
          // A failed read cannot establish a safe baseline either.
          throw const FileUploadConflict();
        }
      }

      if (!doc.needsFullWrite) {
        try {
          await verify(doc.original);
        } on FileUploadConflict {
          // The next upload must explicitly replace the entire file.
          if (!_disposed) doc.saveFailed();
          rethrow;
        }
      }
      try {
        await _client.save(
          doc.path,
          doc.original,
          doc.bytes,
          fullWrite: doc.needsFullWrite,
          cancelled: () => cancelled,
          progress: _progress,
        );
        if (_disposed) return;
        // The empty Write acknowledges length, not untouched file contents.
        // Read-back has no known size until EOF; show indeterminate progress.
        _progress(0, 0);
        await verify(doc.bytes);
        if (_disposed) return;
        doc.saved();
        final index = _entries.indexWhere((e) => e.path == doc.path);
        if (index >= 0) {
          _entries[index] = RemoteFileEntry(
            doc.path,
            _entries[index].flags,
            size: doc.bytes.length,
          );
        } else {
          String directoryKey(String path) {
            final normalized = p.posix.normalize(path);
            return normalized == '.'
                ? ''
                : normalized.replaceAll(RegExp(r'^/+|/+$'), '');
          }

          if (directoryKey(p.posix.dirname(doc.path)) ==
              directoryKey(directory)) {
            _entries.add(RemoteFileEntry(doc.path, 25, size: doc.bytes.length));
          }
        }
        notice = FileOperationNotice.saved;
      } catch (_) {
        if (!_disposed) doc.saveFailed();
        notice = FileOperationNotice.partial;
        rethrow;
      }
    });
  }

  Future<void> delete(RemoteFileEntry entry, {required bool affectsDocument}) =>
      run(() async {
        await _client.delete(entry.path);
        if (_disposed) return;
        _entries.remove(entry);
        if (affectsDocument) setDocument(null);
      });

  @override
  void dispose() {
    _disposed = true;
    cancelled = true;
    document?.removeListener(_changed);
    document?.dispose();
    super.dispose();
  }
}
