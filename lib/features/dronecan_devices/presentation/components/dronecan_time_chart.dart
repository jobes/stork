import 'dart:math' as math;

import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../../domain/models/dronecan_graph.dart';

String formatGraphNumber(double value, {double? span}) {
  if (value == 0) return '0';
  final step = span == null ? null : span.abs() / 4;
  if (value.abs() >= 1e6 || value.abs() < .001) {
    final precision = step == null || step == 0
        ? 2
        : ((math.log(value.abs()) - math.log(step)) / math.ln10).ceil().clamp(
            2,
            8,
          );
    return value.toStringAsExponential(precision);
  }
  final decimals = step == null || step == 0
      ? 2
      : (-math.log(step) / math.ln10).ceil().clamp(0, 20);
  return value.toStringAsFixed(decimals);
}

/// The selected series supplies the labelled Y axis. Every other series uses
/// its own explicitly labelled range, allowing different units on one plot.
class DroneCanTimeChart extends StatelessWidget {
  const DroneCanTimeChart({
    super.key,
    required this.series,
    required this.axis,
    required this.viewport,
    required this.timeLabel,
  });
  static const left = 72.0, right = 12.0, top = 12.0, bottom = 48.0;
  final List<DroneCanGraphSeries> series;
  final DroneCanGraphSeries? axis;
  final DroneCanGraphViewport viewport;
  final String timeLabel;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _TimeChartPainter(
      series: series,
      axis: axis,
      start: viewport.start,
      end: viewport.end,
      textColor: Theme.of(context).colorScheme.onSurfaceVariant,
      gridColor: Theme.of(context).colorScheme.outlineVariant,
      timeLabel: timeLabel,
      locale: Localizations.localeOf(context).toLanguageTag(),
      labelStyle: Theme.of(context).textTheme.labelSmall!,
    ),
  );
}

class _TimeChartPainter extends CustomPainter {
  _TimeChartPainter({
    required this.series,
    required this.axis,
    required this.start,
    required this.end,
    required this.textColor,
    required this.gridColor,
    required this.timeLabel,
    required this.locale,
    required this.labelStyle,
  });
  final List<DroneCanGraphSeries> series;
  final DroneCanGraphSeries? axis;
  final DateTime start, end;
  final Color textColor, gridColor;
  final String timeLabel, locale;
  final TextStyle labelStyle;
  double _width = 0;

  @override
  void paint(Canvas canvas, Size size) {
    _width = size.width;
    final rect = Rect.fromLTRB(
      DroneCanTimeChart.left,
      DroneCanTimeChart.top,
      math.max(
        DroneCanTimeChart.left + 1,
        size.width - DroneCanTimeChart.right,
      ),
      math.max(
        DroneCanTimeChart.top + 1,
        size.height - DroneCanTimeChart.bottom,
      ),
    );
    final grid = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    final range = axis?.range(start, end) ?? const DroneCanGraphRange(0, 1);
    for (var i = 0; i <= 4; i++) {
      final y = rect.top + rect.height * i / 4;
      canvas.drawLine(Offset(rect.left, y), Offset(rect.right, y), grid);
      _text(
        canvas,
        formatGraphNumber(
          range.max - (range.max - range.min) * (i / 4),
          span: range.max - range.min,
        ),
        Offset(rect.left - 8, y),
        right: true,
        color: axis == null ? textColor : Color(axis!.color),
      );
    }
    final ticks = rect.width < 450 ? 2 : 4;
    final span = end.difference(start).inMicroseconds.toDouble();
    final timeFormat = DateFormat(
      span < 5e6 ? 'HH:mm:ss.S' : 'HH:mm:ss',
      locale,
    );
    for (var i = 0; i <= ticks; i++) {
      final x = rect.left + rect.width * i / ticks;
      canvas.drawLine(Offset(x, rect.top), Offset(x, rect.bottom), grid);
      final at = start.add(Duration(microseconds: (span * i / ticks).round()));
      _text(canvas, timeFormat.format(at), Offset(x, rect.bottom + 14));
    }
    _text(canvas, timeLabel, Offset(rect.center.dx, size.height - 8));
    canvas.save();
    canvas.clipRect(rect);
    for (final line in series) {
      final range = line.range(start, end);
      final paint = Paint()
        ..color = Color(line.color)
        ..strokeWidth = identical(axis, line) ? 2.5 : 1.8
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round;
      final path = Path();
      var drawing = false;
      Offset? last;
      var segmentPoints = 0;
      bool visible(Offset point) =>
          point.dx >= rect.left &&
          point.dx <= rect.right &&
          point.dy >= rect.top &&
          point.dy <= rect.bottom;
      void finishSegment() {
        if (segmentPoints == 1 && last != null && visible(last!)) {
          canvas.drawCircle(last!, 3, Paint()..color = Color(line.color));
        }
        segmentPoints = 0;
        last = null;
        drawing = false;
      }

      for (final point in line.points) {
        final value = point.value;
        if (value == null) {
          finishSegment();
          continue;
        }
        // Include neighbours outside the viewport for correct boundary segments.
        final x =
            rect.left +
            point.at.difference(start).inMicroseconds / span * rect.width;
        final normalized = ((value - range.min) / (range.max - range.min))
            .clamp(-1e6, 1e6);
        final y = rect.bottom - normalized * rect.height;
        if (!x.isFinite || !y.isFinite) {
          finishSegment();
          continue;
        }
        if (!drawing) {
          path.moveTo(x, y);
          drawing = true;
        } else {
          path.lineTo(x, y);
        }
        last = Offset(x, y);
        segmentPoints++;
      }
      canvas.drawPath(path, paint);
      if (segmentPoints > 1 && last != null && rect.contains(last!)) {
        canvas.drawCircle(last!, 3, Paint()..color = Color(line.color));
      }
      finishSegment();
    }
    canvas.restore();
  }

  void _text(
    Canvas canvas,
    String text,
    Offset at, {
    bool right = false,
    Color? color,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: labelStyle.copyWith(color: color ?? textColor, fontSize: 10),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      Offset(
        (at.dx - (right ? painter.width : painter.width / 2)).clamp(
          0,
          _width - painter.width,
        ),
        at.dy - painter.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant _TimeChartPainter oldDelegate) => true;
}
