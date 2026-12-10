import 'package:stork/features/dronecan_devices/domain/models/dronecan_graph.dart';
import 'package:clock/clock.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stork/features/dronecan_devices/presentation/components/dronecan_chart_gestures.dart';
import 'package:stork/features/dronecan_devices/presentation/pages/dronecan_graphs_page.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_graph_provider.dart';
import 'package:stork/l10n/localizations.dart';
import 'package:stork/features/map/presentation/components/dialogs/base_details_dialog.dart';
import 'package:stork/features/map/presentation/components/controls/draggable_overlay.dart';

import '../../helpers/fake_dronecan_graph_repository.dart';

void main() {
  late FakeDroneCanGraphRepository repository;
  late ProviderContainer container;
  Future<void> mount(
    WidgetTester tester, {
    String locale = 'en',
    double scale = 1,
  }) async {
    repository = FakeDroneCanGraphRepository();
    container = ProviderContainer(
      overrides: [
        droneCanGraphRepositoryProvider.overrideWith((ref) => repository),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await repository.changes.close();
    });
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: const Scaffold(body: DroneCanGraphsPage()),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
  }

  Future<void> addSeries(WidgetTester tester, String field) async {
    final dropdowns = find.byType(DropdownButtonFormField<String>);
    await tester.tap(dropdowns.first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Engine status (1120) · Node 7 · ECU 0').last);
    await tester.pumpAndSettle();
    await tester.tap(dropdowns.last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(field).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to graph'));
    await tester.pump();
  }

  testWidgets(
    'choose two fields, capture separately, customize, navigate and remove',
    (tester) async {
      await withClock(Clock.fixed(graphTestTime), () async {
        await mount(tester);
        await addSeries(tester, 'engine_speed_rpm (rpm)');
        await addSeries(tester, 'cylinders[0].cylinder_head_temperature (°C)');
        final controller = container.read(droneCanGraphProvider.notifier);
        repository.changes.add(
          graphTestFrame(
            at: graphTestTime.subtract(const Duration(seconds: 1)),
            rpm: 2800,
            cht: 160,
          ),
        );
        repository.changes.add(graphTestFrame(rpm: 3000, cht: 170));
        await tester.pump(const Duration(milliseconds: 250));
        expect(controller.history.series.length, 2);
        expect(controller.history.series.first.points.last.value, 3000);
        expect(controller.history.series.last.points.last.value, 170);
        final settings = find.byTooltip('Y axis range').first;
        await tester.ensureVisible(settings);
        await tester.tap(settings);
        await tester.pumpAndSettle();
        expect(find.byType(BaseDetailsDialog), findsOneWidget);
        expect(find.byType(DraggableOverlay), findsOneWidget);
        await tester.tap(find.byType(Switch));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextField).first, '10');
        await tester.enterText(find.byType(TextField).last, '5');
        await tester.tap(find.text('Save'));
        await tester.pump();
        expect(
          find.text('Enter finite numbers with minimum less than maximum.'),
          findsOneWidget,
        );
        await tester.enterText(find.byType(TextField).first, '0');
        await tester.enterText(find.byType(TextField).last, '5,000');
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();
        expect(controller.history.series.first.manualRange!.max, 5);
        final color = find.byTooltip('Series color').first;
        await tester.ensureVisible(color);
        await tester.tap(color);
        await tester.pumpAndSettle();
        expect(find.byType(BaseDetailsDialog), findsOneWidget);
        expect(find.byType(DraggableOverlay), findsOneWidget);
        await tester.tap(find.byTooltip('Series color 3'));
        await tester.pumpAndSettle();
        expect(controller.history.series.first.color, 0xff2e7d32);
        final chart = find.byKey(const ValueKey('dronecan-time-chart'));
        await tester.ensureVisible(chart);
        await tester.pumpAndSettle();
        final before = controller.viewport.end;
        await tester.drag(chart, const Offset(70, 0));
        await tester.pump();
        expect(controller.viewport.live, isFalse);
        expect(controller.viewport.end.isBefore(before), isTrue);
        final seconds = controller.viewport.seconds;
        await tester.sendEventToBinding(
          PointerScrollEvent(
            position: tester.getCenter(chart),
            scrollDelta: const Offset(0, -100),
          ),
        );
        await tester.pump();
        expect(controller.viewport.seconds, lessThan(seconds));
        repository.changes.add(graphTestFrame(rpm: 3100));
        await tester.pump(const Duration(milliseconds: 250));
        expect(controller.history.series.first.points.last.value, 3100);
        expect(controller.viewport.end.isBefore(before), isTrue);
        // A two-finger pinch changes the time span, independently of page scroll.
        final center = tester.getCenter(chart);
        final left = await tester.startGesture(
          center - const Offset(30, 0),
          pointer: 1,
        );
        final right = await tester.startGesture(
          center + const Offset(30, 0),
          pointer: 2,
        );
        await tester.pump();
        final beforePinch = controller.viewport.seconds;
        final yBeforePinch = controller.history.series.first.manualRange!;
        await left.moveTo(center - const Offset(80, 0));
        await right.moveTo(center + const Offset(80, 0));
        await tester.pump();
        expect(controller.viewport.seconds, lessThan(beforePinch));
        final yAfterPinch = controller.history.series.first.manualRange!;
        expect(
          yAfterPinch.max - yAfterPinch.min,
          lessThan(yBeforePinch.max - yBeforePinch.min),
        );
        await left.up();
        await right.up();
        await tester.pump(const Duration(milliseconds: 350));
        final yBeforePan = controller.history.series.first.manualRange!;
        await tester.drag(chart, const Offset(0, 40));
        await tester.pump(const Duration(milliseconds: 350));
        expect(
          controller.history.series.first.manualRange!.max,
          greaterThan(yBeforePan.max),
        );
        final live = find.text('Live');
        await tester.ensureVisible(live);
        await tester.tap(live);
        await tester.pump();
        expect(controller.viewport.live, isTrue);
        final remove = find.byTooltip('Remove series').last;
        await tester.ensureVisible(remove);
        await tester.tap(remove);
        await tester.pump();
        expect(controller.history.series.length, 1);
        expect(tester.takeException(), isNull);
      });
    },
  );

  for (final locale in ['en', 'sk']) {
    testWidgets('range actions stay reachable with large $locale text', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await mount(tester, locale: locale, scale: 2);
      final controller = container.read(droneCanGraphProvider.notifier);
      final frame = graphTestFrame();
      controller.add(frame, frame.values.first);
      final line = controller.history.series.single;
      controller.setRange(line, const DroneCanGraphRange(0, 5000));
      await tester.pump();
      final l10n = AppLocalizations.of(
        tester.element(find.byType(DroneCanGraphsPage)),
      )!;
      for (final save in [false, true]) {
        final settings = find.byTooltip(l10n.dronecanGraphRange);
        await tester.ensureVisible(settings);
        await tester.tap(settings);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        final min = find.byType(TextField).first;
        await tester.ensureVisible(min);
        await tester.enterText(min, '100');
        final action = find.widgetWithText(
          save ? FilledButton : TextButton,
          save ? l10n.save : l10n.cancel,
        );
        await tester.ensureVisible(action);
        await tester.pumpAndSettle();
        expect(action.hitTestable(), findsOneWidget);
        await tester.tap(action);
        await tester.pumpAndSettle();
        expect(find.byType(BaseDetailsDialog), findsNothing);
        expect(line.manualRange!.min, save ? 100 : 0);
        expect(line.manualRange!.max, 5000);
        expect(tester.takeException(), isNull);
      }
    });
  }

  for (final action in ['Live', 'Reset']) {
    testWidgets('$action invalidates an active drag until a new gesture', (
      tester,
    ) async {
      await withClock(Clock.fixed(graphTestTime), () async {
        await mount(tester);
        final controller = container.read(droneCanGraphProvider.notifier);
        final frame = graphTestFrame();
        controller.add(frame, frame.values.first);
        final line = controller.history.series.single;
        controller.setRange(line, const DroneCanGraphRange(0, 5000));
        await tester.pump();
        DroneCanChartGestures gestures() => tester
            .widget<DroneCanChartGestures>(find.byType(DroneCanChartGestures));
        final start = ScaleStartDetails(
          localFocalPoint: const Offset(200, 150),
        );
        final update = ScaleUpdateDetails(
          focalPointDelta: const Offset(40, 20),
          scale: 2,
        );
        gestures().onScaleStart(start);
        gestures().onScaleUpdate(update);
        await tester.pump();
        final staleUpdate = gestures().onScaleUpdate;
        final button = action == 'Live'
            ? find.text(action)
            : find.widgetWithIcon(TextButton, Icons.restart_alt);
        await tester.ensureVisible(button);
        await tester.tap(button);
        await tester.pump();
        final end = controller.viewport.end;
        final seconds = controller.viewport.seconds;
        final range = line.manualRange;
        expect(controller.viewport.live, isTrue);
        for (var i = 0; i < 2; i++) {
          staleUpdate(update);
          gestures().onScaleUpdate(update);
          expect(controller.viewport.end, end);
          expect(controller.viewport.seconds, seconds);
          expect(line.manualRange, same(range));
          expect(controller.viewport.live, isTrue);
          await tester.pump();
        }
        gestures().onScaleStart(start);
        gestures().onScaleUpdate(update);
        expect(controller.viewport.live, isFalse);
        expect(controller.viewport.seconds, seconds / 2);
        expect(line.manualRange, isNot(same(range)));
        await tester.pump();
        expect(tester.takeException(), isNull);
      });
    });
  }

  for (final manual in [false, true]) {
    testWidgets(
      'changing series mid-gesture preserves ${manual ? 'manual' : 'auto'} Y range and time panning',
      (tester) async {
        await mount(tester);
        final controller = container.read(droneCanGraphProvider.notifier);
        final frame = graphTestFrame();
        controller.add(frame, frame.values.first);
        controller.add(frame, frame.values.last);
        final first = controller.history.series.first;
        final second = controller.history.series.last;
        controller.setRange(first, const DroneCanGraphRange(0, 5000));
        final range = manual ? const DroneCanGraphRange(100, 200) : null;
        controller.setRange(second, range);
        await tester.pump();
        tester
            .widget<DroneCanChartGestures>(find.byType(DroneCanChartGestures))
            .onScaleStart(
              ScaleStartDetails(localFocalPoint: const Offset(200, 150)),
            );
        final before = controller.viewport.end;
        tester.widgetList<ListTile>(find.byType(ListTile)).last.onTap!();
        await tester.pump();
        tester
            .widget<DroneCanChartGestures>(find.byType(DroneCanChartGestures))
            .onScaleUpdate(
              ScaleUpdateDetails(
                focalPointDelta: const Offset(40, 20),
                scale: 2,
              ),
            );
        expect(second.manualRange, same(range));
        expect(first.manualRange!.min, 0);
        expect(first.manualRange!.max, 5000);
        expect(controller.viewport.end.isBefore(before), isTrue);
        expect(controller.viewport.seconds, 15);
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final locale in ['en', 'sk']) {
    testWidgets('compact $locale supports large text and long cylinder names', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await mount(tester, locale: locale, scale: 1.4);
      final displayName = locale == 'sk' ? 'Stav motora' : 'Engine status';
      final label = '$displayName (1120) · Node 7 · ECU 0';
      await tester.tap(find.byType(DropdownButtonFormField<String>).first);
      await tester.pumpAndSettle();
      expect(find.text(label), findsWidgets);
      expect(find.text('Status (1120) · Node 7 · ECU 0'), findsNothing);
      await tester.tap(find.text(label).last);
      await tester.pumpAndSettle();
      final controller = container.read(droneCanGraphProvider.notifier);
      final frame = graphTestFrame();
      controller.add(frame, frame.values.last);
      await tester.pump();
      expect(find.text('$label · ${frame.values.last.label}'), findsOneWidget);
      expect(find.textContaining('$label\n'), findsOneWidget);
      await tester.drag(
        find.byType(SingleChildScrollView).first,
        const Offset(0, -600),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
  testWidgets(
    'reopening manual Y settings preserves GPS coordinate precision',
    (tester) async {
      final repo = FakeDroneCanGraphRepository();
      final container = ProviderContainer(
        overrides: [
          droneCanGraphRepositoryProvider.overrideWith((ref) => repo),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await repo.changes.close();
      });
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: const Scaffold(body: DroneCanGraphsPage()),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 250));
      final c = container.read(droneCanGraphProvider.notifier);
      final source = DroneCanGraphFrame(
        at: DateTime.now(),
        nodeId: 7,
        typeId: 1063,
        name: 'Fix2',
        values: const [DroneCanGraphValue('latitude', '°', 48.12345675)],
      );
      c.add(source, source.values.single);
      c.setRange(
        c.history.series.single,
        const DroneCanGraphRange(48.12345670, 48.12345680),
      );
      await tester.pump();
      final settings = find.byTooltip('Y axis range');
      await tester.ensureVisible(settings);
      await tester.tap(settings);
      await tester.pumpAndSettle();
      final texts = tester
          .widgetList<TextField>(find.byType(TextField))
          .map((w) => w.controller!.text)
          .toList();
      expect(double.parse(texts.first), 48.12345670);
      expect(double.parse(texts.last), 48.12345680);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.byType(BaseDetailsDialog), findsNothing);
      expect(c.history.series.single.manualRange!.min, 48.12345670);
      expect(c.history.series.single.manualRange!.max, 48.12345680);
    },
  );
}
