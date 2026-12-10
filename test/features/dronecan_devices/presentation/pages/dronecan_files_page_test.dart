import '../../helpers/fake_dronecan_files_transport.dart';

import 'package:stork/core/theme/app_theme.dart';
import 'package:stork/features/dronecan_devices/presentation/components/file_editors/editor_dialogs.dart';

import 'package:stork/features/dronecan_devices/presentation/components/file_editors/editor_chrome.dart';
import 'package:stork/features/dronecan_devices/presentation/components/file_editors/npy_value_cell.dart';
import 'package:stork/features/dronecan_devices/presentation/components/file_editors/hex_file_editor.dart';
import 'package:stork/features/dronecan_devices/data/services/file_document.dart';
import 'package:stork/features/dronecan_devices/data/services/file_editor_limits.dart';
import 'package:flutter/services.dart';
import 'package:stork/features/dronecan_devices/data/services/npy_array.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stork/core/native/dronecan/bit_reader.dart';
import 'package:stork/core/native/dronecan/file_management.dart';
import 'package:stork/core/services/cannelloni_service_io.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_node.dart';
import 'package:stork/features/dronecan_devices/presentation/pages/dronecan_files_page.dart';
import 'package:stork/l10n/localizations.dart';

Future<FilesTransport> setup(
  WidgetTester tester, {
  double width = 1100,
  Locale locale = const Locale('en'),
  TextScaler? textScaler,
}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  late FilesTransport transport;
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        cannelloniServiceProvider.overrideWith(
          () => transport = FilesTransport(),
        ),
      ],
      child: MaterialApp(
        theme: AppTheme.lightTheme,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: textScaler),
          child: child!,
        ),
        locale: locale,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DroneCanFilesPage(
          node: DroneCanNode(
            nodeId: 42,
            name: 'test.node',
            health: DroneCanNodeHealth.ok,
            mode: DroneCanNodeMode.operational,
            uptimeSec: 1,
            lastSeen: DateTime(2026),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return transport;
}

Finder textArea(String text) =>
    find.byWidgetPredicate((w) => w is TextField && w.controller?.text == text);

Finder invalidCells() =>
    find.byWidgetPredicate((w) => w is EditorCellInput && w.error != null);

Finder tappableCell(Finder input) =>
    find.ancestor(of: input, matching: find.byType(NpyValueCell));

Future<void> uploadFile(
  WidgetTester tester, {
  String label = 'Upload to device',
}) async {
  await tester.tap(find.widgetWithText(FilledButton, label));
  await tester.pumpAndSettle();
  if (find.byType(FileEditorDialog).evaluate().isNotEmpty) {
    await tester.tap(
      find.descendant(
        of: find.byType(FileEditorDialog),
        matching: find.widgetWithText(FilledButton, label),
      ),
    );
    await tester.pumpAndSettle();
  }
}

void main() {
  testWidgets('write-only destination is rejected before upload and on retry', (
    tester,
  ) async {
    final transport = await setup(tester);
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    await tester.enterText(textArea('hello\n'), 'hallo\n');
    await tester.pumpAndSettle();
    transport.infoFlags = 17; // File and writable, without read permission.
    transport.calls.clear();
    for (var attempt = 0; attempt < 2; attempt++) {
      await uploadFile(tester);
      expect(transport.files['config.txt'], utf8.encode('hello\n'));
      expect(textArea('hallo\n'), findsOneWidget);
      expect(find.text('Saved to device'), findsNothing);
      expect(find.byType(FileEditorDialog), findsNothing);
    }
    expect(transport.calls.map((c) => c.$1), [
      FileService.getInfo,
      FileService.getInfo,
    ]);
  });

  testWidgets(
    'remote changes block sparse upload; retry explicitly replaces the whole file',
    (tester) async {
      final transport = await setup(tester);
      await tester.tap(find.text('config.txt'));
      await tester.pumpAndSettle();
      await tester.enterText(textArea('hello\n'), 'hallo\n');
      await tester.pumpAndSettle();
      transport.files['config.txt'] = Uint8List.fromList(
        utf8.encode('hellX\n'),
      );
      transport.calls.clear();
      await uploadFile(tester);
      expect(transport.calls.map((c) => c.$1), [
        FileService.getInfo,
        FileService.read,
      ]);
      expect(transport.files['config.txt'], utf8.encode('hellX\n'));
      expect(textArea('hallo\n'), findsOneWidget);
      final l = AppLocalizations.of(tester.element(textArea('hallo\n')))!;
      expect(find.text(l.filesUploadConflict), findsOneWidget);
      expect(find.text('Saved to device'), findsNothing);
      // Retry still requires replacement permission, and Cancel preserves edits.
      await tester.tap(find.widgetWithText(FilledButton, 'Upload to device'));
      await tester.pumpAndSettle();
      expect(find.byType(FileEditorDialog), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(transport.calls.where((c) => c.$1 == FileService.write), isEmpty);
      transport.calls.clear();
      await uploadFile(tester);
      expect(transport.calls.map((c) => c.$1), [
        FileService.getInfo,
        FileService.write,
        FileService.write,
        FileService.read,
      ]);
      final write = transport.calls
          .firstWhere((c) => c.$1 == FileService.write)
          .$2;
      expect(BitReader(write).readUint(40), 0);
      expect(write.sublist(6 + write[5]), utf8.encode('hallo\n'));
      expect(transport.files['config.txt'], utf8.encode('hallo\n'));
      expect(find.text('Saved to device'), findsOneWidget);
    },
  );

  for (final shortcut in [false, true]) {
    for (final status in ['exists', 'unknown', 'missing']) {
      testWidgets(
        'upload rechecks new draft with status=$status shortcut=$shortcut',
        (tester) async {
          final transport = await setup(tester);
          await tester.tap(find.byTooltip('New file'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('TXT'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('Save'));
          await tester.pumpAndSettle();
          final field = find.byKey(const ValueKey('text-content'));
          await tester.enterText(field, 'draft');
          await tester.pumpAndSettle();
          if (status != 'missing') {
            transport.files['new.txt'] = Uint8List.fromList(
              utf8.encode('remote'),
            );
          }
          if (status == 'unknown') {
            transport.infoError = const FileServiceException(38);
          }
          transport.calls.clear();

          Future<void> startUpload() async {
            if (shortcut) {
              await tester.tap(field);
              await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
              await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
              await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
            } else {
              await tester.tap(
                find.widgetWithText(FilledButton, 'Upload to device'),
              );
            }
            await tester.pumpAndSettle();
          }

          await startUpload();
          expect(transport.calls.first.$1, FileService.getInfo);
          if (status != 'missing') {
            expect(transport.calls.map((c) => c.$1), [FileService.getInfo]);
            final dialog = find.byType(FileEditorDialog);
            final l = AppLocalizations.of(tester.element(dialog))!;
            expect(
              find.text(
                'new.txt\n\n${status == 'unknown' ? l.filesMayOverwrite : l.filesOverwrite}',
              ),
              findsOneWidget,
            );
            await tester.tap(find.text('Cancel'));
            await tester.pumpAndSettle();
            expect(transport.files['new.txt'], utf8.encode('remote'));
            expect(textArea('draft'), findsOneWidget);
            expect(find.textContaining('Upload incomplete.'), findsNothing);
            await startUpload();
            expect(transport.calls.map((c) => c.$1), [
              FileService.getInfo,
              FileService.getInfo,
            ]);
            await tester.tap(
              find.descendant(
                of: dialog,
                matching: find.widgetWithText(FilledButton, 'Upload to device'),
              ),
            );
            await tester.pumpAndSettle();
          } else {
            expect(find.byType(FileEditorDialog), findsNothing);
          }
          expect(transport.files['new.txt'], utf8.encode('draft'));
          final writes = transport.calls
              .where((c) => c.$1 == FileService.write)
              .toList();
          expect(writes.length, 2);
          expect(BitReader(writes.last.$2).readUint(40), 5);
          expect(find.text('Saved to device'), findsOneWidget);
          expect(tester.takeException(), isNull);
        },
      );
    }
  }

  testWidgets('oversized replace all preserves text, selection and document', (
    tester,
  ) async {
    final transport = await setup(tester);
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    final editor = find.byKey(const ValueKey('text-content'));
    final controller = tester.widget<TextField>(editor).controller!;
    controller.selection = const TextSelection.collapsed(offset: 2);
    await tester.tap(find.byTooltip('Find'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.hintText == 'Find',
      ),
      'l',
    );
    await tester.enterText(
      find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.hintText == 'Replace with',
      ),
      'x' * maxFileEditorBytes,
    );
    await tester.tap(find.byTooltip('Replace all'));
    await tester.pumpAndSettle();
    expect(controller.text, 'hello\n');
    expect(controller.selection, const TextSelection.collapsed(offset: 2));
    expect(find.text('Editor limit is 32 KiB.'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Upload to device'),
          )
          .onPressed,
      isNull,
    );
    expect(transport.files['config.txt'], utf8.encode('hello\n'));
    expect(tester.takeException(), isNull);
  });

  for (final large in [false, true]) {
    testWidgets('NPY copy respects clipboard budget with large=$large', (
      tester,
    ) async {
      final transport = await setup(tester);
      transport.files['values.npy'] = NpyArray.create(
        type: 'bool',
        shape: [large ? 12000 : 2],
      ).bytes;
      final copied = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied.add((call.arguments as Map)['text'] as String);
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Copy table'));
      await tester.pumpAndSettle();
      if (large) {
        expect(copied, isEmpty);
        expect(find.text('Export table'), findsOneWidget);
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(find.text('Export table'), findsNothing);
        expect(copied, isEmpty);
      } else {
        expect(copied, ['false\nfalse']);
        expect(find.text('Copied'), findsOneWidget);
        expect(find.text('Export table'), findsNothing);
      }
    });
  }

  for (final switchEditor in [false, true]) {
    testWidgets(
      'CRLF survives removal of all newlines with editor switch=$switchEditor',
      (tester) async {
        final transport = await setup(tester);
        transport.files['config.txt'] = Uint8List.fromList(
          utf8.encode('one\r\ntwo'),
        );
        await tester.tap(find.text('config.txt'));
        await tester.pumpAndSettle();
        final field = find.byKey(const ValueKey('text-content'));
        await tester.enterText(field, '');
        await tester.pumpAndSettle();
        if (switchEditor) {
          await tester.tap(find.text('Hex'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('Text'));
          await tester.pumpAndSettle();
        }
        await tester.enterText(field, 'one\ntwo');
        await tester.pumpAndSettle();
        // Restoring the original text must also restore its original bytes.
        final upload = find.widgetWithText(FilledButton, 'Upload to device');
        expect(tester.widget<FilledButton>(upload).onPressed, isNull);
        await tester.enterText(field, 'changed\ntwo');
        await tester.pumpAndSettle();
        await uploadFile(tester);
        expect(transport.files['config.txt'], utf8.encode('changed\r\ntwo'));
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final failure in [
    const FileServiceException(38),
    TimeoutException('GetInfo unavailable'),
  ]) {
    for (final exists in [false, true]) {
      testWidgets(
        'unknown metadata ($failure) confirms replacement with exists=$exists',
        (tester) async {
          final transport = await setup(tester);
          transport.infoError = failure;
          final path = exists ? 'config.txt' : 'unknown.txt';
          final original = transport.files[path]?.toList();
          Future<void> create() async {
            await tester.tap(find.byTooltip('New file'));
            await tester.pumpAndSettle();
            await tester.tap(find.text('TXT'));
            await tester.pumpAndSettle();
            await tester.enterText(
              find.descendant(
                of: find.byType(FileEditorDialog),
                matching: find.byType(TextField),
              ),
              path,
            );
            await tester.tap(find.text('Save'));
            await tester.pumpAndSettle();
          }

          await create();
          final context = tester.element(find.byType(FileEditorDialog));
          final warning = AppLocalizations.of(context)!.filesMayOverwrite;
          expect(find.text('$path\n\n$warning'), findsOneWidget);
          await tester.tap(find.text('Cancel'));
          await tester.pumpAndSettle();
          expect(find.byKey(const ValueKey('text-content')), findsNothing);
          expect(transport.files[path], original);
          expect(
            transport.calls.where((c) => c.$1 == FileService.write),
            isEmpty,
          );

          await create();
          await tester.tap(find.text('Upload to device'));
          await tester.pumpAndSettle();
          expect(transport.files[path], original);
          expect(
            transport.calls.where((c) => c.$1 == FileService.write),
            isEmpty,
          );
          await tester.tap(find.text('Upload to device'));
          await tester.pumpAndSettle();
          expect(find.byType(FileEditorDialog), findsOneWidget);
          expect(transport.files[path], original);
          await tester.tap(
            find.descendant(
              of: find.byType(FileEditorDialog),
              matching: find.widgetWithText(FilledButton, 'Upload to device'),
            ),
          );
          await tester.pumpAndSettle();
          expect(transport.files[path], isEmpty);
          expect(tester.takeException(), isNull);
        },
      );
    }
  }

  testWidgets('paste follows the focused cell after selecting its row header', (
    tester,
  ) async {
    final transport = await setup(tester);
    await tester.tap(find.text('values.npy'));
    await tester.pumpAndSettle();
    final rowHeader = find.byWidgetPredicate(
      (w) =>
          w is InkWell &&
          w.child is Center &&
          (w.child as Center).child is Text &&
          ((w.child as Center).child as Text).data == '2',
    );
    await tester.tap(rowHeader);
    await tester.pumpAndSettle();
    await tester.tap(tappableCell(textArea('4.0')));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Paste table'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(FileEditorDialog),
        matching: find.byType(TextField),
      ),
      '99',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    await uploadFile(tester);
    final result = NpyArray.parse(transport.files['values.npy']!);
    expect(result.valueAt([1, 0]), '99.0');
    expect(result.valueAt([0, 0]), '1.0');
    expect(tester.takeException(), isNull);
  });

  for (final edited in [false, true]) {
    testWidgets('Escape preserves NaN bytes with edited=$edited', (
      tester,
    ) async {
      final transport = await setup(tester);
      final a = NpyArray.create(type: 'float32', shape: [1]);
      ByteData.sublistView(a.bytes)
          .setUint32(a.dataOffset, 0x7fc00042, Endian.little);
      transport.files['values.npy'] = a.bytes;
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      final cell = tappableCell(textArea('NaN'));
      final doc = tester.widget<NpyValueCell>(cell).document;
      await tester.tap(cell);
      await tester.pumpAndSettle();
      if (edited) {
        await tester.enterText(textArea('NaN'), '7');
        await tester.pumpAndSettle();
        await tester.enterText(textArea('7'), '-');
        await tester.pumpAndSettle();
        expect(doc.npyDrafts.hasChanges, isTrue);
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(doc.bytes, a.bytes);
      expect(doc.dirty, isFalse);
      expect(doc.npyDrafts.hasChanges, isFalse);
      expect(doc.canUndo, edited);
      expect(textArea('NaN'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('oversized text paste restores the previous content', (
    tester,
  ) async {
    await setup(tester);
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    await tester.enterText(textArea('hello\n'), 'x' * (maxFileEditorBytes + 1));
    await tester.pump();
    expect(textArea('hello\n'), findsOneWidget);
    expect(
      find.text(
        AppLocalizations.of(tester.element(textArea('hello\n')))!.filesLimit,
      ),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('hex insertion rejects growth beyond the file limit', (
    tester,
  ) async {
    final doc = FileDocument('large.bin', Uint8List(maxFileEditorBytes));
    addTearDown(doc.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: HexFileEditor(document: doc)),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Insert hex bytes'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(FileEditorDialog),
        matching: find.byType(TextField),
      ),
      'FF',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.byType(FileEditorDialog), findsOneWidget);
    final context = tester.element(find.byType(FileEditorDialog));
    expect(find.text(AppLocalizations.of(context)!.filesLimit), findsOneWidget);
    expect(doc.bytes.length, maxFileEditorBytes);
    expect(doc.dirty, isFalse);
    expect(doc.canUndo, isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('pasted CRLF text preserves BOM and does not duplicate CR', (
    tester,
  ) async {
    final transport = await setup(tester);
    transport.files['config.txt'] = Uint8List.fromList(
      utf8.encode('\uFEFFhello\r\nworld\r\n'),
    );
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    await tester.enterText(
      textArea('hello\nworld\n'),
      'hello\nworld\nextra\r\nline',
    );
    await tester.pumpAndSettle();
    await uploadFile(tester);
    expect(
      transport.files['config.txt'],
      utf8.encode('\uFEFFhello\r\nworld\r\nextra\r\nline'),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('scalar NPY edits and saves with row actions disabled', (
    tester,
  ) async {
    final transport = await setup(tester);
    transport.files['values.npy'] = NpyArray.create(
      type: 'float32',
      shape: [],
    ).bytes;
    await tester.tap(find.text('values.npy'));
    await tester.pumpAndSettle();
    final cell = find.byKey(const ValueKey('npy-cell-'));
    await tester.tap(cell);
    await tester.pumpAndSettle();
    final delete = tester.widget<IconButton>(
      find.widgetWithIcon(IconButton, Icons.delete_outline).last,
    );
    expect(delete.onPressed, isNull);
    expect(
      tester
          .widget<EditorToolButton>(find.byKey(const ValueKey('npy-add-row')))
          .onPressed,
      isNull,
    );
    await tester.enterText(
      find.descendant(of: cell, matching: find.byType(TextField)),
      '3.14',
    );
    await tester.pumpAndSettle();
    await uploadFile(tester);
    final result = NpyArray.parse(transport.files['values.npy']!);
    expect(result.shape, isEmpty);
    expect(double.parse(result.valueAt([])), closeTo(3.14, 0.00001));
    expect(tester.takeException(), isNull);
  });

  testWidgets('desktop verifies contents around a sparse text save', (
    tester,
  ) async {
    final transport = await setup(tester);
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    expect(
      find.text('No local changes'),
      findsNothing,
    ); // status includes byte count
    await tester.enterText(textArea('hello\n'), 'hallo\n');
    await tester.pump();
    final before = transport.calls.length;
    await uploadFile(tester);
    expect(transport.calls.skip(before).map((c) => c.$1), [
      FileService.getInfo,
      FileService.read,
      FileService.write,
      FileService.write,
      FileService.read,
    ]);
    final saveCalls = transport.calls
        .skip(before + 1)
        .where((c) => c.$1 == FileService.write)
        .toList();
    expect(saveCalls.map((c) => c.$1), [FileService.write, FileService.write]);
    expect(saveCalls.first.$2.sublist(6 + 'config.txt'.length), [97]);
    expect(utf8.decode(transport.files['config.txt']!), 'hallo\n');
    expect(find.text('Saved to device'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets(
    'phone opens NPY, edits a cell and sends at most its four bytes',
    (tester) async {
      final transport = await setup(tester, width: 390);
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      expect(find.text('2.0'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('npy-cell-0,1')));
      await tester.pumpAndSettle();
      await tester.enterText(textArea('2.0'), '8.5');
      await tester.pumpAndSettle();
      final before = transport.calls.length;
      await uploadFile(tester);
      expect(transport.calls[before].$1, FileService.getInfo);
      final calls = transport.calls
          .skip(before + 1)
          .where((c) => c.$1 == FileService.write)
          .toList();
      expect(calls.map((c) => c.$1), everyElement(FileService.write));
      final dataBytes = calls.fold<int>(
        0,
        (n, c) => n + c.$2.length - 6 - c.$2[5],
      );
      expect(dataBytes, inInclusiveRange(1, 4));
      expect(find.text('8.5'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('failed save keeps edits and retry sends the whole document', (
    tester,
  ) async {
    final transport = await setup(tester);
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    await tester.enterText(textArea('hello\n'), 'hallo\n');
    await tester.pump();
    transport.failWrite = true;
    await uploadFile(tester);
    expect(textArea('hallo\n'), findsOneWidget);
    expect(find.textContaining('Upload incomplete.'), findsOneWidget);
    await tester.tap(find.byTooltip('Undo'));
    await tester.pump();
    expect(textArea('hello\n'), findsOneWidget);
    final before = transport.calls.length;
    await uploadFile(tester);
    expect(transport.calls[before].$1, FileService.getInfo);
    final calls = transport.calls
        .skip(before + 1)
        .where((c) => c.$1 == FileService.write)
        .toList();
    expect(calls.map((c) => c.$1), [FileService.write, FileService.write]);
    expect(
      calls.first.$2.sublist(6 + 'config.txt'.length),
      utf8.encode('hello\n'),
    );
    expect(tester.takeException(), isNull);
  });
  testWidgets('unsaved phone back asks before discarding the local document', (
    tester,
  ) async {
    await setup(tester, width: 390);
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    await tester.enterText(textArea('hello\n'), 'changed');
    await tester.pump();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Discard local changes?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(textArea('changed'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.text('config.txt'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('hex editing shares bytes with text and supports undo/redo', (
    tester,
  ) async {
    await setup(tester);
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hex'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Go to offset'));
    await tester.pumpAndSettle();
    final input = find.descendant(
      of: find.byType(FileEditorDialog),
      matching: find.byType(TextField),
    );
    await tester.enterText(input, '1');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Value @ 0x00000001'));
    await tester.pumpAndSettle();
    await tester.enterText(input, '61');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Text'));
    await tester.pumpAndSettle();
    expect(textArea('hallo\n'), findsOneWidget);
    await tester.tap(find.byTooltip('Undo'));
    await tester.pump();
    expect(textArea('hello\n'), findsOneWidget);
    await tester.tap(find.byTooltip('Redo'));
    await tester.pump();
    expect(textArea('hallo\n'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('text changes preserve UTF-8 BOM and CRLF bytes', (tester) async {
    final transport = await setup(tester);
    transport.files['config.txt'] = Uint8List.fromList(
      utf8.encode('\uFEFFhello\r\nworld\r\n'),
    );
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    await tester.enterText(textArea('hello\nworld\n'), 'hallo\nworld\n');
    await tester.pump();
    final before = transport.calls.length;
    await uploadFile(tester);
    expect(
      transport.files['config.txt'],
      utf8.encode('\uFEFFhallo\r\nworld\r\n'),
    );
    expect(transport.calls.skip(before).map((c) => c.$1), [
      FileService.getInfo,
      FileService.read,
      FileService.write,
      FileService.write,
      FileService.read,
    ]);
    expect(tester.takeException(), isNull);
  });
  testWidgets('new empty file is created by a zero-length finalizer', (
    tester,
  ) async {
    final transport = await setup(tester, width: 390);
    await tester.tap(find.text('New file'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('TXT'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final before = transport.calls.length;
    await uploadFile(tester);
    expect(transport.files['new.txt'], isEmpty);
    expect(transport.calls[before].$1, FileService.getInfo);
    final calls = transport.calls
        .skip(before + 1)
        .where((c) => c.$1 == FileService.write)
        .toList();
    expect(calls.length, 1);
    expect(calls.single.$1, FileService.write);
    expect(BitReader(calls.single.$2).readUint(40), 0);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('new.txt'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets(
    'NPY rectangle paste validates every cell and is one undo operation',
    (tester) async {
      await setup(tester);
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      final input = find.descendant(
        of: find.byType(FileEditorDialog),
        matching: find.byType(TextField),
      );
      await tester.tap(find.byTooltip('Paste table'));
      await tester.pumpAndSettle();
      await tester.enterText(input, '10\t1e100');
      await tester.tap(find.text('Save'));
      await tester.pump();
      expect(find.text('Value exceeds float32 range.'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('1.0'), findsOneWidget);
      expect(find.text('2.0'), findsOneWidget);
      expect(find.textContaining('No local changes'), findsOneWidget);
      await tester.tap(find.byTooltip('Paste table'));
      await tester.pumpAndSettle();
      await tester.enterText(input, '10\t11\n12\t13');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('10.0'), findsOneWidget);
      expect(find.text('13.0'), findsOneWidget);
      await tester.tap(find.byTooltip('Undo'));
      await tester.pumpAndSettle();
      expect(find.text('1.0'), findsOneWidget);
      expect(find.text('5.0'), findsOneWidget);
      expect(find.textContaining('No local changes'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'new lookup has per-column types, no data rows and blank inputs',
    (tester) async {
      final transport = await setup(tester, width: 390);
      await tester.tap(find.text('New file'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('NPY'));
      await tester.pumpAndSettle();
      await tester.enterText(textArea('new.npy'), 'lookup.npy');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      await tester.enterText(textArea('4'), '2');
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('npy-column-name-0')),
        'rpm',
      );
      await tester.enterText(
        find.byKey(const ValueKey('npy-column-name-1')),
        'correction',
      );
      await tester.tap(find.byKey(const ValueKey('npy-column-type-0')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('int32').last);
      await tester.pumpAndSettle();
      expect(find.text('Initial cell value'), findsNothing);
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();
      expect(find.text('0 rows · 2 columns'), findsOneWidget);
      expect(find.text('rpm\nint32'), findsOneWidget);
      final first = find.byKey(const ValueKey('npy-new-cell-0'));
      final second = find.byKey(const ValueKey('npy-new-cell-1'));
      expect(tester.widget<TextField>(first).controller!.text, isEmpty);
      expect(tester.widget<TextField>(second).controller!.text, isEmpty);
      await uploadFile(tester);
      final empty = NpyArray.parse(transport.files['lookup.npy']!);
      expect(empty.shape, [0]);
      expect(empty.fields.map((f) => f.typeName), ['int32', 'float32']);
      await tester.enterText(first, '1200');
      await tester.pumpAndSettle();
      await tester.enterText(second, '1.5');
      await tester.pumpAndSettle();
      final upload = find.widgetWithText(FilledButton, 'Upload to device');
      expect(tester.widget<FilledButton>(upload).onPressed, isNull);
      await tester.tap(find.text('Add row'));
      await tester.pumpAndSettle();
      expect(find.text('1 rows · 2 columns'), findsOneWidget);
      expect(tester.widget<TextField>(first).controller!.text, isEmpty);
      final before = transport.calls.length;
      await uploadFile(tester);
      final row = NpyArray.parse(transport.files['lookup.npy']!);
      expect(row.valueAt([0, 0]), '1200');
      expect(row.valueAt([0, 1]), '1.5');
      expect(transport.calls.skip(before).map((c) => c.$1), [
        FileService.getInfo,
        FileService.read,
        FileService.write,
        FileService.write,
        FileService.read,
      ]);
      await tester.enterText(textArea('1200'), '1.5');
      await tester.pumpAndSettle();
      expect(find.text('Enter a whole number.'), findsNothing);
      expect(invalidCells(), findsOneWidget);
      await tester.enterText(textArea('1.5').first, '1201');
      await tester.pumpAndSettle();
      expect(find.text('Enter a whole number.'), findsNothing);
      final beforeEdit = transport.calls.length;
      await uploadFile(tester);
      final updated = NpyArray.parse(transport.files['lookup.npy']!);
      expect(updated.valueAt([0, 0]), '1201');
      expect(updated.valueAt([0, 1]), '1.5');
      expect(transport.calls[beforeEdit].$1, FileService.getInfo);
      final changes = transport.calls
          .skip(beforeEdit + 1)
          .where((c) => c.$1 == FileService.write)
          .toList();
      expect(changes.map((c) => c.$1), everyElement(FileService.write));
      expect(
        changes.fold<int>(0, (n, c) => n + c.$2.length - 6 - c.$2[5]),
        lessThanOrEqualTo(4),
      );
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'lookup schema validates counts and duplicate names and cancels without writing',
    (tester) async {
      final transport = await setup(tester);
      await tester.tap(find.text('New file'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('NPY'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      final count = find.widgetWithText(TextField, 'Number of columns');
      for (final value in ['0', '-1', '257', '1.5']) {
        await tester.enterText(count, value);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Create'));
        await tester.pumpAndSettle();
        expect(
          find.text('Enter a whole number of columns from 1 to 256.'),
          findsOneWidget,
        );
      }
      await tester.enterText(count, '2');
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('npy-column-name-0')),
        'same',
      );
      await tester.enterText(
        find.byKey(const ValueKey('npy-column-name-1')),
        'same',
      );
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();
      expect(
        find.text('Column names must be unique and cannot contain NUL.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(transport.files.containsKey('new.npy'), isFalse);
      expect(transport.calls.where((c) => c.$1 == FileService.write), isEmpty);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'inline invalid cell blocks upload and can be corrected or undone',
    (tester) async {
      final transport = await setup(tester);
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      final cell = textArea('2.0');
      await tester.enterText(cell, '-');
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Invalid floating point value.'), findsNothing);
      expect(invalidCells(), findsOneWidget);
      expect(
        find
            .widgetWithText(FilledButton, 'Upload to device')
            .evaluate()
            .single
            .widget,
        isA<FilledButton>().having((b) => b.onPressed, 'onPressed', isNull),
      );
      expect(transport.calls.where((c) => c.$1 == FileService.write), isEmpty);
      await tester.enterText(textArea('-'), '-12.5');
      await tester.pumpAndSettle();
      expect(find.text('Invalid floating point value.'), findsNothing);
      expect(textArea('-12.5'), findsOneWidget);
      await tester.enterText(textArea('-12.5'), 'bad');
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Undo'));
      await tester.pumpAndSettle();
      expect(textArea('-12.5'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'add and delete selected NPY row preserve data and support undo',
    (tester) async {
      final transport = await setup(tester);
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add row'));
      await tester.pumpAndSettle();
      expect(find.textContaining('shape (3, 3)'), findsOneWidget);
      expect(textArea('0.0'), findsNWidgets(3));
      await tester.enterText(textArea('0.0').first, '42');
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Delete row'));
      await tester.pumpAndSettle();
      expect(find.textContaining('shape (2, 3)'), findsOneWidget);
      expect(textArea('42'), findsNothing);
      await tester.tap(find.byTooltip('Undo'));
      await tester.pumpAndSettle();
      expect(find.textContaining('shape (3, 3)'), findsOneWidget);
      expect(textArea('42.0'), findsOneWidget);
      await tester.tap(find.byTooltip('Redo'));
      await tester.pumpAndSettle();
      expect(find.textContaining('shape (2, 3)'), findsOneWidget);
      final before = transport.calls.length;
      await uploadFile(tester);
      // Adding and then removing the row returned to the original bytes.
      expect(transport.calls.skip(before), isEmpty);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'selecting a cell deletes that row, including the final row; add restores an empty array',
    (tester) async {
      final transport = await setup(tester);
      transport.files['values.npy'] = NpyArray.create(
        type: 'int16',
        shape: [1, 2],
        initialValue: '7',
      ).bytes;
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      await tester.tap(tappableCell(textArea('7').first));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Delete row'));
      await tester.pumpAndSettle();
      expect(find.textContaining('shape (0, 2)'), findsOneWidget);
      await tester.tap(find.text('Add row'));
      await tester.pumpAndSettle();
      expect(find.textContaining('shape (1, 2)'), findsOneWidget);
      expect(textArea('0'), findsNWidgets(2));
      await uploadFile(tester);
      expect(
        NpyArray.parse(transport.files['values.npy']!).valueAt([0, 1]),
        '0',
      );
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'cell keyboard Enter moves down, Tab moves across and Escape restores the original value',
    (tester) async {
      await setup(tester);
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      final first = textArea('1.0');
      await tester.tap(tappableCell(first));
      await tester.pumpAndSettle();
      final controller = tester.widget<TextField>(first).controller!;
      expect(
        controller.selection,
        const TextSelection(baseOffset: 0, extentOffset: 3),
      );
      await tester.enterText(first, '8');
      await tester.pump();
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pumpAndSettle();
      expect(
        tester.widget<TextField>(textArea('4.0')).focusNode!.hasFocus,
        isTrue,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expect(
        tester.widget<TextField>(textArea('5.0')).focusNode!.hasFocus,
        isTrue,
      );
      await tester.enterText(textArea('5.0'), '99');
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(textArea('5.0'), findsOneWidget);
      expect(textArea('99'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'lookup paste validates each column type and delete/undo preserve records',
    (tester) async {
      final transport = await setup(tester);
      transport.files['values.npy'] = File(
        'test/features/dronecan_devices/data/services/fixtures/records.npy',
      ).readAsBytesSync();
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Paste table'));
      await tester.pumpAndSettle();
      final input = find.descendant(
        of: find.byType(FileEditorDialog),
        matching: find.byType(TextField),
      );
      await tester.enterText(input, '1.5\t3.75\ttrue');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a whole number.'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(textArea('1000'), findsOneWidget);
      expect(textArea('1.25'), findsOneWidget);
      await tester.tap(find.byTooltip('Paste table'));
      await tester.pumpAndSettle();
      await tester.enterText(input, '3000\t3.75\ttrue');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      final before = transport.calls.length;
      await uploadFile(tester);
      final table = NpyArray.parse(transport.files['values.npy']!);
      expect(table.valueAt([0, 0]), '3000');
      expect(table.valueAt([0, 1]), '3.75');
      expect(table.valueAt([0, 2]), 'true');
      expect(table.valueAt([1, 0]), '2000');
      expect(transport.calls.skip(before).map((c) => c.$1), [
        FileService.getInfo,
        FileService.read,
        FileService.write,
        FileService.write,
        FileService.read,
      ]);
      await tester.tap(tappableCell(textArea('3000')));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Delete row'));
      await tester.pumpAndSettle();
      expect(find.text('1 rows · 3 columns'), findsOneWidget);
      expect(textArea('2000'), findsOneWidget);
      expect(textArea('3000'), findsNothing);
      await tester.tap(find.byTooltip('Undo'));
      await tester.pumpAndSettle();
      expect(textArea('3000'), findsOneWidget);
      expect(textArea('3.75'), findsOneWidget);
      final draft = find.byKey(const ValueKey('npy-new-cell-0'));
      await tester.enterText(draft, '99');
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Undo'));
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(draft).controller!.text, isEmpty);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'Enter in the final lookup input adds a row and focuses the next blank row',
    (tester) async {
      final transport = await setup(tester, width: 390);
      transport.files['values.npy'] = NpyArray.createTable([
        const NpyColumn('rpm', 'int32'),
        const NpyColumn('correction', 'float32'),
      ]).bytes;
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      final first = find.byKey(const ValueKey('npy-new-cell-0'));
      final last = find.byKey(const ValueKey('npy-new-cell-1'));
      await tester.enterText(first, '1200');
      await tester.pump();
      await tester.enterText(last, '1.25');
      await tester.pump();
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pumpAndSettle();
      expect(find.text('1 rows · 2 columns'), findsOneWidget);
      expect(tester.widget<TextField>(first).controller!.text, isEmpty);
      expect(tester.widget<TextField>(first).focusNode!.hasFocus, isTrue);
      expect(
        tester.getTopLeft(find.byKey(const ValueKey('npy-add-row'))).dy,
        greaterThan(tester.getBottomLeft(last).dy),
      );
      await tester.enterText(first, '1300');
      await tester.pump();
      await tester.enterText(last, 'bad');
      await tester.pump();
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pumpAndSettle();
      expect(find.text('1 rows · 2 columns'), findsOneWidget);
      expect(find.text('Invalid floating point value.'), findsNothing);
      expect(invalidCells(), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'Enter in the bottom-right numeric cell appends a row without a dialog',
    (tester) async {
      await setup(tester);
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      await tester.tap(tappableCell(textArea('6.0')));
      await tester.pumpAndSettle();
      await tester.testTextInput.receiveAction(TextInputAction.next);
      await tester.pumpAndSettle();
      expect(find.textContaining('shape (3, 3)'), findsOneWidget);
      expect(find.byType(AlertDialog), findsNothing);
      final firstNew = find.descendant(
        of: find.byKey(const ValueKey('npy-cell-2,0')),
        matching: find.byType(TextField),
      );
      expect(tester.widget<TextField>(firstNew).focusNode!.hasFocus, isTrue);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'mobile worksheet pans in both axes including actions and reaches rows/columns beyond former page limits',
    (tester) async {
      final transport = await setup(tester, width: 390);
      transport.files['values.npy'] = NpyArray.create(
        type: 'float32',
        shape: [120, 12],
      ).bytes;
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Row offset'), findsNothing);
      expect(find.textContaining('Column offset'), findsNothing);
      expect(find.byIcon(Icons.chevron_left), findsNothing);
      expect(find.byIcon(Icons.chevron_right), findsNothing);
      final horizontal = tester
          .widget<SingleChildScrollView>(
            find.byKey(const ValueKey('npy-sheet-horizontal')),
          )
          .controller!;
      final vertical = tester
          .widget<CustomScrollView>(
            find.byKey(const ValueKey('npy-sheet-vertical')),
          )
          .controller!;
      final cell = find.byKey(const ValueKey('npy-cell-0,0'));
      await tester.dragFrom(tester.getCenter(cell), const Offset(-240, 0));
      await tester.pumpAndSettle();
      expect(horizontal.offset, greaterThan(100));
      expect(
        tester.getTopLeft(find.byKey(const ValueKey('file-editor-header'))).dx,
        lessThan(0),
      );
      await tester.dragFrom(const Offset(200, 650), const Offset(0, -480));
      await tester.pumpAndSettle();
      expect(vertical.offset, greaterThan(100));
      expect(
        tester
            .getTopLeft(
              find.byKey(
                const ValueKey('file-editor-header'),
                skipOffstage: false,
              ),
            )
            .dy,
        lessThan(0),
      );
      horizontal.jumpTo(horizontal.position.maxScrollExtent);
      vertical.jumpTo(vertical.position.maxScrollExtent);
      await tester.pumpAndSettle();
      final finalCell = find.byKey(const ValueKey('npy-cell-119,11'));
      expect(finalCell, findsOneWidget);
      final finalInput = find.descendant(
        of: finalCell,
        matching: find.byType(TextField),
      );
      await tester.enterText(finalInput, 'bad');
      await tester.pumpAndSettle();
      horizontal.jumpTo(0);
      vertical.jumpTo(0);
      await tester.pumpAndSettle();
      horizontal.jumpTo(horizontal.position.maxScrollExtent);
      vertical.jumpTo(vertical.position.maxScrollExtent);
      await tester.pumpAndSettle();
      expect(find.text('Invalid floating point value.'), findsNothing);
      expect(invalidCells(), findsOneWidget);
      expect(
        find.descendant(of: finalCell, matching: textArea('bad')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'Tab reaches columns outside the viewport and Shift Tab comes back',
    (tester) async {
      final transport = await setup(tester, width: 390);
      transport.files['values.npy'] = NpyArray.create(
        type: 'int32',
        shape: [2, 12],
      ).bytes;
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('npy-cell-0,0')));
      await tester.pumpAndSettle();
      for (var c = 1; c <= 4; c++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pumpAndSettle();
        final field = find.descendant(
          of: find.byKey(ValueKey('npy-cell-0,$c')),
          matching: find.byType(TextField),
        );
        expect(
          tester.widget<TextField>(field).focusNode!.hasFocus,
          isTrue,
          reason:
              'Tab target column $c, focus=${FocusManager.instance.primaryFocus}',
        );
      }
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();
      final previous = find.descendant(
        of: find.byKey(const ValueKey('npy-cell-0,3')),
        matching: find.byType(TextField),
      );
      expect(tester.widget<TextField>(previous).focusNode!.hasFocus, isTrue);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'NPY fields fill square cells and invalid values only change color',
    (tester) async {
      await setup(tester, width: 390);
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      final cell = find.byKey(const ValueKey('npy-cell-0,1'));
      final input = find.descendant(of: cell, matching: find.byType(TextField));
      expect(tester.getSize(cell).height, EditorMetrics.rowHeight);
      expect(tester.getSize(input).height, EditorMetrics.rowHeight);
      await tester.enterText(input, 'bad');
      await tester.pumpAndSettle();
      expect(find.text('Invalid floating point value.'), findsNothing);
      expect(invalidCells(), findsOneWidget);
      final decoration = tester.widget<TextField>(input).decoration!;
      expect(decoration.errorText, isNull);
      expect(decoration.enabledBorder, InputBorder.none);
      expect(decoration.focusedBorder, InputBorder.none);
      final box = tester.widget<DecoratedBox>(
        find
            .descendant(of: invalidCells(), matching: find.byType(DecoratedBox))
            .first,
      );
      final border = (box.decoration as BoxDecoration).border! as Border;
      expect(
        border.top.color,
        Theme.of(tester.element(input)).colorScheme.error,
      );
      expect((box.decoration as BoxDecoration).borderRadius, isNull);
      expect(tester.getSize(input).height, EditorMetrics.rowHeight);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'hex view pans through the complete file with its header and actions',
    (tester) async {
      final transport = await setup(tester, width: 390);
      transport.files['config.txt'] = Uint8List.fromList(
        List.generate(2048, (i) => i % 256),
      );
      await tester.tap(find.text('config.txt'));
      await tester.pumpAndSettle();
      final horizontal = tester
          .widget<SingleChildScrollView>(
            find.byKey(const ValueKey('hex-sheet-horizontal')),
          )
          .controller!;
      final vertical = tester
          .widget<CustomScrollView>(
            find.byKey(const ValueKey('hex-sheet-vertical')),
          )
          .controller!;
      await tester.dragFrom(
        tester.getCenter(find.byKey(const ValueKey('hex-byte-0'))),
        const Offset(-240, 0),
      );
      await tester.pumpAndSettle();
      expect(horizontal.offset, greaterThan(100));
      expect(
        tester.getTopLeft(find.byKey(const ValueKey('file-editor-header'))).dx,
        lessThan(0),
      );
      await tester.dragFrom(const Offset(200, 650), const Offset(0, -480));
      await tester.pumpAndSettle();
      expect(vertical.offset, greaterThan(100));
      expect(
        tester
            .getTopLeft(
              find.byKey(
                const ValueKey('file-editor-header'),
                skipOffstage: false,
              ),
            )
            .dy,
        lessThan(0),
      );
      horizontal.jumpTo(0);
      vertical.jumpTo(0);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Go to offset'));
      await tester.pumpAndSettle();
      final offset = find.descendant(
        of: find.byType(FileEditorDialog),
        matching: find.byType(TextField),
      );
      await tester.enterText(offset, '0x07F0');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(vertical.offset, greaterThan(4000));
      expect(find.byKey(const ValueKey('hex-byte-2047')), findsOneWidget);
      expect(find.byIcon(Icons.chevron_left), findsNothing);
      expect(find.byIcon(Icons.chevron_right), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'editor switching keeps the same compact header, tabs and action treatment',
    (tester) async {
      await setup(tester, width: 390);
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      final header = find.byKey(const ValueKey('file-editor-header'));
      final original = tester.getRect(header);
      for (final name in ['Hex', 'Text', 'NPY table']) {
        await tester.tap(find.text(name));
        await tester.pumpAndSettle();
        expect(tester.getRect(header), original);
        expect(find.byType(EditorTabs), findsOneWidget);
        expect(find.byType(ChoiceChip), findsNothing);
        expect(find.byType(FilterChip), findsNothing);
        expect(find.byType(EditorToolbar), findsOneWidget);
        final save = tester.widget<FilledButton>(
          find.widgetWithText(FilledButton, 'Upload to device'),
        );
        expect(save.style, isNull);
        final themeStyle = Theme.of(tester.element(header))
            .filledButtonTheme
            .style!;
        expect(
          (themeStyle.shape!.resolve({})! as RoundedRectangleBorder)
              .borderRadius,
          BorderRadius.circular(10),
        );
      }
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'draft row survives layout changes and can be uploaded afterwards',
    (tester) async {
      final transport = await setup(tester);
      transport.files['values.npy'] = NpyArray.createTable([
        const NpyColumn('rpm', 'int32'),
        const NpyColumn('factor', 'float32'),
      ]).bytes;
      await tester.tap(find.text('values.npy'));
      await tester.pumpAndSettle();
      final first = find.byKey(const ValueKey('npy-new-cell-0'));
      final second = find.byKey(const ValueKey('npy-new-cell-1'));
      await tester.enterText(first, '1200');
      await tester.enterText(second, 'invalid');
      await tester.pumpAndSettle();
      tester.view.physicalSize = const Size(390, 900);
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(first).controller!.text, '1200');
      expect(tester.widget<TextField>(second).controller!.text, 'invalid');
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Upload to device'),
            )
            .onPressed,
        isNull,
      );
      expect(transport.calls.where((c) => c.$1 == FileService.write), isEmpty);
      await tester.enterText(second, '1.25');
      tester.view.physicalSize = const Size(1100, 900);
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(first).controller!.text, '1200');
      expect(tester.widget<TextField>(second).controller!.text, '1.25');
      await tester.tap(find.text('Add row'));
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(first).controller!.text, isEmpty);
      expect(tester.widget<TextField>(second).controller!.text, isEmpty);
      await uploadFile(tester);
      final array = NpyArray.parse(transport.files['values.npy']!);
      expect(array.shape, [1]);
      expect(array.valueAt([0, 0]), '1200');
      expect(array.valueAt([0, 1]), '1.25');
      expect(tester.takeException(), isNull);
    },
  );

  for (final draft in [false, true]) {
    testWidgets(
      'tapping a focused ${draft ? 'draft' : 'stored'} NPY cell reopens the keyboard',
      (tester) async {
        final transport = await setup(tester, width: 390);
        if (draft) {
          transport.files['values.npy'] = NpyArray.createTable([
            const NpyColumn('rpm', 'int32'),
          ]).bytes;
        }
        await tester.tap(find.text('values.npy'));
        await tester.pumpAndSettle();
        final cell = find.byKey(
          ValueKey(draft ? 'npy-new-cell-0' : 'npy-cell-0,1'),
        );
        final input = draft
            ? cell
            : find.descendant(of: cell, matching: find.byType(TextField));
        final tapTarget = draft
            ? find.ancestor(of: cell, matching: find.byType(EditorCellInput))
            : cell;
        await tester.tap(tapTarget);
        await tester.pumpAndSettle();
        expect(tester.testTextInput.isVisible, isTrue);
        final field = tester.widget<TextField>(input);
        expect(field.focusNode!.hasFocus, isTrue);
        tester.testTextInput.hide();
        await tester.pumpAndSettle();
        expect(tester.testTextInput.isVisible, isFalse);
        await tester.tap(tapTarget);
        await tester.pumpAndSettle();
        expect(tester.testTextInput.isVisible, isTrue);
        expect(
          field.controller!.selection,
          TextSelection(
            baseOffset: 0,
            extentOffset: field.controller!.text.length,
          ),
        );
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets(
    'large text has no clipped internal scroll area with wrapping on or off',
    (tester) async {
      final transport = await setup(
        tester,
        textScaler: const TextScaler.linear(2),
      );
      transport.files['config.txt'] = Uint8List.fromList(
        utf8.encode(
          List.generate(40, (i) => 'line $i: ${'x' * 100}').join('\n'),
        ),
      );
      await tester.tap(find.text('config.txt'));
      await tester.pumpAndSettle();
      final field = find.byKey(const ValueKey('text-content'));
      final vertical = tester
          .widget<CustomScrollView>(
            find.byKey(const ValueKey('text-sheet-vertical')),
          )
          .controller!;
      final horizontal = tester
          .widget<SingleChildScrollView>(
            find.byKey(const ValueKey('text-sheet-horizontal')),
          )
          .controller!;
      expect(horizontal.position.maxScrollExtent, greaterThan(0));
      for (final wrap in [false, true]) {
        if (wrap) {
          await tester.tap(find.byTooltip('Wrap lines'));
          await tester.pumpAndSettle();
          expect(horizontal.position.maxScrollExtent, 0);
        }
        final inner = tester.state<ScrollableState>(
          find.descendant(of: field, matching: find.byType(Scrollable)),
        );
        expect(inner.position.maxScrollExtent, 0);
        expect(vertical.position.maxScrollExtent, greaterThan(0));
        vertical.jumpTo(vertical.position.maxScrollExtent);
        await tester.pumpAndSettle();
        expect(inner.position.pixels, 0);
        vertical.jumpTo(0);
        await tester.pumpAndSettle();
      }
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Slovak actions fit a narrow phone and show localized device errors',
    (tester) async {
      final transport = await setup(
        tester,
        width: 360,
        locale: const Locale('sk'),
      );
      await tester.tap(find.text('config.txt'));
      await tester.pumpAndSettle();
      await tester.enterText(textArea('hello\n'), 'changed');
      await tester.pumpAndSettle();
      transport.failWrite = true;
      await uploadFile(tester, label: 'Nahrať do zariadenia');
      expect(
        find.textContaining('Úložisko zariadenia je plné.'),
        findsOneWidget,
      );
      expect(find.textContaining('Device storage full'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'new NPY dialog actions remain reachable above a landscape keyboard',
    (tester) async {
      await setup(tester, width: 640);
      tester.view.physicalSize = const Size(640, 360);
      tester.view.viewInsets = const FakeViewPadding(bottom: 120);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();
      await tester.tap(find.text('New file'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('NPY'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Save'));
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Create'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create'));
      await tester.pumpAndSettle();
      expect(find.byType(FileEditorDialog), findsNothing);
      expect(find.text('0 rows · 4 columns'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('invalid UTF-8 cannot be changed through replace all', (
    tester,
  ) async {
    final transport = await setup(tester);
    final original = Uint8List.fromList([255, 254, 253]);
    transport.files['config.txt'] = original;
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Text'));
    await tester.pumpAndSettle();
    expect(find.text('Not valid UTF-8. Use the hex editor.'), findsOneWidget);
    await tester.tap(find.byTooltip('Find'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byWidgetPredicate(
        (w) => w is TextField && w.decoration?.hintText == 'Find',
      ),
      'x',
    );
    final replace = tester.widget<TextButton>(
      find.widgetWithText(TextButton, 'Replace all'),
    );
    expect(replace.onPressed, isNull);
    expect(
      tester
          .widget<FilledButton>(
            find.widgetWithText(FilledButton, 'Upload to device'),
          )
          .onPressed,
      isNull,
    );
    expect(transport.files['config.txt'], original);
    expect(transport.calls.where((c) => c.$1 == FileService.write), isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('text view keeps shared scrolling and find/replace behavior', (
    tester,
  ) async {
    final transport = await setup(tester, width: 390);
    await tester.tap(find.text('config.txt'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Find'));
    await tester.pumpAndSettle();
    final findInput = find.byWidgetPredicate(
      (w) => w is TextField && w.decoration?.hintText == 'Find',
    );
    final replaceInput = find.byWidgetPredicate(
      (w) => w is TextField && w.decoration?.hintText == 'Replace with',
    );
    await tester.enterText(findInput, 'hello');
    await tester.enterText(replaceInput, 'world');
    await tester.tap(find.byTooltip('Replace all'));
    await tester.pumpAndSettle();
    expect(textArea('world\n'), findsOneWidget);
    await uploadFile(tester);
    expect(utf8.decode(transport.files['config.txt']!), 'world\n');
    expect(find.byType(EditorCanvas), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
