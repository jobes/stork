import 'package:stork/features/dronecan_devices/domain/models/dronecan_graph.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_graph_provider.dart';

import '../../helpers/fake_dronecan_graph_repository.dart';

void main() {
  test('capture survives leaving the tab, throttles updates and releases resources', () {
    FakeAsync(initialTime: graphTestTime).run((async) {
      final repository = FakeDroneCanGraphRepository();
      final container = ProviderContainer(
        overrides: [
          droneCanGraphRepositoryProvider.overrideWith((ref) => repository),
        ],
      );
      var paints = 0;
      final listener = container.listen(
        droneCanGraphProvider,
        (_, _) => paints++,
      );
      async.flushMicrotasks();
      final controller = container.read(droneCanGraphProvider.notifier);
      final frame = graphTestFrame();
      controller.add(frame, frame.values.first);
      final before = paints;
      for (var i = 0; i < 100; i++) {
        repository.changes.add(graphTestFrame(rpm: i.toDouble()));
      }
      async.flushMicrotasks();
      expect(controller.history.series.single.points.length, 100);
      expect(paints, before);
      async.elapse(const Duration(milliseconds: 200));
      expect(paints, before + 1);
      controller.pause();
      final end = controller.viewport.end;
      listener.close();
      async.elapse(const Duration(seconds: 1));
      repository.changes.add(graphTestFrame(rpm: 4000));
      async.flushMicrotasks();
      async.elapse(const Duration(milliseconds: 200));
      expect(container.read(droneCanGraphProvider.notifier), same(controller));
      expect(controller.history.series.single.points.last.value, 4000);
      expect(controller.viewport.end, end);
      repository.changes.add(null);
      async.flushMicrotasks();
      expect(controller.history.sources, isEmpty);
      expect(controller.history.series.single.points.last.value, isNull);
      container.dispose();
      repository.changes.close();
      async.flushMicrotasks();
      expect(repository.changes.hasListener, isFalse);
      expect(async.periodicTimerCount, 0);
    });
  });
  test('graph commands validate changes and notify once per operation', () {
    FakeAsync(initialTime: graphTestTime).run((async) {
      final repository = FakeDroneCanGraphRepository();
      final container = ProviderContainer(
        overrides: [
          droneCanGraphRepositoryProvider.overrideWith((ref) => repository),
        ],
      );
      var updates = 0;
      container.listen(droneCanGraphProvider, (_, _) => updates++);
      async.flushMicrotasks();
      final controller = container.read(droneCanGraphProvider.notifier);
      final frame = graphTestFrame();
      controller.add(frame, frame.values.first);
      controller.pause();
      final line = controller.history.series.single;
      var before = updates;
      controller.setColor(line, 0xff00ff00);
      expect(updates, before + 1);
      expect(line.color, 0xff00ff00);
      controller.setRange(line, const DroneCanGraphRange(10, 20));
      expect(line.manualRange!.min, 10);
      before = updates;
      controller.setRange(line, const DroneCanGraphRange(20, 10));
      expect(updates, before);
      expect(line.manualRange!.min, 10);
      controller.navigate(
        anchorEnd: graphTestTime,
        anchorSeconds: 30,
        scale: 2,
        panFraction: 0,
        axis: line,
        range: const DroneCanGraphRange(12, 18),
      );
      expect(updates, before + 1);
      expect(controller.viewport.seconds, 15);
      expect(line.manualRange!.max, 18);
      controller.setRange(line, null);
      expect(line.manualRange, isNull);
      controller.remove(line);
      before = updates;
      controller.setRange(line, const DroneCanGraphRange(1, 2));
      controller.setColor(line, 0xffff0000);
      expect(updates, before);
      container.dispose();
      repository.changes.close();
      async.flushMicrotasks();
      expect(async.periodicTimerCount, 0);
    });
  });
}
