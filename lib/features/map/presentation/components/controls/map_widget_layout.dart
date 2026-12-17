import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'map_controls.dart';

/// Slots for the first-run instruments, in map coordinates.
class MapWidgetLayout {
  MapWidgetLayout({
    required Size size,
    required EdgeInsets padding,
    required double scale,
    required double buttonScale,
    int extraRows = 0,
  }) {
    const margin = MapControls.padding;
    final controlsBottom =
        padding.top +
        margin +
        MapControls.buttonExtent * math.max(1.0, buttonScale);
    final top = math.max(40 * scale, controlsBottom) + margin;
    final left = padding.left + margin;
    final right = size.width - padding.right - margin;
    final bottom = size.height - padding.bottom - margin;
    final width = math.max(0.0, (right - left - gap) / 2);
    final rows = 3 + extraRows;
    final height = math.max(
      0.0,
      math.min(66 * scale, (bottom - top - (rows - 1) * gap) / rows),
    );

    Rect slot(double x, double y) => Rect.fromLTWH(x, y, width, height);
    speed = slot(left, top);
    altitude = slot(right - width, top);
    vario = slot(left, speed.bottom + gap);
    flightTime = slot(right - width, vario.top);
    clock = slot(left, bottom - height);
    navigation = slot(right - width, clock.top);
  }

  static const gap = 9.0;
  late final Rect speed, altitude, vario, flightTime, clock, navigation;
}
