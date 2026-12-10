import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stork/features/dronecan_devices/data/services/npy_array.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_node.dart';
import 'package:stork/features/dronecan_devices/presentation/components/file_editors/editor_chrome.dart';
import 'package:stork/features/dronecan_devices/presentation/components/file_editors/editor_dialogs.dart';
import 'package:stork/features/dronecan_devices/presentation/components/file_editors/new_npy_dialog.dart';
import 'package:stork/features/dronecan_devices/presentation/pages/dronecan_files_page.dart';

import '../features/dronecan_devices/helpers/fake_dronecan_files_transport.dart';

typedef FileVisualPump = Future<void> Function(
  WidgetTester,
  Widget,
  Brightness,
  Size,
  FilesTransport,
);
typedef FileVisualCapture = Future<void> Function(WidgetTester, String);

const _devices = {
  'phone_portrait': Size(412, 892),
  'phone_landscape': Size(892, 412),
  'tablet_portrait': Size(800, 1280),
  'tablet_landscape': Size(1280, 800),
};

NpyArray _lookup({bool empty = false}) {
  var table = NpyArray.createTable([
    const NpyColumn('rpm', 'int32'),
    const NpyColumn('correction', 'float32'),
    const NpyColumn('enabled', 'bool'),
  ]);
  if (empty) return table;
  const values = [
    ['1200', '0.85', 'true'],
    ['2400', '1.125', 'true'],
    ['3600', '1.375', 'false'],
  ];
  for (var row = 0; row < values.length; row++) {
    table = table.appendAlongAxis(0);
    for (var column = 0; column < values[row].length; column++) {
      final offset = table.offsetOf([row, column]);
      final bytes = table.encodeCell([row, column], values[row][column]);
      table.bytes.setRange(offset, offset + bytes.length, bytes);
    }
  }
  return table;
}

