import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/utils/geo_utils.dart';
import 'flight_forecast.dart';

part 'forecast_route.freezed.dart';

/// Route input for the forecast plan. The weather feature only needs the
/// position and the optional planned altitude of each waypoint, so the plan
/// does not depend on the navigation feature's models.
typedef ForecastWaypoint = ({
  double latitude,
  double longitude,
  int? altitudeFeet,
});

/// One end of a mixed leg needs a terrain lookup after route planning.
typedef MixedAltitude = ({
  String automaticId,
  ForecastLocation automaticLocation,
  double automaticWeight,
  double manualFeet,
});

@freezed
abstract class ForecastRoutePoint with _$ForecastRoutePoint {
  const factory ForecastRoutePoint({
    required String id,
    required ForecastLocation location,
    ForecastLocation? profileLocation,
    required DateTime eta,
    required Duration duration,
    required double distanceMeters,
    required double? altitudeFeet,
    MixedAltitude? mixedAltitude,
    double? bearing,
    int? waypointIndex,
  }) = _ForecastRoutePoint;
}

typedef _RouteLeg = ({
  ForecastLocation start,
  ForecastLocation end,
  double distance,
  double cumulative,
  double bearing,
});
typedef _RouteSample = ({int leg, double fraction, ForecastLocation location});

double _distance(ForecastLocation a, ForecastLocation b) =>
    GeoUtils.distanceBetween(a.latitude, a.longitude, b.latitude, b.longitude);

double forecastBearing(ForecastLocation a, ForecastLocation b) {
  const radians = math.pi / 180;
  final lat1 = a.latitude * radians;
  final lat2 = b.latitude * radians;
  final lonDiff = (b.longitude - a.longitude) * radians;
  return (math.atan2(
            math.sin(lonDiff) * math.cos(lat2),
            math.cos(lat1) * math.sin(lat2) -
                math.sin(lat1) * math.cos(lat2) * math.cos(lonDiff),
          ) /
          radians) %
      360;
}

ForecastLocation _waypointLocation(ForecastWaypoint point) =>
    (latitude: point.latitude, longitude: point.longitude);

class ForecastRoute {
  final ForecastLocation origin;
  final List<_RouteLeg> _legs;
  final List<_RouteSample> _samples;
  final double planningSpeed;

  ForecastRoute._(this.origin, this._legs, this._samples, this.planningSpeed);

  factory ForecastRoute.plan(
    ForecastLocation origin,
    List<ForecastWaypoint> points,
    double speed,
  ) {
    final legs = <_RouteLeg>[];
    var start = origin;
    var cumulative = 0.0;
    for (final point in points) {
      final end = _waypointLocation(point);
      final distance = _distance(start, end);
      cumulative += distance;
      legs.add((
        start: start,
        end: end,
        distance: distance,
        cumulative: cumulative,
        bearing: forecastBearing(start, end),
      ));
      start = end;
    }
    final samples = <_RouteSample>[];
    final step = (forecastPointInterval.inSeconds * speed)
        .clamp(forecastMinSampleDistanceMeters, forecastMaxSampleDistanceMeters)
        .toDouble();
    final margin = forecastWaypointMargin.inSeconds * speed;
    var nextDistance = step;
    for (final (index, leg) in legs.indexed) {
      final legStart = leg.cumulative - leg.distance;
      while (step > 0 && nextDistance < leg.cumulative) {
        final fromStart = nextDistance - legStart;
        if (fromStart > margin && leg.cumulative - nextDistance > margin) {
          final position = GeoUtils.destinationPoint(
            leg.start.latitude,
            leg.start.longitude,
            leg.bearing,
            fromStart,
          );
          samples.add((
            leg: index,
            fraction: fromStart / leg.distance,
            location: position,
          ));
        }
        nextDistance += step;
      }
    }
    return ForecastRoute._(origin, legs, samples, speed);
  }

  bool matches(List<ForecastWaypoint> points) {
    if (points.isEmpty || points.length > _legs.length) return false;
    final offset = _legs.length - points.length;
    for (final (i, point) in points.indexed) {
      if (_legs[offset + i].end != _waypointLocation(point)) return false;
    }
    return true;
  }

  int offsetFor(List<ForecastWaypoint> points) => _legs.length - points.length;

