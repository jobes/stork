import 'dart:async';

import 'package:stork/features/weather/domain/forecast_profile.dart';
import 'package:stork/features/weather/domain/forecast_route.dart';
import 'package:stork/features/weather/data/models/forecast_series.dart';
import 'package:stork/features/weather/presentation/providers/flight_weather_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/navigation/domain/models/navigation_point.dart';
import 'package:stork/features/navigation/domain/models/navigation_state.dart';
import 'package:stork/features/navigation/presentation/providers/navigation_provider.dart';
import 'package:stork/features/settings/domain/models/app_settings.dart';
import 'package:stork/features/settings/presentation/providers/settings_provider.dart';
import 'package:stork/features/weather/presentation/dialogs/waypoint_altitude_dialog.dart';
import 'package:stork/l10n/localizations.dart';

const _first = NavigationPoint(latitude: 48, longitude: 17, name: 'First');
const _edited = NavigationPoint(
  latitude: 49,
  longitude: 17,
  name: 'Edited',
  weatherAltitudeFeet: 2000,
);

class _Settings extends AppSettingsNotifier {
  @override
  AppSettings build() => const AppSettings();
}

class _Navigation extends NavigationNotifier {
  @override
  NavigationState build() => const NavigationState(points: [_first, _edited]);

  @override
  Future<void> removePoint(int index) async {
    final points = [...state.value!.points]..removeAt(index);
    state = AsyncData(NavigationState(points: points));
  }

  @override
  Future<void> updatePointWeatherAltitude(int index, int? feet) async {
    final points = [...state.value!.points];
    points[index] = points[index].withWeatherAltitude(feet);
    state = AsyncData(NavigationState(points: points));
  }
}

void main() {
  testWidgets(
    'open preview replaces its initial reference when terrain arrives',
    (tester) async {
      final eta = DateTime.utc(2026, 11, 16, 14);
      final point = ForecastRoutePoint(
        id: 'waypoint-0',
        waypointIndex: 0,
        location: (latitude: 48, longitude: 17),
        eta: eta,
        duration: Duration.zero,
        distanceMeters: 0,
        altitudeFeet: null,
      );
      final reference = Completer<ForecastReference>();
      final series = ForecastSeries.fromJson({
        'elevation': 0,
        'hourly': {
          'time': [
            for (var i = 0; i < 2; i++)
              eta.add(Duration(hours: i)).millisecondsSinceEpoch ~/ 1000,
          ],
          'surface_pressure': [1000, 1000],
          'wind_speed_950hPa': [36, 36],
          'wind_direction_950hPa': [90, 90],
          'geopotential_height_950hPa': [400, 400],
          'wind_speed_925hPa': [72, 72],
          'wind_direction_925hPa': [90, 90],
          'geopotential_height_925hPa': [600, 600],
        },
      }, eta);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            appSettingsProvider.overrideWith(_Settings.new),
            navigationProvider.overrideWith(_Navigation.new),
            flightWeatherPlanProvider.overrideWithValue([point]),
            routeForecastReferenceProvider(point.id)
                .overrideWith((ref) => reference.future),
          ],
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Consumer(
                builder: (context, ref, _) => TextButton(
                  onPressed: () => showWaypointAltitudeDialog(
                    context,
                    ref,
                    waypoint: _first,
                    waypointIndex: 0,
                    defaultFeet: null,
                    forecastPoint: point,
                    series: series,
                    reference: (terrainMeters: null, airportMeters: 95.2),
                  ),
                  child: const Text('Edit'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      expect(find.textContaining('090° · 36'), findsOneWidget);
      reference.complete((terrainMeters: 295.2, airportMeters: 95.2));
      await tester.pumpAndSettle();
      expect(find.textContaining('090° · 72'), findsOneWidget);
    },
  );

  for (final action in ['remove earlier', 'remove edited', 'default']) {
    testWidgets('altitude save handles $action while the dialog is open', (
      tester,
    ) async {
      final container = ProviderContainer(
        overrides: [
          appSettingsProvider.overrideWith(_Settings.new),
          navigationProvider.overrideWith(_Navigation.new),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Consumer(
                builder: (context, ref, _) => TextButton(
                  onPressed: () => showWaypointAltitudeDialog(
                    context,
                    ref,
                    waypoint: _edited,
                    waypointIndex: 1,
                    defaultFeet: null,
                  ),
                  child: const Text('Edit'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      if (action == 'default') {
        await tester.tap(find.text('Default'));
      } else {
        await tester.enterText(find.byType(TextFormField), '3200');
        await container
            .read(navigationProvider.notifier)
            .removePoint(action == 'remove earlier' ? 0 : 1);
      }
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();
      final points = container.read(navigationProvider).value!.points;
      if (action == 'remove earlier') {
        expect(points.single.name, 'Edited');
        expect(points.single.weatherAltitudeFeet, 3200);
      } else if (action == 'remove edited') {
        expect(points.single, same(_first));
        expect(points.single.weatherAltitudeFeet, isNull);
      } else {
        expect(points.last.weatherAltitudeFeet, isNull);
      }
    });
  }
}
