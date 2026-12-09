import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_graph.dart';
import 'package:stork/features/dronecan_devices/presentation/components/dronecan_time_chart.dart';

void main() {
  for (final range in [
    const DroneCanGraphRange(0, 1e308),
    const DroneCanGraphRange(140, 160),
  ]) {
    testWidgets('Y-axis ticks render for range ${range.min} to ${range.max}', (
      tester,
    ) async {
      final at = DateTime(2026);
      final axis = DroneCanGraphSeries(
        source: DroneCanGraphFrame(
          at: at,
          nodeId: 7,
          typeId: 1120,
          name: 'Engine',
          values: const [],
        ),
        parameter: const DroneCanGraphValue('CHT', '°C', 150),
        color: 0xffff0000,
      )..manualRange = range;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 500,
              height: 300,
              child: DroneCanTimeChart(
                series: const [],
                axis: axis,
                viewport: DroneCanGraphViewport(end: at, seconds: 10),
                timeLabel: 'Time',
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  }

  test('small GPS changes produce distinct Y-axis tick labels', () {
    const min = 48.123456789;
    const span = 0.0000000116;
    final labels = [
      for (var i = 0; i <= 4; i++)
        formatGraphNumber(min + span * i / 4, span: span),
    ];
    expect(labels.toSet(), hasLength(5));
    expect(labels.first, '48.123456789');
    expect(labels.last, '48.123456801');
  });

  test('scientific precision handles extreme value and step operands', () {
    expect(formatGraphNumber(1e-300, span: 1e300), '1.00e-300');
    expect(formatGraphNumber(-1e-300, span: -1e300), '-1.00e-300');
    expect(formatGraphNumber(1e300, span: 1e-300), '1.00000000e+300');
    expect(formatGraphNumber(1e6, span: 40), '1.00000e+6');
  });

  test('scientific precision defaults when the step is missing or zero', () {
    expect(formatGraphNumber(1e6), '1.00e+6');
    expect(formatGraphNumber(1e6, span: 0), '1.00e+6');
    expect(formatGraphNumber(1e6, span: double.minPositive), '1.00e+6');
  });

  testWidgets('a valid isolated reading remains visible before a gap', (
    tester,
  ) async {
    final at = DateTime(2026),
        source = DroneCanGraphFrame(
          at: DateTime(2026),
          nodeId: 7,
          typeId: 1120,
          name: 'Engine',
          values: const [],
        );
    final line = DroneCanGraphSeries(
      source: source,
      parameter: const DroneCanGraphValue('CHT', '°C', 150),
      color: 0xffff0000,
    );
    line.points.add(DroneCanGraphPoint(at, 150));
    final key = GlobalKey();
    Future<int> redPixels() async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: RepaintBoundary(
                key: key,
                child: SizedBox(
                  width: 500,
                  height: 300,
                  child: DroneCanTimeChart(
                    series: [line],
                    axis: null,
                    viewport: DroneCanGraphViewport(
                      end: at.add(const Duration(seconds: 1)),
                      seconds: 10,
                    ),
                    timeLabel: 'Time',
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final data = (await tester.runAsync(() async {
        final picture = await boundary.toImage();
        final bytes = await picture.toByteData(
          format: ui.ImageByteFormat.rawRgba,
        );
        picture.dispose();
        return bytes;
      }))!;
      var red = 0;
      for (var i = 0; i < data.lengthInBytes; i += 4) {
        if (data.getUint8(i) > 180 &&
            data.getUint8(i + 1) < 80 &&
            data.getUint8(i + 2) < 80) {
          red++;
        }
      }
      return red;
    }

    line.manualRange = const DroneCanGraphRange(140, 160);
    expect(await redPixels(), greaterThan(0));
    line.points.add(
      DroneCanGraphPoint(at.add(const Duration(milliseconds: 500)), null),
    );
    expect(
      await redPixels(),
      greaterThan(0),
      reason: 'The earlier valid point must remain visible after an unavailable reading',
    );
    line.manualRange = const DroneCanGraphRange(150, 160);
    expect(
      await redPixels(),
      greaterThan(0),
      reason: 'A point on the lower Y boundary remains visible',
    );
  });
}
