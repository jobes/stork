import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/services/cannelloni_service_io.dart';
import 'package:stork/core/native/dronecan/stork_engine_rpm.dart';
import 'package:stork/core/native/dronecan/ice_status.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_generator.dart';
import 'package:stork/features/dronecan_devices/presentation/components/dronecan_generator_scope.dart';
import 'package:stork/features/dronecan_devices/presentation/pages/dronecan_instruments_page.dart';
import 'package:stork/features/dronecan_devices/presentation/pages/dronecan_page.dart';
import 'package:stork/features/dronecan_devices/presentation/pages/dronecan_graphs_page.dart';
import 'package:stork/features/dronecan_devices/presentation/pages/dronecan_messages_page.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_generator_provider.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_nodes_provider.dart';
import 'package:stork/l10n/localizations.dart';

import '../../helpers/fake_dronecan_generator_repository.dart';

class _Connected extends CannelloniService {
  @override
  bool build() => true;
}

void main() {
  late FakeDroneCanGeneratorRepository repository;
  late ProviderContainer container;
  late GlobalKey<NavigatorState> navigator;
  final node = DroneCanNode(
    nodeId: 7,
    name: 'test.instrument',
    health: DroneCanNodeHealth.ok,
    mode: DroneCanNodeMode.operational,
    uptimeSec: 10,
    lastSeen: DateTime.now(),
  );

  Future<void> mount(
    WidgetTester tester, {
    String locale = 'en',
    Brightness brightness = Brightness.light,
    double scale = 1,
  }) async {
    navigator = GlobalKey<NavigatorState>();
    repository = FakeDroneCanGeneratorRepository();
    container = ProviderContainer(
      overrides: [
        droneCanGeneratorRepositoryProvider.overrideWith((ref) => repository),
        cannelloniServiceProvider.overrideWith(_Connected.new),
        droneCanNodesProvider.overrideWith((ref) => Stream.value([node])),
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
          navigatorKey: navigator,
          locale: Locale(locale),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(brightness: brightness),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: DroneCanGeneratorScope(onOpen: () {}, child: child!),
          ),
          home: const Scaffold(body: DroneCanInstrumentsContent()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    unawaited(
      navigator.currentState!.push<void>(
        MaterialPageRoute(
          builder: (_) =>
              const DroneCanPage(initialSection: DroneCanSection.generator),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  for (final locale in ['en', 'sk']) {
    testWidgets('generator formats render in $locale', (tester) async {
      await mount(tester, locale: locale);
      final name = locale == 'sk' ? 'Otáčky motora' : 'Engine RPM';
      final active = locale == 'sk'
          ? 'Testovacie správy aktívne'
          : 'Test messages active';
      expect(find.text('$name #1'), findsOneWidget);
      expect(
        find.text('stork.equipment.ice.EngineRPM · ID 20120'),
        findsOneWidget,
      );
      expect(find.widgetWithText(ChoiceChip, '500 ms'), findsOneWidget);
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.editInterval('500');
      controller.start();
      await tester.pump();
      expect(find.text('$name #1 · 500 ms'), findsOneWidget);
      expect(find.text('$active · $name #1 · 500 ms'), findsOneWidget);
      controller.addMessage();
      controller.start();
      await tester.pump();
      expect(find.text('$active: 2'), findsOneWidget);
      controller.stopAll();
    });
  }

  testWidgets(
    'workspace has Overview, Generator, Graphs and Messages without instruments',
    (tester) async {
      await mount(tester);
      expect(find.text('Overview'), findsOneWidget);
      expect(find.text('Generator'), findsOneWidget);
      expect(find.text('Instruments'), findsNothing);
      expect(find.byIcon(Icons.refresh), findsNothing);
      await tester.tap(find.text('Graphs'));
      await tester.pumpAndSettle();
      expect(find.byType(DroneCanGraphsPage), findsOneWidget);
      expect(find.byKey(const ValueKey('generator-type')), findsNothing);
      await tester.tap(find.text('Messages'));
      await tester.pumpAndSettle();
      expect(find.byType(DroneCanMessagesPage), findsOneWidget);
      expect(find.byType(DataTable), findsNothing);
    },
  );

  testWidgets(
    'repeated clicks send without snackbars and invalid values disable sending',
    (tester) async {
      await mount(tester);
      final once = find.widgetWithText(OutlinedButton, 'Send once');
      await tester.ensureVisible(once);
      await tester.tap(once);
      await tester.pump();
      expect(repository.messages.length, 1);
      for (var i = 0; i < 4; i++) {
        await tester.tap(once);
      }
      await tester.pump();
      expect(repository.messages.length, 5);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.text('Sent: 5'), findsWidgets);
      expect(tester.widget<OutlinedButton>(once).onPressed, isNotNull);
      final rpm = find.byKey(const ValueKey('engineRpm-engine_speed_rpm'));
      await tester.ensureVisible(rpm);
      await tester.enterText(rpm, '-1');
      await tester.pump();
      expect(tester.widget<OutlinedButton>(once).onPressed, isNull);
      expect(
        find.text('Enter a valid value within the stated range.'),
        findsOneWidget,
      );
    },
  );

  testWidgets('repeat survives tab change and Stop works above a node dialog', (
    tester,
  ) async {
    await mount(tester);
    final start = find.widgetWithText(FilledButton, 'Start repeating');
    await tester.ensureVisible(start);
    await tester.tap(start);
    await tester.pump();
    expect(repository.messages.length, 1);
    expect(container.read(droneCanGeneratorProvider).selected.running, true);

    await tester.tap(find.text('Graphs'));
    await tester.pumpAndSettle();
    expect(find.byType(DroneCanGraphsPage), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('test.instrument'));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    final banner = find.byKey(const ValueKey('dronecan-generator-banner'));
    expect(banner, findsOneWidget);
    await tester.tap(
      find.descendant(
        of: banner,
        matching: find.widgetWithText(FilledButton, 'Stop all'),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(container.read(droneCanGeneratorProvider).selected.running, false);
    expect(find.byType(Dialog), findsOneWidget);
    expect(find.text('test.instrument'), findsNWidgets(2));
    final count = repository.messages.length;
    await tester.pump(const Duration(seconds: 2));
    expect(repository.messages.length, count);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    unawaited(
      navigator.currentState!.push<void>(
        MaterialPageRoute(
          builder: (_) =>
              const DroneCanPage(initialSection: DroneCanSection.generator),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('2500'), findsOneWidget);
  });

  testWidgets('add, select, repeat and manually send independent messages', (
    tester,
  ) async {
    await mount(tester);
    final rpm = find.byKey(const ValueKey('engineRpm-engine_speed_rpm'));
    await tester.ensureVisible(rpm);
    await tester.enterText(rpm, '3000');
    final start = find.widgetWithText(FilledButton, 'Start repeating');
    await tester.ensureVisible(start);
    await tester.tap(start);
    await tester.pump();
    final add = find.byKey(const ValueKey('generator-add-message'));
    await tester.ensureVisible(add);
    await tester.pumpAndSettle();
    await tester.tap(add);
    await tester.pumpAndSettle();
    expect(container.read(droneCanGeneratorProvider).messages.length, 2);
    expect(container.read(droneCanGeneratorProvider).selected.running, false);
    expect(find.text('2500'), findsOneWidget);
    final once = find.widgetWithText(OutlinedButton, 'Send once');
    await tester.ensureVisible(once);
    await tester.tap(once);
    await tester.pump();
    expect(container.read(droneCanGeneratorProvider).selected.sentCount, 1);
    expect(
      StorkEngineRpm.fromPayload(repository.messages.last.payload)
          .engineSpeedRpm,
      2500,
    );
    expect(find.byType(SnackBar), findsNothing);
    await tester.ensureVisible(start);
    await tester.tap(start);
    await tester.pump();
    expect(container.read(droneCanGeneratorProvider).runningCount, 2);
    final first = find.byKey(const ValueKey('generator-message-1'));
    await tester.ensureVisible(first);
    await tester.pumpAndSettle();
    await tester.tap(first);
    await tester.pumpAndSettle();
    expect(find.text('3000'), findsOneWidget);
    expect(container.read(droneCanGeneratorProvider).selected.id, 1);
    final banner = find.byKey(const ValueKey('dronecan-generator-banner'));
    await tester.tap(
      find.descendant(
        of: banner,
        matching: find.widgetWithText(FilledButton, 'Stop all'),
      ),
    );
    await tester.pump();
    expect(container.read(droneCanGeneratorProvider).runningCount, 0);
  });

  testWidgets('interval edits keep focus and quick choices update the field', (
    tester,
  ) async {
    await mount(tester);
    final interval = find.byKey(const ValueKey('generator-interval'));
    await tester.ensureVisible(interval);
    await tester.tap(interval);
    await tester.enterText(interval, '1000');
    await tester.pump();
    expect(tester.widget<TextField>(interval).controller!.text, '1000');
    expect(container.read(droneCanGeneratorProvider).selected.interval, '1000');
    await tester.tap(find.widgetWithText(ChoiceChip, '500 ms'));
    await tester.pump();
    expect(tester.widget<TextField>(interval).controller!.text, '500');
  });

  testWidgets('message type is read-only and selected from the dropdown', (
    tester,
  ) async {
    await mount(tester);
    final selector = find.byKey(const ValueKey('generator-type'));
    final field = find.descendant(
      of: selector,
      matching: find.byType(TextField),
    );
    expect(tester.widget<TextField>(field).readOnly, true);
    await tester.ensureVisible(selector);
    await tester.pumpAndSettle();
    await tester.tap(field);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fuel tank status').last);
    await tester.pumpAndSettle();
    expect(
      container.read(droneCanGeneratorProvider).selected.template.name,
      'fuel',
    );
    expect(find.byKey(const ValueKey('fuel-fuel_temperature')), findsOneWidget);
  });

  testWidgets(
    '1120 uses separate cylinder blocks with all per-cylinder readings',
    (tester) async {
      await mount(tester);
      final type = find.byKey(const ValueKey('generator-type'));
      await tester.ensureVisible(type);
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(of: type, matching: find.byType(TextField)),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Engine status (1120)').last);
      await tester.pumpAndSettle();
      expect(find.text('Cylinder 1'), findsOneWidget);
      expect(find.text('Cylinder 2'), findsOneWidget);
      expect(find.byType(TabBar), findsOneWidget);
      expect(find.text('CHT (°C)'), findsNWidgets(2));
      expect(find.text('EGT (°C)'), findsNWidgets(2));
      final count = find.byKey(const ValueKey('engineStatus-cylinder_count'));
      await tester.ensureVisible(count);
      await tester.pumpAndSettle();
      await tester.tap(count);
      await tester.pumpAndSettle();
      await tester.tap(find.text('4').last);
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('generator-cylinder-4')),
        findsOneWidget,
      );
      final last = find.byKey(const ValueKey('engineStatus-cht_4'));
      await tester.ensureVisible(last);
      await tester.enterText(last, '180');
      final egt = find.byKey(const ValueKey('engineStatus-egt_4'));
      await tester.ensureVisible(egt);
      await tester.enterText(egt, '750');
      final ignition = find.byKey(
        const ValueKey('engineStatus-ignition_timing_deg_4'),
      );
      await tester.ensureVisible(ignition);
      await tester.enterText(ignition, '-12.5');
      final send = find.widgetWithText(OutlinedButton, 'Send once');
      await tester.ensureVisible(send);
      await tester.tap(send);
      await tester.pump();
      final status = IceStatus.fromPayload(repository.messages.last.payload);
      expect(status.cylinders.length, 4);
      expect(status.cylinderHeadTemperatures.last, closeTo(453.15, 0.13));
      expect(status.exhaustGasTemperatures.last, closeTo(1023.15, 0.26));
      expect(status.cylinders.last.ignitionTimingDeg, -12.5);
      expect(find.byType(SnackBar), findsNothing);
    },
  );

  for (final locale in ['en', 'sk']) {
    for (final brightness in Brightness.values) {
      testWidgets(
        'compact $locale $brightness handles larger text and active banner',
        (tester) async {
          tester.view.physicalSize = const Size(360, 800);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);
          await mount(
            tester,
            locale: locale,
            brightness: brightness,
            scale: 1.4,
          );
          container.read(droneCanGeneratorProvider.notifier).start();
          await tester.pump(const Duration(milliseconds: 50));
          expect(
            find.byKey(const ValueKey('dronecan-generator-banner')),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull);
          final generator = container.read(droneCanGeneratorProvider.notifier);
          generator.addMessage();
          generator.selectTemplate(DroneCanMessageTemplate.airspeed);
          generator.start();
          generator.addMessage();
          generator.selectTemplate(DroneCanMessageTemplate.fuel);
          generator.sendOnce();
          await tester.pump(const Duration(milliseconds: 300));
          expect(container.read(droneCanGeneratorProvider).runningCount, 2);
          expect(tester.takeException(), isNull);
          generator.selectTemplate(DroneCanMessageTemplate.engineStatus);
          generator.editValue('cylinder_count', '4');
          await tester.pump(const Duration(milliseconds: 100));
          expect(tester.takeException(), isNull);
          generator.stopAll();
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
  testWidgets(
    'reselecting the current message type preserves the displayed and sent draft',
    (tester) async {
      await mount(tester);
      final rpm = find.byKey(const ValueKey('engineRpm-engine_speed_rpm'));
      await tester.enterText(rpm, '3210');
      await tester.pumpAndSettle();
      final type = find.byKey(const ValueKey('generator-type'));
      await tester.ensureVisible(type);
      await tester.tap(type);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Engine RPM').last);
      await tester.pumpAndSettle();
      final editable = find.descendant(
        of: rpm,
        matching: find.byType(EditableText),
      );
      expect(tester.widget<EditableText>(editable).controller.text, '3210');
      final controller = container.read(droneCanGeneratorProvider.notifier);
      expect(controller.sendOnce(), isTrue);
      expect(
        StorkEngineRpm.fromPayload(repository.messages.last.payload)
            .engineSpeedRpm,
        3210,
      );
    },
  );
}