/// Registered by stork_visual_test.dart so the normal runner captures and
/// compares these references and includes them in its offline gallery.
void registerDroneCanFileVisuals({
  required FileVisualPump pump,
  required FileVisualCapture capture,
}) {
  Future<void> open(
    WidgetTester tester,
    Brightness brightness,
    Size size, {
    required String editor,
    bool empty = false,
    TextScaler textScaler = TextScaler.noScaling,
  }) async {
    final oldCursor = EditableText.debugDeterministicCursor;
    EditableText.debugDeterministicCursor = true;
    addTearDown(() => EditableText.debugDeterministicCursor = oldCursor);
    final transport = FilesTransport();
    transport.files
      ..clear()
      ..addAll({
        'config.txt': Uint8List.fromList(
          utf8.encode(
            '# Device configuration\n'
            'device.name = stork\n'
            'sample_rate = 50\n'
            'lookup.enabled = true\n\n'
            '# Calibration\n'
            'offset = 1.25\n',
          ),
        ),
        'lookup.npy': _lookup(empty: empty).bytes,
        'memory.bin': Uint8List.fromList(
          List.generate(1024, (i) => (i * 17 + 3) & 255),
        ),
      });
    await pump(
      tester,
      Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: textScaler),
          child: DroneCanFilesPage(
            node: DroneCanNode(
              nodeId: 42,
              name: 'stork.lookup',
              health: DroneCanNodeHealth.ok,
              mode: DroneCanNodeMode.operational,
              uptimeSec: 120,
              lastSeen: DateTime.utc(2026, 12, 8, 12),
            ),
          ),
        ),
      ),
      brightness,
      size,
      transport,
    );
    await tester.tap(
      find.text(
        editor == 'Text'
            ? 'config.txt'
            : editor == 'Hex'
            ? 'memory.bin'
            : 'lookup.npy',
      ),
    );
    await tester.pumpAndSettle();
    if (editor == 'Hex') {
      await tester.tap(find.text('Hex'));
      await tester.pumpAndSettle();
    }
    expect(find.byType(EditorTabs), findsOneWidget);
    expect(find.byType(EditorToolbar), findsOneWidget);
    expect(find.byType(ChoiceChip), findsNothing);
    expect(find.byType(FilterChip), findsNothing);
  }

  for (final device in _devices.entries) {
    for (final brightness in Brightness.values) {
      final suffix = '${device.key}_en_${brightness.name}';
      testWidgets('dronecan_file_dialogs_$suffix', (tester) async {
        await open(tester, brightness, device.value, editor: 'Text');
        final context = tester.element(find.byType(DroneCanFilesPage));
        unawaited(
          fileInputDialog(context, title: 'Device path', initial: 'config.txt'),
        );
        await tester.pumpAndSettle();
        await capture(tester, 'dronecan_file_path_dialog_$suffix');
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        unawaited(
          fileConfirm(
            context,
            'Discard local changes?',
            'This file has changes that have not been saved to the device.',
            'Discard',
          ),
        );
        await tester.pumpAndSettle();
        await capture(tester, 'dronecan_file_confirm_dialog_$suffix');
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        unawaited(newNpyDialog(context));
        await tester.pumpAndSettle();
        await capture(tester, 'dronecan_file_new_npy_dialog_$suffix');
      });
      testWidgets('dronecan_file_text_$suffix', (tester) async {
        await open(tester, brightness, device.value, editor: 'Text');
        expect(find.byKey(const ValueKey('text-content')), findsOneWidget);
        await capture(tester, 'dronecan_file_text_$suffix');
      });
      testWidgets('dronecan_file_text_large_$suffix', (tester) async {
        await open(
          tester,
          brightness,
          device.value,
          editor: 'Text',
          textScaler: const TextScaler.linear(2),
        );
        final field = find.byKey(const ValueKey('text-content'));
        final inner = tester.state<ScrollableState>(
          find.descendant(of: field, matching: find.byType(Scrollable)),
        );
        expect(inner.position.maxScrollExtent, 0);
        await capture(tester, 'dronecan_file_text_large_$suffix');
      });
      testWidgets('dronecan_file_hex_$suffix', (tester) async {
        await open(tester, brightness, device.value, editor: 'Hex');
        expect(find.byKey(const ValueKey('hex-byte-0')), findsOneWidget);
        expect(find.byIcon(Icons.chevron_left), findsNothing);
        expect(find.byIcon(Icons.chevron_right), findsNothing);
        await capture(tester, 'dronecan_file_hex_$suffix');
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
        horizontal.jumpTo(math.min(180, horizontal.position.maxScrollExtent));
        vertical.jumpTo(math.min(264, vertical.position.maxScrollExtent));
        await tester.pumpAndSettle();
        expect(vertical.offset, greaterThan(0));
        await capture(tester, 'dronecan_file_hex_scrolled_$suffix');
      });
      testWidgets('dronecan_file_npy_$suffix', (tester) async {
        await open(tester, brightness, device.value, editor: 'NPY');
        final input = find.descendant(
          of: find.byKey(const ValueKey('npy-cell-0,1')),
          matching: find.byType(TextField),
        );
        expect(tester.getSize(input).height, EditorMetrics.rowHeight);
        await capture(tester, 'dronecan_file_npy_$suffix');
        await tester.enterText(input, 'invalid');
        await tester.pumpAndSettle();
        expect(find.text('Enter a valid number.'), findsNothing);
        expect(tester.getSize(input).height, EditorMetrics.rowHeight);
        expect(tester.widget<TextField>(input).decoration!.errorText, isNull);
        expect(
          find.byWidgetPredicate(
            (w) => w is EditorCellInput && w.error != null,
          ),
          findsOneWidget,
        );
        await capture(tester, 'dronecan_file_npy_invalid_$suffix');
      });
      testWidgets('dronecan_file_npy_empty_$suffix', (tester) async {
        await open(
          tester,
          brightness,
          device.value,
          editor: 'NPY',
          empty: true,
        );
        expect(find.text('0 rows · 3 columns'), findsOneWidget);
        final rpm = find.byKey(const ValueKey('npy-new-cell-0'));
        final correction = find.byKey(const ValueKey('npy-new-cell-1'));
        expect(tester.widget<TextField>(rpm).controller!.text, isEmpty);
        expect(tester.getSize(rpm).height, EditorMetrics.rowHeight);
        await capture(tester, 'dronecan_file_npy_empty_$suffix');
        await tester.enterText(rpm, '1400');
        await tester.enterText(correction, 'invalid');
        await tester.ensureVisible(find.byKey(const ValueKey('npy-add-row')));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('npy-add-row')));
        await tester.pumpAndSettle();
        expect(find.text('0 rows · 3 columns'), findsOneWidget);
        expect(tester.getSize(correction).height, EditorMetrics.rowHeight);
        expect(find.text('Enter a valid number.'), findsNothing);
        expect(find.text('Enter a value.'), findsNothing);
        expect(
          find.byWidgetPredicate(
            (w) => w is EditorCellInput && w.error != null,
          ),
          findsNWidgets(2),
        );
        await capture(tester, 'dronecan_file_npy_draft_invalid_$suffix');
      });
    }
  }
}
