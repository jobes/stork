import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/weather/presentation/providers/route_timing_provider.dart';
import 'package:stork/features/navigation/domain/models/navigation_state.dart';
import 'package:stork/features/navigation/presentation/providers/navigation_provider.dart';
import 'package:stork/features/settings/domain/models/app_settings.dart';
import 'package:stork/features/settings/presentation/providers/settings_provider.dart';
import 'package:stork/features/weather/data/models/forecast_series.dart';
import 'package:stork/features/weather/domain/forecast_query.dart';
import 'package:stork/features/weather/domain/forecast_route.dart';
import 'package:stork/features/weather/domain/wind_route_timing.dart';
import 'package:stork/features/weather/presentation/providers/flight_weather_provider.dart';
import 'package:stork/features/weather/presentation/providers/route_waypoint_weather_provider.dart';

final _now = DateTime.utc(2026, 11, 16, 14);
const _location = (latitude: 48.2, longitude: 17.2);

class _Settings extends AppSettingsNotifier {
  _Settings({this.enabled = true});

  final bool enabled;

  @override
  AppSettings build() => AppSettings(showFlightWeather: enabled);
}

class _Navigation extends NavigationNotifier {
  @override
  NavigationState build() => const NavigationState(isActive: true);
}

class _Plan extends FlightWeatherPlanNotifier {
  @override
  List<ForecastRoutePoint> build() => [
    ForecastRoutePoint(
      id: 'origin',
      location: _location,
      eta: _now,
      duration: Duration.zero,
      distanceMeters: 0,
      altitudeFeet: 2000,
    ),
    ForecastRoutePoint(
      id: 'waypoint-0',
      location: _location,
      eta: _now.add(const Duration(hours: 1)),
      duration: const Duration(hours: 1),
      distanceMeters: 12000,
      altitudeFeet: 2000,
      waypointIndex: 0,
    ),
    ForecastRoutePoint(
      id: 'sample-0',
      location: _location,
      eta: _now.add(const Duration(hours: 2)),
      duration: const Duration(hours: 2),
      distanceMeters: 6000,
      altitudeFeet: 2000,
    ),
  ];
}

const _missingEndpoint = (latitude: 48.8, longitude: 17.2);

class _UnresolvedMixedPlan extends _Plan {
  @override
  List<ForecastRoutePoint> build() {
    final points = super.build();
    return [
      points[0],
      points[1].copyWith(altitudeFeet: null),
      points[2].copyWith(
        altitudeFeet: null,
        mixedAltitude: (
          automaticId: 'waypoint-1',
          automaticLocation: _missingEndpoint,
          automaticWeight: 0.5,
          manualFeet: 2000,
        ),
      ),
    ];
  }
}

ForecastSeries _series() => ForecastSeries.fromJson({
  'elevation': 100,
  'hourly': {
    'time': [
      for (var i = 0; i < 3; i++)
        _now.add(Duration(hours: i)).millisecondsSinceEpoch ~/ 1000,
    ],
    'surface_pressure': [1000, 1000, 1000],
    'wind_speed_180m': [36, 72, 36],
    'wind_direction_180m': [0, 0, 0],
    'wind_speed_950hPa': [36, 72, 36],
    'wind_direction_950hPa': [0, 0, 0],
    'geopotential_height_950hPa': [500, 500, 500],
    'wind_speed_925hPa': [36, 72, 36],
    'wind_direction_925hPa': [0, 0, 0],
    'geopotential_height_925hPa': [800, 800, 800],
    'wind_gusts_10m': [72, 72, 72],
    'weather_code': [0, 0, 0],
  },
}, _now);

const _sources = <RouteTimingSource>{};

Map<String, TimedRoutePoint> _timing() => {
  'origin': (
    eta: _now,
    duration: Duration.zero,
    sources: _sources,
    windEffect: null,
  ),
  'waypoint-0': (
    eta: _now.add(const Duration(hours: 1)),
    duration: const Duration(hours: 1),
    sources: _sources,
    windEffect: null,
  ),
  'sample-0': (
    eta: _now.add(const Duration(hours: 2)),
    duration: const Duration(hours: 2),
    sources: _sources,
    windEffect: null,
  ),
};

ProviderContainer _container({
  bool enabled = true,
  Map<String, TimedRoutePoint>? timing,
  double? terrain,
  FlightWeatherPlanNotifier Function() plan = _Plan.new,
}) {
  final series = _series();
  return ProviderContainer(
    overrides: [
      appSettingsProvider.overrideWith(() => _Settings(enabled: enabled)),
      navigationProvider.overrideWith(_Navigation.new),
      flightWeatherPlanProvider.overrideWith(plan),
      forecastPointTerrainProvider(_missingEndpoint)
          .overrideWith((ref) async => null),
      routePointTimingProvider.overrideWith((ref) => timing ?? _timing()),
      forecastPointTerrainProvider(_location)
          .overrideWith((ref) async => terrain),
      flightForecastProfilesProvider.overrideWith(
        (ref) async => (
          series: {
            forecastLocationKey(_location): series,
            forecastLocationKey(quantizeForecastLocation(_location)): series,
          },
          refreshFailed: false,
        ),
      ),
    ],
  );
}

