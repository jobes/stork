import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/presentation/models/file_editor_document.dart';

void main() {
  test(
    'line endings retain the last convention and follow explicit changes',
    () {
      final doc = FileEditorDocument(
        'a.txt',
        Uint8List.fromList(utf8.encode('a\r\nb')),
      );
      addTearDown(doc.dispose);
      // The original convention is available even if hex removed the newline
      // before the text editor was first opened.
      doc.replace(Uint8List(0));
      expect(doc.textLineEndingFor(''), '\r\n');
      expect(doc.textLineEndingFor('a\nb'), '\n');
      expect(doc.textLineEndingFor(''), '\n');
      expect(doc.textLineEndingFor('a\r\nb\nc'), '\n');
      expect(doc.textLineEndingFor('a\r\nb'), '\r\n');
      expect(doc.textLineEndingFor('single line'), '\r\n');
    },
  );

  test('undo discards NPY drafts before touching binary history', () {
    final doc = FileEditorDocument('a.npy', Uint8List.fromList([1, 2]));
    addTearDown(doc.dispose);
    doc.edit(0, 1, [3]);
    doc.npyDrafts.setCell(1, 'bad');
    doc.npyDrafts.setRowValue(0, 'pending');
    doc.undo();
    expect(doc.bytes, [3, 2]);
    expect(doc.npyDrafts.hasChanges, isFalse);
    expect(doc.npyDrafts.rowValueAt(0), isEmpty);
    expect(doc.dirty, isTrue);
    doc.undo();
    expect(doc.bytes, [1, 2]);
    expect(doc.dirty, isFalse);
    doc.redo();
    expect(doc.bytes, [3, 2]);
  });
}
