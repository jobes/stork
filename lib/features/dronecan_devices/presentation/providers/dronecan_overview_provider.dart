import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/services/cannelloni_service_io.dart';
import '../../../settings/presentation/providers/settings_provider.dart';
import '../../data/repositories/dronecan_overview_repository_impl.dart';
import '../../domain/models/dronecan_overview.dart';
import '../../domain/repositories/dronecan_overview_repository.dart';

part 'dronecan_overview_provider.g.dart';

@riverpod
DroneCanOverviewRepository droneCanOverviewRepository(Ref ref) =>
    DroneCanOverviewRepositoryImpl(
      ref.watch(cannelloniServiceProvider.notifier),
      ref.watch(appSettingsProvider).value?.selectedDevice,
    );

/// Samples local counters while Overview is visible; no CAN requests are sent.
@riverpod
Stream<DroneCanOverview> droneCanOverview(Ref ref) async* {
  final repository = ref.watch(droneCanOverviewRepositoryProvider);
  var previous = repository.read();
  var previousAt = Duration.zero;
  final stopwatch = Stopwatch()..start();
  ref.onDispose(stopwatch.stop);
  yield previous;
  yield* Stream.periodic(const Duration(seconds: 1), (_) {
    final current = repository.read();
    final now = stopwatch.elapsed;
    final measured = current.measuredSince(previous, now - previousAt);
    previous = current;
    previousAt = now;
    return measured;
  });
}
