import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/data/services/file_document.dart';
import 'package:stork/features/dronecan_devices/data/services/file_editor_limits.dart';

void main() {
  test('oversized edits preserve bytes, history and notifications', () {
    final doc = FileDocument('large', Uint8List(maxFileEditorBytes));
    addTearDown(doc.dispose);
    doc.edit(0, 1, [1]);
    doc.undo();
    var notifications = 0;
    doc.addListener(() => notifications++);
    final working = doc.bytes;
    expect(
      () => doc.edit(doc.bytes.length, 0, [1]),
      throwsA(isA<FileEditorLimitException>()),
    );
    expect(
      () => doc.replace(Uint8List(maxFileEditorBytes + 1)),
      throwsA(isA<FileEditorLimitException>()),
    );
    expect(doc.bytes, same(working));
    expect(doc.dirty, isFalse);
    expect(doc.canUndo, isFalse);
    expect(doc.canRedo, isTrue);
    expect(notifications, 0);
    doc.redo();
    expect(doc.bytes[0], 1);
    doc.edit(doc.bytes.length - 1, 1, [2]);
    expect(doc.bytes.last, 2);
    expect(doc.bytes.length, maxFileEditorBytes);
  });

  test('rejects oversized initial content', () {
    expect(
      () => FileDocument('large', Uint8List(maxFileEditorBytes + 1)),
      throwsA(isA<FileEditorLimitException>()),
    );
  });

  test('inserts, deletes and replacements undo and redo exact bytes', () {
    final doc = FileDocument('a', Uint8List.fromList([1, 2, 3, 4]));
    addTearDown(doc.dispose);
    doc.edit(2, 0, [8, 9]);
    doc.edit(0, 2, []);
    doc.replace(Uint8List.fromList([7, 9, 3, 6]));
    expect(doc.bytes, [7, 9, 3, 6]);
    doc.undo();
    expect(doc.bytes, [8, 9, 3, 4]);
    doc.undo();
    expect(doc.bytes, [1, 2, 8, 9, 3, 4]);
    doc.undo();
    expect(doc.bytes, doc.original);
    expect(doc.dirty, isFalse);
    doc.redo();
    doc.redo();
    doc.redo();
    expect(doc.bytes, [7, 9, 3, 6]);
  });

  test('small changes in a maximum-size file retain many undo steps', () {
    final doc = FileDocument('large', Uint8List(maxFileEditorBytes));
    addTearDown(doc.dispose);
    for (var i = 0; i < 10; i++) {
      doc.edit(i, 1, [i + 1]);
    }
    for (var i = 9; i >= 0; i--) {
      expect(doc.canUndo, isTrue);
      doc.undo();
      expect(doc.bytes[i], 0);
    }
    expect(doc.canUndo, isFalse);
    expect(doc.dirty, isFalse);
    for (var i = 0; i < 10; i++) {
      doc.redo();
      expect(doc.bytes[i], i + 1);
    }
  });

  test(
    'replacement trims unchanged content and retains independent history',
    () {
      final doc = FileDocument('a', Uint8List(maxFileEditorBytes));
      addTearDown(doc.dispose);
      for (var i = 1; i <= 4; i++) {
        final next = Uint8List.fromList(doc.bytes)..[20] = i;
        doc.replace(next);
        next[20] = 99;
      }
      for (var i = 3; i >= 0; i--) {
        doc.undo();
        expect(doc.bytes[20], i);
      }
    },
  );

  test('aliased edits and empty replacements round trip', () {
    final doc = FileDocument('a', Uint8List.fromList([1, 2, 3, 4]));
    addTearDown(doc.dispose);
    doc.edit(1, 2, Uint8List.sublistView(doc.bytes, 0, 2));
    expect(doc.bytes, [1, 1, 2, 4]);
    doc.replace(Uint8List(0));
    expect(doc.bytes, isEmpty);
    doc.undo();
    expect(doc.bytes, [1, 1, 2, 4]);
    doc.undo();
    expect(doc.bytes, [1, 2, 3, 4]);
    doc.redo();
    doc.redo();
    expect(doc.bytes, isEmpty);
  });

  test('no-op preserves redo and a new edit clears it', () {
    final doc = FileDocument('a', Uint8List.fromList([1, 2]));
    addTearDown(doc.dispose);
    doc.edit(0, 1, [3]);
    doc.undo();
    doc.replace(Uint8List.fromList(doc.bytes));
    expect(doc.canRedo, isTrue);
    doc.edit(1, 1, [4]);
    expect(doc.canRedo, isFalse);
    doc.saved();
    expect(doc.dirty, isFalse);
    doc.undo();
    expect(doc.bytes, [1, 2]);
    expect(doc.original, [1, 4]);
    expect(doc.dirty, isTrue);
  });

  test('history keeps at most 100 operations', () {
    final doc = FileDocument('a', Uint8List(1));
    addTearDown(doc.dispose);
    for (var i = 1; i <= 101; i++) {
      doc.edit(0, 1, [i]);
    }
    for (var i = 0; i < 100; i++) {
      doc.undo();
    }
    expect(doc.bytes, [1]);
    expect(doc.canUndo, isFalse);
  });
}
