import 'flight_forecast.dart';

/// Domain view of a forecast profile. Data implementations provide the
/// parsing and storage, while presentation and calculations depend only on
/// this interface.
abstract interface class ForecastProfile {
  double get modelElevationMeters;

  bool covers(DateTime time);

  ForecastWind? windAt(
    DateTime time,
    double altitudeMeters, {
    double? terrainMeters,
  });

  FlightForecast? at(
    DateTime time, {
    double? altitudeMeters,
    double? terrainMeters,
    double? pressureReferenceMeters,
  });
}

/// Terrain and airport reference used to evaluate a forecast point.
typedef ForecastReference = ({double? terrainMeters, double? airportMeters});

const automaticForecastHeightFeet = 1000.0;

extension ForecastProfileReference on ForecastProfile {
  /// Automatic forecasts follow each point's terrain, even without an aircraft.
  double automaticAltitudeMeters(ForecastReference? reference) {
    final ground =
        reference?.terrainMeters ??
        reference?.airportMeters ??
        modelElevationMeters;
    return ground + automaticForecastHeightFeet * feetInMeters;
  }

  /// Shared forecast lookup so every screen resolves the reference the same
  /// way: terrain wins for the usable profile, while a published airport
  /// elevation wins for pressure reduction.
  FlightForecast? atReference(
    DateTime time, {
    double? altitudeFeet,
    bool useAutomaticAltitude = true,
    ForecastReference? reference,
  }) => at(
    time,
    altitudeMeters: altitudeFeet != null
        ? altitudeFeet * feetInMeters
        : useAutomaticAltitude
        ? automaticAltitudeMeters(reference)
        : null,
    terrainMeters: reference?.terrainMeters ?? reference?.airportMeters,
    pressureReferenceMeters:
        reference?.airportMeters ?? reference?.terrainMeters,
  );
}

typedef ForecastProfiles = ({
  Map<String, ForecastProfile> series,
  bool refreshFailed,
});
