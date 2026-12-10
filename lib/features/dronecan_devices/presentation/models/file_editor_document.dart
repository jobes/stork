import 'dart:convert';

import '../../data/services/file_document.dart';

/// NPY input that has not yet become valid binary content.
class NpyEditorDrafts {
  NpyEditorDrafts(this._changed);
  final void Function() _changed;
  final _cells = <int, String>{};
  final _row = <int, String>{};

  bool get hasCells => _cells.isNotEmpty;
  bool get hasChanges => hasCells || pendingRow;
  bool get pendingRow => _row.isNotEmpty;
  String? cellAt(int offset) => _cells[offset];

  String rowValueAt(int column) => _row[column] ?? '';

  void setRowValue(int column, String text) {
    if (rowValueAt(column) == text) return;
    if (text.isEmpty) {
      _row.remove(column);
    } else {
      _row[column] = text;
    }
    _changed();
  }

  void clearRow() {
    if (!pendingRow) return;
    _row.clear();
    _changed();
  }

  void setCell(int offset, String? text) {
    if (_cells[offset] == text) return;
    if (text == null) {
      _cells.remove(offset);
    } else {
      _cells[offset] = text;
    }
    _changed();
  }

  void clear() {
    if (!hasChanges) return;
    _cells.clear();
    _row.clear();
    _changed();
  }
}

/// Presentation state shared when switching between file editors.
/// The underlying binary document knows nothing about NPY inputs.
class FileEditorDocument extends FileDocument {
  FileEditorDocument(super.path, super.bytes, {super.isNew});

  late final npyDrafts = NpyEditorDrafts(notifyListeners);
  String? _textLineEnding;

  /// Keep the last known convention when edits temporarily remove all newlines.
  /// This belongs to the document so switching editors does not reset it.
  String textLineEndingFor(String source) {
    _textLineEnding =
        _lineEnding(source) ??
        _textLineEnding ??
        _lineEnding(utf8.decode(original, allowMalformed: true)) ??
        '\n';
    return _textLineEnding!;
  }

  static String? _lineEnding(String source) {
    if (!source.contains('\n')) return null;
    return source.replaceAll('\r\n', '').contains('\n') ? '\n' : '\r\n';
  }

  @override
  bool get dirty => npyDrafts.hasChanges || super.dirty;
  @override
  bool get canUndo => npyDrafts.hasChanges || super.canUndo;

  @override
  void undo() {
    if (npyDrafts.hasChanges) {
      npyDrafts.clear();
    } else {
      super.undo();
    }
  }

  @override
  void redo() {
    if (!canRedo) return;
    npyDrafts.clear();
    super.redo();
  }
}
