import 'dart:typed_data';

import 'package:flutter/foundation.dart' show ChangeNotifier, listEquals;

import 'file_editor_limits.dart';

/// Shared binary document for every editor. No CAN traffic while editing.
class FileDocument extends ChangeNotifier {
  FileDocument(this.path, Uint8List bytes, {bool isNew = false})
    : _bytes = _checkedCopy(bytes),
      original = Uint8List.fromList(bytes),
      needsFullWrite = isNew;

  final String path;
  Uint8List original;
  Uint8List _bytes;

  /// Live working bytes. Mutations must go through [edit] or [replace].
  Uint8List get bytes => _bytes;
  bool needsFullWrite;
  final _undo = <_ByteEdit>[];
  final _redo = <_ByteEdit>[];
  int _undoBytes = 0;
  bool get canUndo => _undo.isNotEmpty;
  bool get canRedo => _redo.isNotEmpty;
  bool get dirty => needsFullWrite || !listEquals(original, _bytes);

  static Uint8List _checkedCopy(Uint8List bytes) {
    checkFileEditorSize(bytes.length);
    return Uint8List.fromList(bytes);
  }

  void replace(Uint8List next) {
    checkFileEditorSize(next.length);
    var start = 0;
    while (start < _bytes.length &&
        start < next.length &&
        _bytes[start] == next[start]) {
      start++;
    }
    var oldEnd = _bytes.length;
    var newEnd = next.length;
    while (oldEnd > start &&
        newEnd > start &&
        _bytes[oldEnd - 1] == next[newEnd - 1]) {
      oldEnd--;
      newEnd--;
    }
    edit(start, oldEnd - start, Uint8List.sublistView(next, start, newEnd));
  }

  void edit(int offset, int length, List<int> data) {
    RangeError.checkValidRange(offset, offset + length, _bytes.length);
    checkFileEditorSize(_bytes.length - length + data.length);
    final before = Uint8List.sublistView(_bytes, offset, offset + length);
    if (listEquals(before, data)) return;
    final change = _ByteEdit(
      offset,
      Uint8List.fromList(before),
      Uint8List.fromList(data),
    );
    _undo.add(change);
    _undoBytes += change.size;
    // Both sides of each edit count toward the history budget.
    while (_undoBytes > 32 * 1024 * 1024 || _undo.length > 100) {
      _undoBytes -= _undo.removeAt(0).size;
    }
    _redo.clear();
    _apply(change.offset, change.before.length, change.after);
    notifyListeners();
  }

  void _apply(int offset, int length, Uint8List data) {
    if (length == data.length) {
      _bytes.setRange(offset, offset + length, data);
      return;
    }
    final next = Uint8List(_bytes.length - length + data.length);
    next.setRange(0, offset, _bytes);
    next.setRange(offset, offset + data.length, data);
    next.setRange(offset + data.length, next.length, _bytes, offset + length);
    _bytes = next;
  }

  void undo() {
    if (!canUndo) return;
    final change = _undo.removeLast();
    _undoBytes -= change.size;
    _redo.add(change);
    _apply(change.offset, change.after.length, change.before);
    notifyListeners();
  }

  void redo() {
    if (!canRedo) return;
    final change = _redo.removeLast();
    _undo.add(change);
    _undoBytes += change.size;
    _apply(change.offset, change.before.length, change.after);
    notifyListeners();
  }

  void saved() {
    original = Uint8List.fromList(_bytes);
    needsFullWrite = false;
    notifyListeners();
  }

  void saveFailed() {
    // Some writes may already have reached the device. A retry must also write
    // bytes reverted since the failed attempt, so the baseline is now unknown.
    needsFullWrite = true;
    notifyListeners();
  }
}

/// Owns only the replaced bytes, never views into the working document.
class _ByteEdit {
  const _ByteEdit(this.offset, this.before, this.after);
  final int offset;
  final Uint8List before;
  final Uint8List after;
  int get size => before.length + after.length;
}
