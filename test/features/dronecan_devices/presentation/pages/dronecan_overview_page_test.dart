import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/models/cannelloni_traffic_statistics.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_overview.dart';
import 'package:stork/features/dronecan_devices/presentation/pages/dronecan_page.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_generator_provider.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_overview_provider.dart';
import 'package:stork/l10n/localizations.dart';

import '../../helpers/fake_dronecan_generator_repository.dart';
import '../../helpers/fake_dronecan_overview_repository.dart';

import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_graph_provider.dart';

import '../../helpers/fake_dronecan_graph_repository.dart';

import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_messages_provider.dart';

import '../../helpers/fake_dronecan_messages_repository.dart';

void main() {
  late FakeDroneCanOverviewRepository overview;

  Future<void> mount(
    WidgetTester tester, {
    String locale = 'en',
    double scale = 1,
  }) async {
    overview = FakeDroneCanOverviewRepository();
    final generator = FakeDroneCanGeneratorRepository();
    final graph = FakeDroneCanGraphRepository();
    final messages = FakeDroneCanMessagesRepository();
    addTearDown(messages.changes.close);
    addTearDown(graph.changes.close);
    addTearDown(generator.changes.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          droneCanMessagesRepositoryProvider.overrideWith((ref) => messages),
          droneCanGraphRepositoryProvider.overrideWith((ref) => graph),
          droneCanOverviewRepositoryProvider.overrideWith((ref) => overview),
          droneCanGeneratorRepositoryProvider.overrideWith((ref) => generator),
        ],
        child: MaterialApp(
          locale: Locale(locale),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: const DroneCanPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Overview is the default and contains real connection counters', (
    tester,
  ) async {
    await mount(tester);
    expect(find.text('Gateway connected'), findsOneWidget);
    expect(find.text('192.0.2.1'), findsOneWidget);
    expect(find.text('42'), findsOneWidget);
    expect(find.text('17'), findsOneWidget);
    expect(find.text('29'), findsOneWidget);
    expect(find.text('Packets sent'), findsOneWidget);
    expect(find.text('Invalid received packets'), findsOneWidget);
    expect(find.text('Send errors'), findsOneWidget);
    expect(find.text('2.0 kB · 1.5 KB/s'), findsOneWidget);
    expect(find.text('8.0 kB · 8.0 KB/s'), findsOneWidget);
    expect(find.byKey(const ValueKey('generator-type')), findsNothing);

    overview.current = const DroneCanOverview(
      connected: false,
      gatewayIp: '192.0.2.1',
      traffic: CannelloniTrafficStatistics(sentPackets: 18),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.text('Gateway disconnected'), findsOneWidget);
    expect(find.text('18'), findsOneWidget);
    expect(find.text('192.0.2.1'), findsOneWidget);
    expect(overview.reads, greaterThan(1));
  });

  testWidgets('other tabs contain no repeated connection header', (
    tester,
  ) async {
    await mount(tester);
    for (final tab in ['Generator', 'Graphs', 'Messages']) {
      await tester.tap(find.text(tab));
      await tester.pumpAndSettle();
      expect(find.text('Gateway connected'), findsNothing);
      expect(find.text('192.0.2.1'), findsNothing);
      expect(find.text('This device node ID'), findsNothing);
      expect(find.text('Packets sent'), findsNothing);
    }
  });

  for (final locale in ['en', 'sk']) {
    testWidgets('compact $locale overview supports large text', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await mount(tester, locale: locale, scale: 1.4);
      expect(tester.takeException(), isNull);
      await tester.drag(
        find.byType(SingleChildScrollView).first,
        const Offset(0, -900),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