void main() {
  test('unresolved mixed samples keep gusts and omit altitude wind', () async {
    final container = _container(
      plan: _UnresolvedMixedPlan.new,
      timing: {..._timing(), 'sample-0': _timing()['waypoint-0']!},
    );
    addTearDown(container.dispose);
    final subscription = container.listen(routePointWindsProvider, (_, _) {});
    await container.read(flightForecastProfilesProvider.future);
    await container.read(routeForecastReferencesProvider.future);
    await container.read(forecastPointTerrainProvider(_missingEndpoint).future);
    final winds = subscription.read();
    expect(winds['waypoint-0']!.wind, isNotNull);
    expect(winds['sample-0']!.wind, isNull);
    expect(winds['sample-0']!.gustMs, 20);
  });

  test(
    'mixed legs interpolate in AMSL and automatic legs keep local AGL',
    () async {
      const waypoints = [
        (latitude: 48.6, longitude: 17.2, altitudeFeet: 5000),
        (latitude: 49.0, longitude: 17.2, altitudeFeet: null),
        (latitude: 49.4, longitude: 17.2, altitudeFeet: null),
      ];
      final route = ForecastRoute.plan(_location, waypoints, 20);
      final plan = route.forecastPoints(
        position: _location,
        points: waypoints,
        departure: _now,
        groundSpeed: 20,
        flying: false,
        defaultAltitudeFeet: null,
      );
      final container = ProviderContainer(
        overrides: [
          appSettingsProvider.overrideWith(_Settings.new),
          flightWeatherPlanProvider.overrideWithValue(plan),
          flightForecastProfilesProvider.overrideWith((ref) async => null),
          forecastPointTerrainProvider(_location)
              .overrideWith((ref) async => 152.4),
          routeForecastReferenceProvider('waypoint-1').overrideWith(
            (ref) async => (terrainMeters: null, airportMeters: 304.8),
          ),
        ],
      );
      addTearDown(container.dispose);
      final sub = container.listen(resolvedWeatherPlanProvider, (_, _) {});
      await container.read(forecastPointTerrainProvider(_location).future);
      await container.read(routeForecastReferenceProvider('waypoint-1').future);
      final points = sub.read();
      final leg = points[1].distanceMeters;
      final samples = points.skip(4);
      expect(samples.length, greaterThan(8));
      for (final sample in samples) {
        final progress = sample.distanceMeters / leg;
        if (progress < 1) {
          expect(sample.altitudeFeet, closeTo(1500 + 3500 * progress, 0.1));
        } else if (progress < 2) {
          expect(
            sample.altitudeFeet,
            closeTo(5000 - 3000 * (progress - 1), 0.1),
          );
        } else {
          expect(sample.altitudeFeet, isNull);
        }
      }
      expect(points[1].altitudeFeet, 5000);
      expect(points[2].altitudeFeet, isNull);
    },
  );

  test(
    'mixed climb keeps the departure terrain as the aircraft moves',
    () async {
      const waypoints = [(latitude: 48.6, longitude: 17.2, altitudeFeet: 5000)];
      final route = ForecastRoute.plan(_location, waypoints, 20);
      final plan = route.forecastPoints(
        position: (latitude: 48.4, longitude: 17.2),
        points: waypoints,
        departure: _now,
        groundSpeed: 20,
        flying: true,
        defaultAltitudeFeet: null,
      );
      final container = ProviderContainer(
        overrides: [
          appSettingsProvider.overrideWith(_Settings.new),
          flightWeatherPlanProvider.overrideWithValue(plan),
          flightForecastProfilesProvider.overrideWith((ref) async => null),
          forecastPointTerrainProvider(_location)
              .overrideWith((ref) async => 152.4),
          forecastPointTerrainProvider(plan.first.location)
              .overrideWith((ref) async => 900),
        ],
      );
      addTearDown(container.dispose);
      final sub = container.listen(resolvedWeatherPlanProvider, (_, _) {});
      await container.read(forecastPointTerrainProvider(_location).future);
      expect(sub.read().first.altitudeFeet, closeTo(3250, 0.1));
    },
  );

  test('reads wind at each point at its estimated arrival time', () async {
    final container = _container();
    addTearDown(container.dispose);
    await container.read(flightForecastProfilesProvider.future);
    await container.read(routeForecastReferencesProvider.future);

    final winds = container.read(routePointWindsProvider);

    expect(winds.keys, unorderedEquals(['origin', 'waypoint-0', 'sample-0']));
    expect(winds['origin']!.wind!.speedMs, closeTo(10, 0.1));
    expect(winds['waypoint-0']!.wind!.speedMs, closeTo(20, 0.1));
    expect(winds['sample-0']!.wind!.speedMs, closeTo(10, 0.1));
    expect(winds['waypoint-0']!.gustMs, closeTo(20, 0.001));
  });

  test('returns no winds when flight weather is disabled', () async {
    final container = _container(enabled: false);
    addTearDown(container.dispose);
    await container.read(flightForecastProfilesProvider.future);
    await container.read(routeForecastReferencesProvider.future);

    expect(container.read(routePointWindsProvider), isEmpty);
  });

  test('uses the terrain reference above the planned altitude', () async {
    final container = _container(terrain: 1000);
    addTearDown(container.dispose);
    await container.read(flightForecastProfilesProvider.future);
    await container.read(routeForecastReferencesProvider.future);

    final winds = container.read(routePointWindsProvider);

    expect(winds['origin']!.wind, isNull);
    expect(winds['origin']!.gustMs, closeTo(20, 0.001));
  });

  test('omits a point whose wind-adjusted ETA is unavailable', () async {
    final timing = _timing();
    timing['waypoint-0'] = (
      eta: null,
      duration: const Duration(hours: 1),
      sources: const {RouteTimingSource.blocked},
      windEffect: null,
    );
    final container = _container(timing: timing);
    addTearDown(container.dispose);
    await container.read(flightForecastProfilesProvider.future);
    await container.read(routeForecastReferencesProvider.future);

    final winds = container.read(routePointWindsProvider);

    expect(winds.keys, unorderedEquals(['origin', 'sample-0']));
  });
}
