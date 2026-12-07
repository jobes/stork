import 'dart:async';

import 'package:clock/clock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/services/cannelloni_service_io.dart';
import '../../data/repositories/dronecan_graph_repository_impl.dart';
import '../../domain/models/dronecan_graph.dart';
import '../../domain/repositories/dronecan_graph_repository.dart';

part 'dronecan_graph_provider.g.dart';

@Riverpod(keepAlive: true)
DroneCanGraphRepository droneCanGraphRepository(Ref ref) =>
    DroneCanGraphRepositoryImpl(ref.watch(cannelloniServiceProvider.notifier));

/// Capture survives tab/route changes. Packet rate never dictates paint rate.
@Riverpod(keepAlive: true)
class DroneCanGraph extends _$DroneCanGraph {
  late DroneCanGraphHistory history;
  late DroneCanGraphViewport viewport;
  bool failed = false;

  @override
  int build() {
    history = DroneCanGraphHistory();
    viewport = DroneCanGraphViewport(end: clock.now());
    failed = false;
    var dirty = false;
    final subscription = ref
        .watch(droneCanGraphRepositoryProvider)
        .watch()
        .listen(
          (event) {
            failed = false;
            history.receive(event, clock.now());
            dirty = true;
          },
          onError: (Object error, StackTrace stack) {
            failed = true;
            history.receive(null, clock.now());
            dirty = true;
          },
        );
    final timer = Timer.periodic(const Duration(milliseconds: 200), (_) {
      history.prune(clock.now());
      if (viewport.live) viewport.end = clock.now();
      if (dirty || (viewport.live && history.series.isNotEmpty)) {
        dirty = false;
        state++;
      }
    });
    ref.onDispose(() {
      timer.cancel();
      subscription.cancel();
    });
    return 0;
  }

  void setColor(DroneCanGraphSeries line, int color) {
    if (!history.series.contains(line)) return;
    line.color = color;
    state++;
  }

  void setRange(DroneCanGraphSeries line, DroneCanGraphRange? range) {
    if (!history.series.contains(line)) return;
    if (range != null &&
        (!range.min.isFinite ||
            !range.max.isFinite ||
            range.min >= range.max ||
            !(range.max - range.min).isFinite)) {
      return;
    }
    line.manualRange = range;
    state++;
  }

  void navigate({
    required DateTime anchorEnd,
    required double anchorSeconds,
    required double scale,
    required double panFraction,
    double focalFraction = .5,
    DroneCanGraphSeries? axis,
    DroneCanGraphRange? range,
  }) {
    if (!scale.isFinite ||
        scale <= 0 ||
        !panFraction.isFinite ||
        !focalFraction.isFinite) {
      return;
    }
    viewport.navigate(
      anchorEnd: anchorEnd,
      anchorSeconds: anchorSeconds,
      scale: scale,
      panFraction: panFraction,
      focalFraction: focalFraction,
    );
    if (axis != null &&
        history.series.contains(axis) &&
        range != null &&
        range.min.isFinite &&
        range.max.isFinite &&
        range.min < range.max &&
        (range.max - range.min).isFinite) {
      axis.manualRange = range;
    }
    state++;
  }

  void add(DroneCanGraphFrame source, DroneCanGraphValue parameter) {
    if (history.add(source, parameter)) state++;
  }

  void remove(DroneCanGraphSeries line) {
    history.series.remove(line);
    state++;
  }

  void live() {
    viewport.follow(clock.now());
    state++;
  }

  void pause() {
    viewport.live = false;
    state++;
  }
}
