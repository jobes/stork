import 'dart:collection';
import 'dart:math' as math;

class DroneCanGraphValue {
  const DroneCanGraphValue(this.name, this.unit, this.value);
  final String name;
  final String unit;
  final double? value;
  String get label => unit.isEmpty ? name : '$name ($unit)';
}

class DroneCanGraphFrame {
  const DroneCanGraphFrame({
    required this.at,
    required this.nodeId,
    required this.typeId,
    required this.name,
    this.instance = '',
    required this.values,
  });
  final DateTime at;
  final int nodeId, typeId;
  final String name, instance;
  final List<DroneCanGraphValue> values;
  String get key => '$nodeId/$typeId/$instance';
  String get label =>
      '$name ($typeId) · Node $nodeId${instance.isEmpty ? '' : ' · $instance'}';
}

class DroneCanGraphPoint {
  const DroneCanGraphPoint(this.at, this.value);
  final DateTime at;
  final double? value;
}

class DroneCanGraphRange {
  const DroneCanGraphRange(this.min, this.max);
  final double min, max;
}

class DroneCanGraphSeries {
  DroneCanGraphSeries({
    required this.source,
    required this.parameter,
    required this.color,
  });
  final DroneCanGraphFrame source;
  final DroneCanGraphValue parameter;
  int color;
  DroneCanGraphRange? manualRange;
  final points = ListQueue<DroneCanGraphPoint>();
  String get key => '${source.key}/${parameter.name}';

  DroneCanGraphRange range(DateTime start, DateTime end) {
    if (manualRange case final range?) return range;
    double? low, high;
    void include(double value) {
      low = low == null ? value : math.min(low!, value);
      high = high == null ? value : math.max(high!, value);
    }

    DroneCanGraphPoint? previous;
    for (final p in points) {
      final value = p.value;
      if (value == null || !value.isFinite) {
        previous = null;
        continue;
      }
      if (!p.at.isBefore(start) && !p.at.isAfter(end)) include(value);
      final before = previous;
      if (before != null && p.at.isAfter(before.at)) {
        // Include the line at each clipped boundary, even when neither sample
        // is in the viewport. Never interpolate across a missing reading.
        for (final boundary in [start, end]) {
          if (before.at.isBefore(boundary) && p.at.isAfter(boundary)) {
            final fraction =
                boundary.difference(before.at).inMicroseconds /
                p.at.difference(before.at).inMicroseconds;
            include(before.value! * (1 - fraction) + value * fraction);
          }
        }
      }
      previous = p;
    }
    if (low == null || high == null) return const DroneCanGraphRange(0, 1);
    // Fit changing readings to their actual spread, including small changes
    // around a large offset (such as latitude). Only flat data needs a fallback.
    final spread = high! - low!;
    final padding = spread > 0 ? spread * .08 : math.max(low!.abs() * .01, .01);
    return DroneCanGraphRange(low! - padding, high! + padding);
  }
}

/// Session capture is bounded independently of the visible time window.
/// Missing values and connection resets create gaps rather than zero readings.
class DroneCanGraphHistory {
  static const retention = Duration(minutes: 10);
  static const maxPoints = 6000;
  static const maxSeries = 12;
  static const maxSources = 128;
  final sources = <String, DroneCanGraphFrame>{};
  final series = <DroneCanGraphSeries>[];
  static const colors = [
    0xff1976d2,
    0xffe65100,
    0xff2e7d32,
    0xff9c27b0,
    0xffd32f2f,
    0xff00838f,
    0xffc2185b,
    0xff795548,
  ];

  void receive(DroneCanGraphFrame? frame, DateTime now) {
    if (frame == null) {
      sources.clear();
      for (final line in series) {
        line.points.add(DroneCanGraphPoint(now, null));
      }
    } else {
      if (sources.containsKey(frame.key) || sources.length < maxSources) {
        // Preserve previously advertised array parameters when an array shrinks.
        final old = sources[frame.key];
        final fields = {
          for (final v in old?.values ?? <DroneCanGraphValue>[]) v.name: v,
          for (final v in frame.values) v.name: v,
        };
        sources[frame.key] = DroneCanGraphFrame(
          at: frame.at,
          nodeId: frame.nodeId,
          typeId: frame.typeId,
          name: frame.name,
          instance: frame.instance,
          values: fields.values.toList(),
        );
      }
      for (final line in series) {
        if (line.source.key != frame.key) continue;
        final matches = frame.values.where(
          (v) => v.name == line.parameter.name,
        );
        final value = matches.isEmpty ? null : matches.first.value;
        line.points.add(
          DroneCanGraphPoint(
            frame.at,
            value != null && value.isFinite ? value : null,
          ),
        );
      }
    }
    prune(now);
  }

  void prune(DateTime now) {
    final cutoff = now.subtract(retention);
    for (final line in series) {
      while (line.points.isNotEmpty &&
          (line.points.length > maxPoints ||
              line.points.first.at.isBefore(cutoff))) {
        line.points.removeFirst();
      }
    }
  }

  bool add(DroneCanGraphFrame source, DroneCanGraphValue parameter) {
    if (series.length >= maxSeries || contains(source, parameter)) return false;
    final usedColors = series.map((line) => line.color).toSet();
    final color = colors
        .where((color) => !usedColors.contains(color))
        .firstOrNull;
    series.add(
      DroneCanGraphSeries(
        source: source,
        parameter: parameter,
        color: color ?? colors[series.length % colors.length],
      ),
    );
    return true;
  }

  bool contains(DroneCanGraphFrame source, DroneCanGraphValue parameter) =>
      series.any(
        (s) => s.source.key == source.key && s.parameter.name == parameter.name,
      );
}

/// Time navigation uses one stable anchor per gesture to avoid cumulative drift.
class DroneCanGraphViewport {
  DroneCanGraphViewport({
    required this.end,
    this.seconds = 30,
    this.live = true,
  });
  DateTime end;
  double seconds;
  bool live;
  DateTime get start =>
      end.subtract(Duration(microseconds: (seconds * 1e6).round()));
  void navigate({
    required DateTime anchorEnd,
    required double anchorSeconds,
    required double scale,
    required double panFraction,
    double focalFraction = .5,
  }) {
    seconds = (anchorSeconds / scale).clamp(1, 600);
    final shift =
        (seconds - anchorSeconds) * (1 - focalFraction) - panFraction * seconds;
    end = anchorEnd.add(Duration(microseconds: (shift * 1e6).round()));
    live = false;
  }

  void follow(DateTime now) {
    end = now;
    seconds = 30;
    live = true;
  }
}
