import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_graph.dart';

import '../../helpers/fake_dronecan_graph_repository.dart';

void main() {
  test(
    'adding after removal reuses a free color and preserves remaining colors',
    () {
      final h = DroneCanGraphHistory();
      for (var node = 1; node <= 3; node++) {
        final frame = graphTestFrame(node: node);
        h.add(frame, frame.values.first);
      }
      final removed = h.series.removeAt(0);
      final remainingColors = h.series.map((line) => line.color).toList();
      final next = graphTestFrame(node: 4);
      expect(h.add(next, next.values.first), isTrue);
      expect(h.series.last.color, removed.color);
      expect(h.series.take(2).map((line) => line.color), remainingColors);
      expect(h.series.map((line) => line.color).toSet(), hasLength(3));
    },
  );

  test('color selection accounts for user-customized colors', () {
    final h = DroneCanGraphHistory();
    final first = graphTestFrame();
    h.add(first, first.values.first);
    h.series.single.color = DroneCanGraphHistory.colors[1];
    final next = graphTestFrame(node: 8);
    h.add(next, next.values.first);
    expect(h.series.last.color, DroneCanGraphHistory.colors.first);
    expect(h.series.first.color, DroneCanGraphHistory.colors[1]);
  });

  test(
    'colors repeat only when the palette is full and freed colors are reused',
    () {
      final h = DroneCanGraphHistory();
      final palette = DroneCanGraphHistory.colors;
      for (var node = 1; node <= palette.length; node++) {
        final frame = graphTestFrame(node: node);
        h.add(frame, frame.values.first);
      }
      expect(h.series.map((line) => line.color).toSet(), palette.toSet());
      final extra = graphTestFrame(node: 20);
      expect(h.add(extra, extra.values.first), isTrue);
      expect(palette, contains(h.series.last.color));
      expect(
        h.series.map((line) => line.color).toSet(),
        hasLength(palette.length),
      );
      final removed = h.series.removeAt(3);
      final next = graphTestFrame(node: 21);
      expect(h.add(next, next.values.first), isTrue);
      expect(h.series.last.color, removed.color);
      expect(h.series.map((line) => line.color).toSet(), palette.toSet());
    },
  );

  test(
    'sources and ECU instances stay separate; duplicate series are rejected',
    () {
      final h = DroneCanGraphHistory();
      final a = graphTestFrame(),
          b = graphTestFrame(node: 8),
          c = graphTestFrame(ecu: 1);
      for (final f in [a, b, c]) {
        h.receive(f, graphTestTime);
      }
      expect(h.sources.length, 3);
      expect(h.add(a, a.values.first), isTrue);
      expect(h.add(a, a.values.first), isFalse);
      h.receive(b, graphTestTime);
      h.receive(c, graphTestTime);
      expect(h.series.single.points, isEmpty);
      h.receive(a, graphTestTime);
      expect(h.series.single.points.single.value, 2500);
    },
  );

  test(
    'unknown readings and reconnects are gaps; manual ranges override auto',
    () {
      final h = DroneCanGraphHistory(), a = graphTestFrame();
      h.add(a, a.values.first);
      h.receive(a, graphTestTime);
      h.receive(graphTestFrame(rpm: double.nan), graphTestTime);
      h.receive(null, graphTestTime);
      h.receive(graphTestFrame(rpm: 3000), graphTestTime);
      expect(h.series.single.points.map((p) => p.value), [
        2500,
        null,
        null,
        3000,
      ]);
      expect(h.sources.length, 1);
      final line = h.series.single;
      final auto = line.range(graphTestTime, graphTestTime);
      expect(auto.min, lessThan(2500));
      expect(auto.max, greaterThan(3000));
      line.manualRange = const DroneCanGraphRange(0, 10000);
      expect(line.range(graphTestTime, graphTestTime).max, 10000);
    },
  );

  test('capture bounds point count and age even while viewport is paused', () {
    final h = DroneCanGraphHistory(), a = graphTestFrame();
    h.add(a, a.values.first);
    for (var i = 0; i < 6100; i++) {
      h.receive(a, graphTestTime);
    }
    expect(h.series.single.points.length, 6000);
    h.prune(graphTestTime.add(const Duration(minutes: 11)));
    expect(h.series.single.points, isEmpty);
  });

  test(
    'zoom keeps time under focal point stable and pan uses gesture anchor',
    () {
      final v = DroneCanGraphViewport(end: graphTestTime, seconds: 60);
      v.navigate(
        anchorEnd: graphTestTime,
        anchorSeconds: 60,
        scale: 2,
        panFraction: 0,
        focalFraction: .25,
      );
      expect(v.seconds, 30);
      expect(
        v.end,
        graphTestTime.subtract(const Duration(milliseconds: 22500)),
      );
      expect(v.live, isFalse);
      v.navigate(
        anchorEnd: graphTestTime,
        anchorSeconds: 60,
        scale: 1,
        panFraction: .5,
      );
      expect(v.end, graphTestTime.subtract(const Duration(seconds: 30)));
      v.navigate(
        anchorEnd: graphTestTime,
        anchorSeconds: 60,
        scale: 1000,
        panFraction: 0,
      );
      expect(v.seconds, 1);
      v.follow(graphTestTime);
      expect(v.live, isTrue);
      expect(v.seconds, 30);
    },
  );
  test('auto Y includes a line segment crossing a zoomed window', () {
    final at = DateTime(2026);
    final source = DroneCanGraphFrame(
      at: at,
      nodeId: 7,
      typeId: 1120,
      name: 'Engine',
      values: const [],
    );
    final line = DroneCanGraphSeries(
      source: source,
      parameter: const DroneCanGraphValue('CHT', '°C', 150),
      color: 0xff0000ff,
    );
    line.points.add(DroneCanGraphPoint(at, 150));
    line.points.add(
      DroneCanGraphPoint(at.add(const Duration(seconds: 10)), 160),
    );
    final range = line.range(
      at.add(const Duration(seconds: 4)),
      at.add(const Duration(seconds: 5)),
    );
    expect(
      range.max,
      greaterThan(150),
      reason: 'The visible segment is 154–155 °C, not 0–1',
    );
  });

  test('auto Y uses clipped segments without offscreen extremes or gap interpolation', () {
    final source = graphTestFrame();
    final line = DroneCanGraphSeries(
      source: source,
      parameter: source.values.first,
      color: 0,
    );
    DateTime at(int seconds) => graphTestTime.add(Duration(seconds: seconds));
    line.points.addAll([
      DroneCanGraphPoint(at(0), 0),
      DroneCanGraphPoint(at(100), 1000),
    ]);
    final range = line.range(at(40), at(50));
    expect(range.min, closeTo(392, .0001));
    expect(range.max, closeTo(508, .0001));
    line.points.clear();
    line.points.addAll([
      DroneCanGraphPoint(at(0), 0),
      DroneCanGraphPoint(at(30), null),
      DroneCanGraphPoint(at(100), 1000),
    ]);
    final gap = line.range(at(40), at(50));
    expect(gap.min, 0);
    expect(gap.max, 1);
    line.points.clear();
    line.points.add(DroneCanGraphPoint(at(45), 150));
    final flat = line.range(at(40), at(50));
    expect(flat.min, lessThan(150));
    expect(flat.max, greaterThan(150));
  });
  test(
    'auto Y fits small nonconstant changes regardless of their offset or sign',
    () {
      final source = graphTestFrame();
      for (final offset in [48.1, -48.1, 0.0, 101325.0]) {
        final line = DroneCanGraphSeries(
          source: source,
          parameter: source.values.first,
          color: 0,
        );
        final end = graphTestTime.add(const Duration(seconds: 1));
        line.points.addAll([
          DroneCanGraphPoint(graphTestTime, offset),
          DroneCanGraphPoint(end, offset + .0001),
        ]);
        final range = line.range(graphTestTime, end);
        expect(range.min, lessThan(offset));
        expect(range.max, greaterThan(offset + .0001));
        expect(range.max - range.min, closeTo(.000116, 1e-9));
      }
    },
  );
  test('constant and empty auto Y ranges remain finite and nonzero', () {
    final source = graphTestFrame();
    for (final value in [0.0, 48.1, -48.1]) {
      final line = DroneCanGraphSeries(
        source: source,
        parameter: source.values.first,
        color: 0,
      );
      final empty = line.range(graphTestTime, graphTestTime);
      expect(empty.min, 0);
      expect(empty.max, 1);
      line.points.add(DroneCanGraphPoint(graphTestTime, value));
      final flat = line.range(graphTestTime, graphTestTime);
      expect(flat.min.isFinite && flat.max.isFinite, isTrue);
      expect(flat.min, lessThan(value));
      expect(flat.max, greaterThan(value));
    }
  });
}