  List<ForecastRoutePoint> forecastPoints({
    required ForecastLocation position,
    required List<ForecastWaypoint> points,
    required DateTime departure,
    required double groundSpeed,
    required bool flying,
    required int? defaultAltitudeFeet,
    int? previousWaypointAltitudeFeet,
  }) {
    if (points.isEmpty) {
      return [
        ForecastRoutePoint(
          id: forecastAircraftPointId,
          location: position,
          eta: departure,
          duration: Duration.zero,
          distanceMeters: 0,
          altitudeFeet: defaultAltitudeFeet?.toDouble(),
        ),
      ];
    }
    final offset = offsetFor(points);
    final first = _legs[offset];
    final origin = position;
    final remainingFirst = _distance(origin, first.end);
    final distances = <double>[];
    final result = <ForecastRoutePoint>[];
    var distance = remainingFirst;

    ForecastRoutePoint point({
      required String id,
      required ForecastLocation location,
      ForecastLocation? profileLocation,
      required double distance,
      required double? feet,
      MixedAltitude? mixed,
      double? bearing,
      int? waypoint,
    }) {
      final duration = Duration(seconds: (distance / groundSpeed).round());
      return ForecastRoutePoint(
        id: id,
        location: location,
        profileLocation: profileLocation,
        eta: departure.add(duration),
        duration: duration,
        distanceMeters: distance,
        altitudeFeet: feet,
        mixedAltitude: mixed,
        bearing: bearing,
        waypointIndex: waypoint,
      );
    }

    double? altitude(int index) =>
        (points[index].altitudeFeet ?? defaultAltitudeFeet)?.toDouble();

    final firstStartHeight =
        (previousWaypointAltitudeFeet ?? defaultAltitudeFeet)?.toDouble();

    ({double? feet, MixedAltitude? mixed}) heightBetween(
      int index,
      double fraction,
    ) {
      final start = index == 0 ? firstStartHeight : altitude(index - 1);
      final end = altitude(index);
      if (start == null && end == null) return (feet: null, mixed: null);
      if (fraction == 0 && start != null) return (feet: start, mixed: null);
      if (fraction == 1 && end != null) return (feet: end, mixed: null);
      // Auto-advance can start the next leg before reaching its first point.
      // Even at zero progress, its automatic endpoint is at fixed coordinates.
      if (start != null && end != null) {
        return (feet: start + (end - start) * fraction, mixed: null);
      }
      final leg = _legs[index + offset];
      final automaticId = start != null
          ? forecastWaypointPointId(index + offset)
          : index + offset == 0
          ? forecastOriginPointId
          : forecastWaypointPointId(index + offset - 1);
      return (
        feet: null,
        mixed: (
          automaticId: automaticId,
          automaticLocation: start == null ? leg.start : leg.end,
          automaticWeight: start == null ? 1 - fraction : fraction,
          manualFeet: start ?? end!,
        ),
      );
    }

    final originFraction = flying && first.distance > 0
        ? (1 - remainingFirst / first.distance).clamp(0.0, 1.0)
        : 0.0;
    final originHeight = heightBetween(0, originFraction);
    result.add(
      point(
        id: forecastOriginPointId,
        location: origin,
        distance: 0,
        feet: originHeight.feet,
        mixed: originHeight.mixed,
        bearing: forecastBearing(origin, first.end),
      ),
    );
    for (final (index, waypoint) in points.indexed) {
      final leg = _legs[index + offset];
      if (index > 0) distance += leg.distance;
      distances.add(distance);
      result.add(
        point(
          id: forecastWaypointPointId(index + offset),
          location: _waypointLocation(waypoint),
          distance: distance,
          feet: altitude(index),
          waypoint: index,
          bearing: index == 0 ? forecastBearing(origin, leg.end) : leg.bearing,
        ),
      );
    }
    for (final (index, sample) in _samples.indexed) {
      final legIndex = sample.leg - offset;
      if (legIndex < 0) continue;
      final leg = _legs[sample.leg];
      final alongDistance =
          distances[legIndex] - (1 - sample.fraction) * leg.distance;
      if (alongDistance <= 0) continue;
      final sampleDistance = legIndex == 0
          ? _distance(origin, sample.location)
          : alongDistance;
      if (legIndex == 0 && sampleDistance >= remainingFirst) continue;
      final location =
          legIndex == 0 && (sampleDistance - alongDistance).abs() > 0.01
          ? GeoUtils.destinationPoint(
              origin.latitude,
              origin.longitude,
              forecastBearing(origin, leg.end),
              sampleDistance,
            )
          : sample.location;
      final height = heightBetween(legIndex, sample.fraction);
      result.add(
        point(
          id: forecastSamplePointId(index),
          location: location,
          profileLocation: sample.location,
          distance: sampleDistance,
          feet: height.feet,
          mixed: height.mixed,
          bearing: forecastBearing(location, leg.end),
        ),
      );
    }
    return result;
  }
}
