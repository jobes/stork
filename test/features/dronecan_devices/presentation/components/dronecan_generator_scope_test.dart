import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stork/features/dronecan_devices/presentation/components/dronecan_generator_scope.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_generator_provider.dart';
import 'package:stork/l10n/localizations.dart';

import '../../helpers/fake_dronecan_generator_repository.dart';

class _CountingScope extends DroneCanGeneratorScope {
  const _CountingScope({required this.onBuild})
    : super(
        onOpen: _open,
        child: const Scaffold(body: Text('Map')),
      );
  static void _open() {}
  final VoidCallback onBuild;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    onBuild();
    return super.build(context, ref);
  }
}

void main() {
  testWidgets(
    'banner rebuilds for activity and notices, not send counters or drafts',
    (tester) async {
      final repository = FakeDroneCanGeneratorRepository();
      final container = ProviderContainer(
        overrides: [
          droneCanGeneratorRepositoryProvider.overrideWith((ref) => repository),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await repository.changes.close();
      });
      var builds = 0;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: appLocalizationsDelegates,
            home: _CountingScope(onBuild: () => builds++),
          ),
        ),
      );
      await tester.pump();
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.start();
      await tester.pump();
      final afterStart = builds;
      expect(
        find.byKey(const ValueKey('dronecan-generator-banner')),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 2));
      expect(repository.messages.length, greaterThan(1));
      expect(builds, afterStart);
      controller.editValue('engine_speed_rpm', '3000');
      await tester.pump();
      expect(builds, afterStart);
      controller.stopAll();
      await tester.pump();
      expect(builds, greaterThan(afterStart));
      expect(
        find.byKey(const ValueKey('dronecan-generator-banner')),
        findsNothing,
      );
    },
  );
}
