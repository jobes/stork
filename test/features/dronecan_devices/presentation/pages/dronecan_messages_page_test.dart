import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stork/core/models/dronecan_transfer.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_message_log.dart';
import 'package:stork/features/dronecan_devices/presentation/components/dronecan_message_details.dart';
import 'package:stork/features/map/presentation/components/dialogs/base_details_dialog.dart';
import 'package:stork/features/dronecan_devices/presentation/pages/dronecan_messages_page.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_messages_provider.dart';
import 'package:stork/l10n/localizations.dart';

import '../../helpers/fake_dronecan_messages_repository.dart';

void main() {
  testWidgets(
    'standalone details move and retain scrollable selectable payload',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 700);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final payload = Uint8List.fromList(List.generate(512, (i) => i % 256));
      final entry = DroneCanLogEntry(
        0,
        messageTestTransfer(id: 60000, payload: payload),
        null,
      );
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showDroneCanMessageDetailsDialog(
                  context,
                  entry: entry,
                  details: const DroneCanMessageDetails(
                    DroneCanDecodeStatus.unknown,
                  ),
                ),
                child: const Text('Open details'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open details'));
      await tester.pumpAndSettle();
      expect(find.byType(BaseDetailsDialog), findsOneWidget);
      final title = find.text('Message details');
      final before = tester.getTopLeft(title);
      await tester.drag(title, const Offset(60, 0));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(title).dx, greaterThan(before.dx));
      final scroll = find.ancestor(
        of: find.byKey(const ValueKey('message-details-scroll')),
        matching: find.byType(SingleChildScrollView),
      );
      await tester.drag(scroll, const Offset(0, -400));
      await tester.pumpAndSettle();
      final position = tester
          .state<ScrollableState>(
            find
                .descendant(of: scroll, matching: find.byType(Scrollable))
                .first,
          )
          .position;
      expect(position.pixels, greaterThan(0));
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is SelectableText &&
              widget.data!.startsWith('0000  00 01') &&
              widget.data!.contains('01f0  f0 f1'),
        ),
        findsOneWidget,
      );
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.byType(BaseDetailsDialog), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  late FakeDroneCanMessagesRepository repo;
  late ProviderContainer container;
  Future<void> mount(
    WidgetTester tester, {
    String locale = 'en',
    double scale = 1,
  }) async {
    repo = FakeDroneCanMessagesRepository([
      messageTestTransfer(),
      messageTestTransfer(
        id: 60000,
        source: 8,
        at: messageTestTime.add(const Duration(milliseconds: 1)),
      ),
      messageTestTransfer(
        id: 1,
        destination: 42,
        kind: DroneCanTransferKind.request,
        payload: Uint8List(0),
        at: messageTestTime.add(const Duration(milliseconds: 2)),
      ),
    ]);
    container = ProviderContainer(
      overrides: [
        droneCanMessagesRepositoryProvider.overrideWith((ref) => repo),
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
          locale: Locale(locale),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: appLocalizationsDelegates,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: const Scaffold(body: DroneCanMessagesPage()),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
  }

  Future<void> filter(WidgetTester tester, String key, String text) async {
    await tester.enterText(find.byKey(ValueKey('messages-filter-$key')), text);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'chronological rows, milliseconds, partial name and source/destination filters',
    (tester) async {
      await mount(tester);
      expect(find.text('14:30:12.123'), findsOneWidget);
      expect(find.text('14:30:12.124'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('14:30:12.123')).dy,
        lessThan(tester.getTopLeft(find.text('14:30:12.124')).dy),
      );
      await filter(tester, 'message', 'NODEsta');
      expect(find.text('14:30:12.123'), findsOneWidget);
      expect(find.text('14:30:12.124'), findsNothing);
      await filter(tester, 'source', '8');
      expect(find.text('No messages match these filters.'), findsOneWidget);
      await filter(tester, 'message', '60000');
      expect(find.text('14:30:12.124'), findsOneWidget);
      await filter(tester, 'destination', 'All');
      expect(find.text('14:30:12.124'), findsOneWidget);
      await filter(tester, 'source', '');
      await filter(tester, 'message', '');
      await filter(tester, 'destination', '42');
      expect(find.text('14:30:12.125'), findsOneWidget);
      expect(find.text('14:30:12.123'), findsNothing);
      await filter(tester, 'destination', '999');
      expect(find.text('Enter 0–127 or All'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets(
    'stop preserves rows, start clears them and captures new message details',
    (tester) async {
      await mount(tester);
      await tester.tap(find.text('Stop'));
      await tester.pump();
      repo.changes.add(messageTestTransfer());
      await tester.pump(const Duration(milliseconds: 250));
      expect(
        container.read(droneCanMessagesProvider.notifier).log.entries.length,
        3,
      );
      await tester.tap(find.text('Start'));
      await tester.pump();
      expect(
        container.read(droneCanMessagesProvider.notifier).log.entries,
        isEmpty,
      );
      expect(find.text('14:30:12.123'), findsNothing);
      expect(find.text('14:30:12.124'), findsNothing);
      repo.changes.add(messageTestTransfer());
      repo.changes.add(
        messageTestTransfer(
          id: 60000,
          at: messageTestTime.add(const Duration(milliseconds: 1)),
        ),
      );
      await tester.pump(const Duration(milliseconds: 250));
      expect(
        container.read(droneCanMessagesProvider.notifier).log.entries.length,
        2,
      );
      await tester.tap(find.text('14:30:12.123'));
      await tester.pumpAndSettle();
      expect(find.text('Message details'), findsOneWidget);
      expect(find.text('uptime_sec'), findsOneWidget);
      expect(find.text('0 (ok)'), findsOneWidget);
      expect(find.text('2026-12-06 14:30:12.123'), findsOneWidget);
      repo.changes.add(messageTestTransfer());
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.text('2026-12-06 14:30:12.123'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('14:30:12.124'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'No decoder is available for this type. The original payload is shown below.',
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );
  testWidgets('follows new rows until the reader scrolls into history', (
    tester,
  ) async {
    await mount(tester);
    for (var i = 0; i < 80; i++) {
      repo.changes.add(
        messageTestTransfer(at: messageTestTime.add(Duration(seconds: i + 1))),
      );
    }
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    final scroll = tester.widget<ListView>(find.byType(ListView)).controller!;
    expect(scroll.position.extentAfter, lessThan(1));
    await tester.drag(find.byType(ListView), const Offset(0, 200));
    await tester.pumpAndSettle();
    expect(scroll.position.extentAfter, greaterThan(100));
    final offset = scroll.offset;
    repo.changes.add(
      messageTestTransfer(
        at: messageTestTime.add(const Duration(seconds: 100)),
      ),
    );
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(scroll.offset, closeTo(offset, 1));
    await tester.tap(find.text('Latest messages'));
    await tester.pumpAndSettle();
    expect(scroll.position.extentAfter, lessThan(1));
  });

  for (final count in [80, DroneCanMessageLog.maxEntries]) {
    testWidgets(
      'anchors the visible row across late insertion with $count rows',
      (tester) async {
        await mount(tester);
        for (var i = 0; i < count - 3; i++) {
          repo.changes.add(
            messageTestTransfer(
              at: messageTestTime.add(Duration(seconds: i + 1)),
            ),
          );
        }
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pumpAndSettle();
        final list = tester.widget<ListView>(find.byType(ListView));
        final scroll = list.controller!;
        final height = list.itemExtent!;
        scroll.jumpTo(20 * height + 13);
        await tester.pumpAndSettle();
        final log = container.read(droneCanMessagesProvider.notifier).log;
        final anchor = find.byKey(
          ValueKey('message-${log.visible[20].sequence}'),
        );
        double anchorTop() =>
            tester.getTopLeft(anchor).dy -
            tester.getTopLeft(find.byType(ListView)).dy;
        final top = anchorTop();
        repo.changes.add(
          messageTestTransfer(
            at: messageTestTime.add(const Duration(milliseconds: 10500)),
          ),
        );
        await tester.pump(const Duration(milliseconds: 250));
        await tester.pumpAndSettle();
        expect(anchorTop(), closeTo(top, .01));
        expect(scroll.offset % height, closeTo(13, .01));
        if (count == DroneCanMessageLog.maxEntries) {
          repo.changes.add(
            messageTestTransfer(
              at: messageTestTime.add(const Duration(seconds: 3000)),
            ),
          );
          await tester.pump(const Duration(milliseconds: 250));
          await tester.pumpAndSettle();
          expect(anchorTop(), closeTo(top, .01));
        } else {
          final offset = scroll.offset;
          repo.changes.add(
            messageTestTransfer(
              at: messageTestTime.add(const Duration(seconds: 3000)),
            ),
          );
          await tester.pump(const Duration(milliseconds: 250));
          await tester.pumpAndSettle();
          expect(scroll.offset, offset);
        }
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final size in [const Size(360, 800), const Size(800, 360)]) {
    for (final locale in ['en', 'sk']) {
      testWidgets(
        'compact $size $locale with large text has usable controls and details',
        (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);
          await mount(tester, locale: locale, scale: 1.4);
          tester.widget<ListView>(find.byType(ListView)).controller!.jumpTo(0);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          await tester.tap(find.text('14:30:12.123'));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          await tester.drag(
            find.ancestor(
              of: find.byKey(const ValueKey('message-details-scroll')),
              matching: find.byType(SingleChildScrollView),
            ),
            const Offset(0, -500),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
  testWidgets('landscape message filters fit while keyboard is open', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(892, 412);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);
    final repo = FakeDroneCanMessagesRepository([messageTestTransfer()]);
    final container = ProviderContainer(
      overrides: [
        droneCanMessagesRepositoryProvider.overrideWith((ref) => repo),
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
          home: Scaffold(
            appBar: AppBar(
              title: const Text('DroneCAN'),
              bottom: const PreferredSize(
                preferredSize: Size.fromHeight(48),
                child: SizedBox(height: 48),
              ),
            ),
            body: const DroneCanMessagesPage(),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Filters'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey('messages-filter-message')));
    tester.view.viewInsets = const FakeViewPadding(bottom: 200);
    await tester.pumpAndSettle();
    expect(
      tester.takeException(),
      isNull,
      reason:
          'The filter controls must remain usable with the software keyboard',
    );
    final destination = find.byKey(
      const ValueKey('messages-filter-destination'),
    );
    await tester.ensureVisible(destination);
    await tester.enterText(destination, 'All');
    await tester.pumpAndSettle();
    expect(
      container.read(droneCanMessagesProvider.notifier).log.filter.destination,
      'All',
    );
    expect(tester.takeException(), isNull);
  });
}
