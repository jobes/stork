// Generated legacy delegate list is unused; see localizations.dart.
// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settingsDisplayPreferences => 'Appearance and language';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsFollowSystem => 'System';

  @override
  String get settingsLightTheme => 'Light';

  @override
  String get settingsDarkTheme => 'Dark';

  @override
  String get settingsEnglish => 'English';

  @override
  String get settingsSlovak => 'Slovak';

  @override
  String get settingsPreferenceSaveFailed => 'Could not save the preference.';

  @override
  String get appTitle => 'Stork nav';

  @override
  String get mapLoadingError => 'Error loading map style';

  @override
  String get menu => 'Menu';

  @override
  String get offlineMaps => 'Offline maps';

  @override
  String get aircraft => 'Aircraft';

  @override
  String get pilot => 'Pilot';

  @override
  String get unknownAircraft => 'Unknown aircraft';

  @override
  String get anonymousPilot => 'Anonymous pilot';

  @override
  String unknownPilotWithId(String id) {
    return 'Unknown pilot ($id)';
  }

  @override
  String unknownAircraftWithId(String id) {
    return 'Unknown aircraft ($id)';
  }

  @override
  String get filterAllPilots => 'All pilots';

  @override
  String get filterAllAircraft => 'All aircraft';

  @override
  String get editSettings => 'Settings';

  @override
  String get pilotTotalHours => 'Pilot total';

  @override
  String get aircraftTotalHours => 'Aircraft total';

  @override
  String get airportDetails => 'Airport Details';

  @override
  String get downloadMaps => 'Download Maps';

  @override
  String get updateMaps => 'Update Maps';

  @override
  String lastUpdate(String date) {
    return 'Last update: $date';
  }

  @override
  String get addArea => 'Add Area';

  @override
  String get deleteArea => 'Delete Area';

  @override
  String get deleteAll => 'Delete All';

  @override
  String areaCount(int count) {
    return 'Areas to download: $count';
  }

  @override
  String get noAreasSelected => 'No areas to download';

  @override
  String get selectOfflineArea => 'Select area';

  @override
  String get drawOfflineAreaHint =>
      'Drag on the map to draw the area to download.';

  @override
  String get offlineMapsReady => 'Ready to use offline';

  @override
  String get offlineMapsDownloadRequired =>
      'Download required for the selected areas';

  @override
  String get deleteConfirmationTitle => 'Delete All';

  @override
  String get deleteConfirmationContent =>
      'Are you sure you want to delete all areas and downloaded maps? This action is irreversible and will remove all data from storage.';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String tileProgress(int downloaded, int total, String size) {
    return '$downloaded / $total tiles ($size)';
  }

  @override
  String get downloadingMetadata => 'Downloading country metadata...';

  @override
  String metadataProgress(int current, int total) {
    return '$current / $total files';
  }

  @override
  String lastUpdateDetail(
    String size,
    String world,
    String openaip,
    String terrain,
    String metadata,
  ) {
    return '($size - World: $world, openAIP: $openaip, Terrain: $terrain, Metadata: $metadata)';
  }

  @override
  String get cancelDownload => 'Cancel Download';

  @override
  String get downloadError =>
      'Error downloading maps. Please check your internet connection.';

  @override
  String get settings => 'Settings';

  @override
  String get mapFontSize => 'Map Font Size';

  @override
  String get mapControlSize => 'Control Size';

  @override
  String get mapDefaultZoom => 'Map Default Zoom';

  @override
  String get mapOverviewZoom => 'Map Overview Zoom';

  @override
  String get mapFollowZoom => 'Map Follow Zoom';

  @override
  String get mapFollowPitch => 'Follow map tilt (°)';

  @override
  String get mapFollowPitchHint =>
      'A steeper tilt improves the view ahead, but requires more processing power and may make the map stutter.';

  @override
  String get resetSettings => 'Reset Settings';

  @override
  String get gpsEnable => 'Enable GPS';

  @override
  String get gpsWaiting => 'Waiting for GPS...';

  @override
  String get gpsFollow => 'Follow location';

  @override
  String get gpsStopFollow => 'Stop following location';

  @override
  String get cannelloniGateway => 'Cannelloni Gateway';

  @override
  String get autoSelectDevice => 'Auto-select device';

  @override
  String get selectedDevice => 'Selected device';

  @override
  String get noneSelected => 'None';

  @override
  String get flightSettings => 'Flight Settings';

  @override
  String get inactiveThreshold => 'Inactive (Below minimum)';

  @override
  String get minErrorThreshold => 'Critically low';

  @override
  String get minWarningThreshold => 'Dangerously low';

  @override
  String get maxWarningThreshold => 'Dangerously high';

  @override
  String get maxErrorThreshold => 'Critically high';

  @override
  String get editThresholdValues => 'Precise settings';

  @override
  String get thresholdValueInvalid => 'Enter a valid number.';

  @override
  String get thresholdValueOutOfRange => 'Value is outside the slider range.';

  @override
  String get thresholdValuesOrder =>
      'Use a value at least as high as the previous threshold.';

  @override
  String get mapSettings => 'Map Settings';

  @override
  String get operationalThreshold => 'Operational (Normal)';

  @override
  String get flightSpeed => 'Flight Speed';

  @override
  String get flightSpeedMaxRange => 'Maximum slider range';

  @override
  String get moveWidgets => 'Move widgets';

  @override
  String get resetWidgetLayout => 'Reset widget positions';

  @override
  String get speedUnitKmH => 'kph';

  @override
  String gsSpeedLabel(String value, String unit) {
    return 'GS $value $unit';
  }

  @override
  String get gpsOnly => 'GPS ONLY';

  @override
  String get noGps => 'NO GPS';

  @override
  String get speedUnitSettings => 'Speed Unit';

  @override
  String get windSpeedUnitSettings => 'Wind speed unit';

  @override
  String get speedUnitMs => 'm/s';

  @override
  String get speedUnitMph => 'mph';

  @override
  String get speedUnitKnots => 'knots';

  @override
  String get speedUnitKnotsAbbreviation => 'kt';

  @override
  String get courseLineSettings => 'Course Line';

  @override
  String get courseLineSegmentsCount => 'Segment Count';

  @override
  String get courseLineSegmentDuration => 'Segment Duration (seconds)';

  @override
  String get durationSuffix => ' s';

  @override
  String get speedDetailsTitle => 'Speed Details';

  @override
  String get iasAvailable => 'IAS Available';

  @override
  String get gpsSpeedAvailable => 'GPS Speed Available';

  @override
  String get gpsAccuracy => 'GPS Accuracy';

  @override
  String get horizontalAccuracy => 'Horizontal Accuracy';

  @override
  String get verticalAccuracy => 'Vertical Accuracy';

  @override
  String get satelliteCount => 'Satellite Count';

  @override
  String get gpsAltitude => 'GPS Altitude';

  @override
  String get valueYes => 'Yes';

  @override
  String get valueNo => 'No';

  @override
  String get valueNotAvailable => 'N/A';

  @override
  String get iasShortTitle => 'IAS';

  @override
  String get gsShortTitle => 'GS';

  @override
  String get indicatedAirSpeedShort => 'Indicated Airspeed (IAS)';

  @override
  String get groundSpeedShort => 'Ground Speed (GS)';

  @override
  String get speedSource => 'Speed Source';

  @override
  String get activeThreshold => 'Active Speed Threshold';

  @override
  String get gpsSourceInternal => 'Internal GPS (Phone)';

  @override
  String get gpsSourceDroneCan => 'DroneCAN (Receiver)';

  @override
  String get gpsNotificationTitle => 'Stork GPS Service';

  @override
  String get gpsNotificationText => 'Tracking location in background';

  @override
  String get locationAccess => 'Location access';

  @override
  String get backgroundLocation => 'Background location';

  @override
  String get backgroundLocationAllowAllTheTime => 'Allow all the time';

  @override
  String get privacyPolicyTitle => 'Privacy Policy';

  @override
  String get privacyPolicyBody =>
      'STORK collects and uses precise device location for navigation and Black Box flight recording, including in the background when the screen is locked or you switch apps. You can limit location access or revoke it in Android settings. This can interrupt navigation and recording.\n\nSTORK stores flight tracks, pilot and aircraft profiles, routes and settings on your device. Delete individual flights in Flight Records or clear app storage in Android settings to remove local app data. GPX files you export and copies you share remain outside the app. Delete those separately.\n\nOnline providers receive your IP address when you connect. If GPS is unavailable, STORK may use ipapi.co to estimate your location from your IP address. Flight weather sends coordinates to Open-Meteo for forecasts. Traffic services can receive the area you request. If you connect PureTrack, it processes your sign-in and traffic requests.\n\nIf you enable live position sharing, STORK sends your aircraft identifier and position to the Open Glider Network (OGN). Others may see and record your flight. OGN traffic can travel over unencrypted connections. Disable live sharing in aircraft settings to stop future transmissions.\n\nClearing local data does not delete copies held by recipients or providers. Their own privacy and retention policies apply. Contact them directly about deletion.\n\nFor privacy questions, contact the STORK maintainer through the profile at https://github.com/jobes. Do not post personal data or flight tracks in public issues.';

  @override
  String get locationAccessDisclosure =>
      'STORK collects and uses location data to enable navigation and Black Box flight recording, including in the background when the screen is locked or you switch apps. Black Box saves flight tracks on this device. You can export and share them as GPX files. If flight weather is enabled, STORK sends location-derived coordinates to Open-Meteo to request forecasts. If you enable live sharing, STORK sends your position and aircraft identifier to OGN.';

  @override
  String get locationAccessForegroundInstructions =>
      'You can allow location while using STORK. To review background location later, open Flight Records and select Background location.';

  @override
  String locationAccessBackgroundInstructions(String option) {
    return 'In Android settings, open Permissions, then Location, and select “$option” to allow background location. You can keep using STORK with location allowed only while using the app.';
  }

  @override
  String get locationAccessContinue => 'Continue';

  @override
  String get locationAccessOpenSettings => 'Open Android settings';

  @override
  String get locationAccessSettingsUnavailable =>
      'Could not open Android settings. Open STORK’s app info in Android settings to review its location permissions.';

  @override
  String get altitude => 'Altitude';

  @override
  String get altitudeSourceBaro => 'BARO (DroneCAN)';

  @override
  String get altitudeSourceGpsReceiver => 'GPS (DroneCAN)';

  @override
  String get altitudeSourceGpsPhone => 'GPS (Mobile)';

  @override
  String get altitudeSourceNone => 'N/A';

  @override
  String get altitudeUnitMeters => 'm';

  @override
  String get altitudeUnitSettings => 'Altitude Unit';

  @override
  String get altitudeUnitMetersMsl => 'm MSL';

  @override
  String get altitudeUnitFeetMsl => 'ft MSL';

  @override
  String get altitudeUnitMetersGnd => 'm AGL';

  @override
  String get altitudeUnitFeetGnd => 'ft AGL';

  @override
  String get heightUnitSettings => 'Height Unit (AGL)';

  @override
  String get altitudeDetailsTitle => 'Altitude Details';

  @override
  String get altitudeSource => 'Altitude Source';

  @override
  String get autoQnhLabel => 'Automatic QNH Calculation';

  @override
  String get currentQnhLabel => 'Current QNH';

  @override
  String get autoQnhHelpTooltip =>
      'QNH is automatically set at startup on the ground and will be adjusted from GPS during flight because atmospheric pressure changes with weather.';

  @override
  String get qnhSetting => 'QNH Setting';

  @override
  String get invalidQnhNumber => 'Invalid number';

  @override
  String qnhOutOfRange(String min, String max) {
    return 'Out of range ($min - $max)';
  }

  @override
  String get terrainElevation => 'Terrain Elevation';

  @override
  String get terrainUnderPosition => 'Terrain under position';

  @override
  String get airport => 'Airport';

  @override
  String get tune => 'TUNE';

  @override
  String get mainRunway => 'Main runway';

  @override
  String get airportLoadingDetails => 'Loading details...';

  @override
  String get airportFailedToLoad => 'Failed to load airport details.';

  @override
  String airportNameLabel(String name) {
    return 'Name: $name';
  }

  @override
  String airportIcao(String icao) {
    return 'ICAO: $icao';
  }

  @override
  String get airportElevation => 'Elevation';

  @override
  String get airportFrequencies => 'Frequencies';

  @override
  String get airportRunways => 'Runways';

  @override
  String get airportPpr => 'PPR';

  @override
  String get airportPrivate => 'Private';

  @override
  String get airportSkydiveActivity => 'Skydive';

  @override
  String get airportWinchOnly => 'Winch';

  @override
  String airportRunwayDimension(String length, String width, String unit) {
    return '${length}x$width $unit';
  }

  @override
  String get airportSurface => 'Surface';

  @override
  String get airportTypeLabel => 'Type';

  @override
  String get airportViewOnOpenAip => 'View on openAIP';

  @override
  String get airportTypeAirport => 'Airport';

  @override
  String get airportTypeGliderSite => 'Glider Site';

  @override
  String get airportTypeAirfieldCivil => 'Airfield Civil';

  @override
  String get airportTypeInternationalAirport => 'International Airport';

  @override
  String get airportTypeHeliportMilitary => 'Heliport Military';

  @override
  String get airportTypeMilitaryAerodrome => 'Military Aerodrome';

  @override
  String get airportTypeUltralightFlyingSite => 'Ultralight Flying Site';

  @override
  String get airportTypeHeliportCivil => 'Heliport Civil';

  @override
  String get airportTypeAerodromeClosed => 'Aerodrome Closed';

  @override
  String get airportTypeIfr => 'IFR';

  @override
  String get airportTypeAirfieldWater => 'Airfield Water';

  @override
  String get airportTypeLandingStrip => 'Landing Strip';

  @override
  String get airportTypeAgriculturalLandingStrip =>
      'Agricultural Landing Strip';

  @override
  String get airportTypeAltiport => 'Altiport';

  @override
  String airportTypeUnknown(String type) {
    return 'Unknown ($type)';
  }

  @override
  String get frequencyTypeApproach => 'Approach';

  @override
  String get frequencyTypeApron => 'Apron';

  @override
  String get frequencyTypeArrival => 'Arrival';

  @override
  String get frequencyTypeCenter => 'Center';

  @override
  String get frequencyTypeCtaf => 'CTAF';

  @override
  String get frequencyTypeDelivery => 'Delivery';

  @override
  String get frequencyTypeDeparture => 'Departure';

  @override
  String get frequencyTypeFis => 'FIS';

  @override
  String get frequencyTypeGliding => 'Gliding';

  @override
  String get frequencyTypeGround => 'Ground';

  @override
  String get frequencyTypeInfo => 'Info';

  @override
  String get frequencyTypeMulticom => 'Multicom';

  @override
  String get frequencyTypeUnicom => 'Unicom';

  @override
  String get frequencyTypeRadar => 'Radar';

  @override
  String get frequencyTypeTower => 'Tower';

  @override
  String get frequencyTypeAtis => 'ATIS';

  @override
  String get frequencyTypeRadio => 'Radio';

  @override
  String get frequencyTypeOther => 'Other';

  @override
  String get frequencyTypeAirmet => 'AIRMET';

  @override
  String get frequencyTypeAwos => 'AWOS';

  @override
  String get frequencyTypeLights => 'Lights';

  @override
  String get frequencyTypeVolmet => 'VOLMET';

  @override
  String frequencyTypeUnknown(String type) {
    return 'Unknown ($type)';
  }

  @override
  String get surfaceAsphalt => 'Asphalt';

  @override
  String get surfaceConcrete => 'Concrete';

  @override
  String get surfaceGrass => 'Grass';

  @override
  String get surfaceSand => 'Sand';

  @override
  String get surfaceWater => 'Water';

  @override
  String get surfaceBituminousTar => 'Bituminous Tar';

  @override
  String get surfaceBrick => 'Brick';

  @override
  String get surfaceMacadam => 'Macadam';

  @override
  String get surfaceStone => 'Stone';

  @override
  String get surfaceCoral => 'Coral';

  @override
  String get surfaceClay => 'Clay';

  @override
  String get surfaceLaterite => 'Laterite';

  @override
  String get surfaceGravel => 'Gravel';

  @override
  String get surfaceEarth => 'Earth';

  @override
  String get surfaceIce => 'Ice';

  @override
  String get surfaceSnow => 'Snow';

  @override
  String get surfaceProtectiveLaminate => 'Protective Laminate';

  @override
  String get surfaceMetal => 'Metal';

  @override
  String get surfaceLandingMat => 'Landing Mat';

  @override
  String get surfaceUnknown => 'Unknown';

  @override
  String get surfaceWood => 'Wood';

  @override
  String surfaceUnknownType(String type) {
    return 'Unknown ($type)';
  }

  @override
  String get airspace => 'Airspace';

  @override
  String get airspacesTitle => 'Airspaces';

  @override
  String get airspaceClass => 'Class';

  @override
  String get airspaceType => 'Type';

  @override
  String get airspaceLimits => 'Limits';

  @override
  String get airspaceLimitLower => 'Lower Limit';

  @override
  String get airspaceLimitUpper => 'Upper Limit';

  @override
  String get airspaceActivity => 'Activity';

  @override
  String get airspaceFrequencies => 'Frequencies';

  @override
  String get airspaceViewOnOpenAip => 'View on openAIP';

  @override
  String get airspacesLoadingDetails => 'Loading airspace details...';

  @override
  String get airspacesFailedToLoad => 'Failed to load airspace details.';

  @override
  String get airspacesAtLocation => 'Airspaces at this location';

  @override
  String get airspaceFlagByNotam => 'BY NOTAM';

  @override
  String get airspaceFlagOnRequest => 'ON REQUEST';

  @override
  String get airspaceFlagOnDemand => 'ON DEMAND';

  @override
  String get airspaceClassA => 'Class A';

  @override
  String get airspaceClassB => 'Class B';

  @override
  String get airspaceClassC => 'Class C';

  @override
  String get airspaceClassD => 'Class D';

  @override
  String get airspaceClassE => 'Class E';

  @override
  String get airspaceClassF => 'Class F';

  @override
  String get airspaceClassG => 'Class G';

  @override
  String get airspaceClassUnclassified => 'Unclassified / SUA';

  @override
  String get airspaceClassUnknown => 'Unknown class';

  @override
  String get airspaceTypeOther => 'Other';

  @override
  String get airspaceTypeRestricted => 'Restricted';

  @override
  String get airspaceTypeDanger => 'Danger';

  @override
  String get airspaceTypeProhibited => 'Prohibited';

  @override
  String get airspaceTypeCtr => 'CTR';

  @override
  String get airspaceTypeTmz => 'TMZ';

  @override
  String get airspaceTypeRmz => 'RMZ';

  @override
  String get airspaceTypeTma => 'TMA';

  @override
  String get airspaceTypeTra => 'TRA';

  @override
  String get airspaceTypeTsa => 'TSA';

  @override
  String get airspaceTypeFir => 'FIR';

  @override
  String get airspaceTypeUir => 'UIR';

  @override
  String get airspaceTypeAdiz => 'ADIZ';

  @override
  String get airspaceTypeAtz => 'ATZ';

  @override
  String get airspaceTypeMatz => 'MATZ';

  @override
  String get airspaceTypeAirway => 'Airway';

  @override
  String get airspaceTypeMtr => 'MTR';

  @override
  String get airspaceTypeAlert => 'Alert Area';

  @override
  String get airspaceTypeWarning => 'Warning Area';

  @override
  String get airspaceTypeProtected => 'Protected Area';

  @override
  String get airspaceTypeHtz => 'HTZ';

  @override
  String get airspaceTypeGliding => 'Gliding Sector';

  @override
  String get airspaceTypeTrp => 'TRP';

  @override
  String get airspaceTypeTiz => 'TIZ';

  @override
  String get airspaceTypeTia => 'TIA';

  @override
  String get airspaceTypeMta => 'MTA';

  @override
  String get airspaceTypeCta => 'CTA';

  @override
  String get airspaceTypeAcc => 'ACC Sector';

  @override
  String get airspaceTypeSport => 'Sport / Recreational Activity';

  @override
  String get airspaceTypeLowOverflight => 'Low Altitude Restriction';

  @override
  String get airspaceTypeMrt => 'MRT';

  @override
  String get airspaceTypeTfr => 'TFR';

  @override
  String get airspaceTypeVfr => 'VFR Sector';

  @override
  String get airspaceTypeFis => 'FIS Sector';

  @override
  String get airspaceTypeLta => 'LTA';

  @override
  String get airspaceTypeUta => 'UTA';

  @override
  String get airspaceTypeMctr => 'MCTR';

  @override
  String get airspaceTypeUnknown => 'Unknown';

  @override
  String get airspaceActivityNone => 'None';

  @override
  String get airspaceActivityParachuting => 'Parachuting';

  @override
  String get airspaceActivityAerobatics => 'Aerobatics';

  @override
  String get airspaceActivityAeroclub => 'Aeroclub';

  @override
  String get airspaceActivityUlm => 'ULM';

  @override
  String get airspaceActivityGliding => 'Gliding';

  @override
  String get airspaceActivityUnknown => 'Unknown';

  @override
  String get airspaceActivityStatusActive => 'Active';

  @override
  String get airspaceActivityStatusInactive => 'Inactive';

  @override
  String get airspaceActivityStatusUnknown => 'Activity Unknown';

  @override
  String get airspaceActivityTimeWindow => 'Validity';

  @override
  String get flightTime => 'Flight Time';

  @override
  String get flightDetailsTitle => 'Flight Details';

  @override
  String get flightDuration => 'Flight Duration';

  @override
  String get flightDistance => 'Flight Distance';

  @override
  String get flightStartTime => 'Flight Start Time';

  @override
  String get navigation => 'Navigation';

  @override
  String get navigateToPoint => 'Navigate to point';

  @override
  String get addPointToNavigation => 'Add point to navigation';

  @override
  String get aircraftCruiseSpeed => 'Cruising speed';

  @override
  String get groundSpeed => 'Ground speed';

  @override
  String get navigationRequiresLocation =>
      'Navigation requires current location.';

  @override
  String get noNavigationPoints =>
      'No navigation points. Tap on the map to add points.';

  @override
  String get leg => 'Leg';

  @override
  String get total => 'Total';

  @override
  String get navigationActive => 'Active';

  @override
  String get navigationStopped => 'Stopped';

  @override
  String get startNavigation => 'Start';

  @override
  String get stopNavigation => 'Stop';

  @override
  String get clearNavigation => 'Clear route';

  @override
  String get clearNavigationConfirm =>
      'Are you sure you want to clear the navigation route?';

  @override
  String get navigationDetailsTitle => 'Navigation Details';

  @override
  String get weatherInWindy => 'Weather in Windy';

  @override
  String get nearestPoint => 'Nearest Point';

  @override
  String get destinationPoint => 'Destination';

  @override
  String get waypointsList => 'Waypoints List';

  @override
  String get placeholderDash => '---';

  @override
  String get minutesAbbrev => 'min';

  @override
  String get etaLabel => 'ETA';

  @override
  String get undo => 'Undo';

  @override
  String get navigationEmptyTitle => 'No route yet';

  @override
  String get navigationEmptyStepMap => 'Open the map with the back arrow.';

  @override
  String get navigationEmptyStepTap => 'Tap an airport, town or favourite.';

  @override
  String get navigationEmptyStepAdd => 'Choose \"Add point to navigation\".';

  @override
  String get navigationEmptyTip => 'Waypoints can be reordered later.';

  @override
  String get navigationAddFromFavourites => 'Add from favourites';

  @override
  String get navigationWaitingForLocation => 'Waiting for GPS fix…';

  @override
  String get navigationWaitingForLocationHint =>
      'Navigation starts automatically once your position is known. Allow location access in system settings if needed.';

  @override
  String get navigationNextWaypoint => 'NEXT';

  @override
  String get navigationDestination => 'DEST';

  @override
  String get navigationWaypointDetails => 'Point details';

  @override
  String get navigationRemoveWaypoint => 'Remove point';

  @override
  String get navigationWaypointActions => 'Waypoint actions';

  @override
  String get navigationRouteActions => 'Route actions';

  @override
  String navigationWaypointRemoved(String name) {
    return 'Removed $name.';
  }

  @override
  String get navigationWaypointRemovalFailed =>
      'Could not remove the waypoint. Please try again.';

  @override
  String routeWeatherWarnings(int count) {
    return 'Weather warnings on the route ($count)';
  }

  @override
  String get routeWeatherDestinationWind => 'Wind at destination';

  @override
  String get departureTimeTitle => 'Departure time';

  @override
  String get departureToday => 'Today';

  @override
  String get departureNowPreset => 'Now';

  @override
  String get departureIn30Min => '+30 min';

  @override
  String get departureIn1Hour => '+1 h';

  @override
  String departureForecastEta(String eta) {
    return 'Destination ETA: $eta';
  }

  @override
  String get departureOutOfRange => 'Pick a time within the next four days.';

  @override
  String get departureLocalUtcHint =>
      'Departure uses local time. Route times are shown in UTC.';

  @override
  String get departureSet => 'Set departure';

  @override
  String get departureInvalidTime => 'Enter a time as HH:mm.';

  @override
  String get departureShiftEarlier => 'Earlier';

  @override
  String get departureShiftLater => 'Later';

  @override
  String get altitudeDefaultOption => 'Default';

  @override
  String get altitudeCustomOption => 'Custom';

  @override
  String altitudeAircraftDefault(String value) {
    return 'Aircraft default $value ft';
  }

  @override
  String get altitudeSetAction => 'Set altitude';

  @override
  String altitudeChipValue(String value) {
    return '$value ft';
  }

  @override
  String altitudeDefaultChip(String value) {
    return 'Default · $value ft';
  }

  @override
  String altitudeWindPreview(String value) {
    return 'Wind at ETA: $value';
  }

  @override
  String get altitudeDecrease => 'Lower altitude';

  @override
  String get altitudeIncrease => 'Raise altitude';

  @override
  String get flightRecords => 'Flight Records';

  @override
  String get flightRecordsTitle => 'Flight Records';

  @override
  String get flightName => 'Flight Name';

  @override
  String get pilotId => 'Pilot ID';

  @override
  String get airplaneId => 'Aircraft ID';

  @override
  String get editFlight => 'Edit Flight';

  @override
  String get shareGpx => 'Share GPX';

  @override
  String get downloadGpx => 'Download GPX';

  @override
  String get flightRecordsEmpty => 'No flight records found';

  @override
  String get flightDate => 'Date';

  @override
  String get startTime => 'Start Time';

  @override
  String get endTime => 'End Time';

  @override
  String get save => 'Save';

  @override
  String get shareError => 'Failed to share GPX file';

  @override
  String get shareSuccess => 'GPX file shared successfully';

  @override
  String get maxAltitudeLabel => 'Max altitude';

  @override
  String get totalAscentLabel => 'Total ascent';

  @override
  String get totalDescentLabel => 'Total descent';

  @override
  String get avgAltitudeLabel => 'Average altitude';

  @override
  String get maxSpeedLabel => 'Max speed';

  @override
  String get avgSpeedLabel => 'Average speed';

  @override
  String get flownDistanceLabel => 'Flown distance';

  @override
  String get maxDistanceTakeoffLabel => 'Max distance from takeoff';

  @override
  String get avgRpmLabel => 'Average engine RPM';

  @override
  String get failedToAddNavigationPoint => 'Failed to add navigation point';

  @override
  String get pleaseEnterName => 'Please enter a name';

  @override
  String get addToFavorites => 'Add to favourites';

  @override
  String get favoritesTitle => 'Favourites';

  @override
  String get favoritePointTitle => 'New favourite point';

  @override
  String get favoriteIconLabel => 'Icon';

  @override
  String get favoriteNameLabel => 'Name';

  @override
  String get favoriteNameHint => 'e.g. Home airfield';

  @override
  String get favoriteDescriptionLabel => 'Description';

  @override
  String get favoriteDescriptionHint => 'Add a description…';

  @override
  String get favoriteFormattingHelp =>
      'Select text and use the toolbar for **bold** and *italic*, or type the markers manually.';

  @override
  String get favoriteFormatBold => 'Bold';

  @override
  String get favoriteFormatItalic => 'Italic';

  @override
  String get favoriteSaved => 'Favourite point saved';

  @override
  String get favoriteFailedToSave => 'Failed to save favourite point';

  @override
  String get favoriteDetailsTitle => 'Favourite point';

  @override
  String get favoriteDescriptionEmpty => 'No description';

  @override
  String get favoriteEditTitle => 'Edit favourite point';

  @override
  String get favoriteFailedToLoad => 'Failed to load favourite points';

  @override
  String get favoritesEmptyTitle => 'No favourite points yet';

  @override
  String get favoritesEmptyHint =>
      'Save points from the map to manage them here.';

  @override
  String get showOnMap => 'Show on map';

  @override
  String get favoriteAddedToNavigation => 'Added to navigation';

  @override
  String favoriteDeleteConfirm(String name) {
    return 'Delete favourite point \"$name\"?';
  }

  @override
  String get edit => 'Edit';

  @override
  String deleteFlightConfirmation(String name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String get noTelemetryRecords =>
      'No telemetry records found for this flight.';

  @override
  String get durationHoursSuffix => 'h';

  @override
  String get durationMinutesSuffix => 'm';

  @override
  String get durationSecondsSuffix => 's';

  @override
  String get flightRecordsLoadError => 'Failed to load flight records';

  @override
  String get dronecanInstruments => 'DroneCAN instruments';

  @override
  String get dronecanRefresh => 'Refresh node information';

  @override
  String get dronecanRefreshNoNodes => 'No DroneCAN node to refresh';

  @override
  String dronecanRefreshSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nodes',
      one: '1 node',
    );
    return 'Node information refreshed for $_temp0';
  }

  @override
  String dronecanRefreshPartial(int answered, int requested) {
    return 'Only $answered of $requested nodes answered';
  }

  @override
  String get dronecanRefreshFailed => 'Failed to refresh node information';

  @override
  String get dronecanInstrumentsEmpty => 'No DroneCAN devices detected';

  @override
  String get dronecanInstrumentsDisconnected =>
      'Not connected to a DroneCAN gateway';

  @override
  String get dronecanInstrumentsLoadError => 'Failed to load DroneCAN devices';

  @override
  String get dronecanNodeId => 'Node ID';

  @override
  String get dronecanNodeName => 'Name';

  @override
  String get dronecanUniqueId => 'Unique ID';

  @override
  String get dronecanHealth => 'Health';

  @override
  String get dronecanMode => 'Mode';

  @override
  String get dronecanUptime => 'Uptime';

  @override
  String get dronecanLastSeen => 'Last seen';

  @override
  String get dronecanHealthOk => 'OK';

  @override
  String get dronecanHealthWarning => 'Warning';

  @override
  String get dronecanHealthError => 'Error';

  @override
  String get dronecanHealthCritical => 'Critical';

  @override
  String get dronecanModeOperational => 'Operational';

  @override
  String get dronecanModeInitialization => 'Initialization';

  @override
  String get dronecanModeMaintenance => 'Maintenance';

  @override
  String get dronecanModeSoftwareUpdate => 'Software update';

  @override
  String get dronecanModeOffline => 'Offline';

  @override
  String get dronecanNodeDetailsTitle => 'DroneCAN node';

  @override
  String get dronecanSoftwareVersion => 'Software version';

  @override
  String get dronecanVcsCommit => 'VCS commit';

  @override
  String get dronecanImageCrc => 'Image CRC';

  @override
  String get dronecanHardwareVersion => 'Hardware version';

  @override
  String get dronecanCertificateOfAuthenticity => 'Certificate of authenticity';

  @override
  String get dronecanDetailsUnavailable => 'Details are not available yet.';

  @override
  String get dronecanVendorStatusCode => 'Vendor status code';

  @override
  String get dronecanActionRestart => 'Restart';

  @override
  String get dronecanActionTransportStats => 'Transport stats';

  @override
  String get dronecanActionUpdateFirmware => 'Update firmware';

  @override
  String get dronecanActionConfiguration => 'Configuration';

  @override
  String get dronecanRestartConfirmTitle => 'Restart node';

  @override
  String dronecanRestartConfirmMessage(String name, int id) {
    return 'Node \"$name\" (ID $id) will restart immediately.';
  }

  @override
  String get dronecanRestartConfirmAction => 'Restart anyway';

  @override
  String get dronecanRestartRiskUnavailable =>
      'The node stops sending data for several seconds and everything it provides is unavailable meanwhile.';

  @override
  String get dronecanRestartRiskUnsavedConfig =>
      'Any unsaved node configuration will be lost.';

  @override
  String get dronecanRestartRiskInFlight =>
      'Never restart a node in flight. It can take away instruments you rely on.';

  @override
  String get dronecanRestartRiskOffline =>
      'If the restart fails, the node may stay offline until the CAN bus is power-cycled.';

  @override
  String get dronecanRestartSuccess => 'Restart command accepted';

  @override
  String get dronecanRestartRejected => 'Node rejected the restart';

  @override
  String get dronecanRequestFailed =>
      'Request failed. Check the DroneCAN connection.';

  @override
  String dronecanTransportStatsTitle(int nodeId) {
    return 'Transport statistics · $nodeId';
  }

  @override
  String get dronecanStatsAutoRefreshHint =>
      'Updates every second; the value in brackets is the change since the previous reading.';

  @override
  String get dronecanTransfersTx => 'Transfers TX';

  @override
  String get dronecanTransfersRx => 'Transfers RX';

  @override
  String get dronecanTransferErrors => 'Transfer errors';

  @override
  String get dronecanCanInterfaces => 'CAN interfaces';

  @override
  String get dronecanFramesTx => 'Frames TX';

  @override
  String get dronecanFramesRx => 'Frames RX';

  @override
  String get dronecanErrors => 'Errors';

  @override
  String get dronecanNoInterfaceStats =>
      'No CAN interface statistics reported.';

  @override
  String dronecanCanInterfaceLabel(int index) {
    return 'Interface $index';
  }

  @override
  String get dronecanFirmwareUpdateTitle => 'Firmware update';

  @override
  String get dronecanFirmwareUpdateHint =>
      'Select a DroneCAN firmware image (.bin). The node pulls it over the CAN bus.';

  @override
  String get dronecanFirmwareUpdateChooseFile => 'Choose file';

  @override
  String get dronecanFirmwareUpdateChangeFile => 'Change file';

  @override
  String get dronecanFirmwareUpdateNoFile => 'No firmware file selected';

  @override
  String get dronecanFirmwareUpdateUpload => 'Upload firmware';

  @override
  String get dronecanFirmwareUpdatePreparing =>
      'Waiting for the node to request the image…';

  @override
  String get dronecanFirmwareUpdateUploading => 'Uploading firmware…';

  @override
  String dronecanFirmwareUpdateProgress(
    int percent,
    String transferred,
    String total,
  ) {
    return '$percent % ($transferred of $total)';
  }

  @override
  String get dronecanFirmwareUpdateCompleted =>
      'Firmware uploaded. The node verifies the image and restarts with the new version.';

  @override
  String get dronecanFirmwareUpdateFailed => 'The firmware update failed.';

  @override
  String dronecanFirmwareUpdateRejected(int code) {
    return 'The node refused the update (error $code).';
  }

  @override
  String dronecanFirmwareUpdateRejectedWithMessage(String message) {
    return 'The node refused the update: $message';
  }

  @override
  String get dronecanFirmwareUpdateTimeout =>
      'The node stopped requesting firmware data.';

  @override
  String get dronecanFirmwareUpdateEmptyFile => 'The selected file is empty.';

  @override
  String get dronecanFirmwareUpdateReadFailed =>
      'The selected file could not be read.';

  @override
  String get dronecanFirmwareUpdateNotSupported =>
      'Firmware update is not supported on this platform.';

  @override
  String get dronecanFirmwareUpdateRiskInFlight =>
      'Never update firmware in flight. The node is unavailable while it updates.';

  @override
  String get dronecanFirmwareUpdateRiskPower =>
      'Do not disconnect power or the CAN connection during the upload, the node could be left without usable firmware.';

  @override
  String get dronecanFirmwareUpdateRiskDataLoss =>
      'Updating firmware may erase files on the device. Back them up before updating.';

  @override
  String get dronecanFirmwareUpdateRiskRestart =>
      'The node restarts into its bootloader, then comes back with the new firmware.';

  @override
  String get dronecanFirmwareUpdateKeepOpen =>
      'Keep this dialog open until the upload finishes.';

  @override
  String dronecanNodeIdBadge(int id) {
    return 'ID $id';
  }

  @override
  String get dronecanConfigurationTitle => 'Configuration';

  @override
  String get dronecanConfigurationRefresh => 'Refresh';

  @override
  String get dronecanConfigurationStoreAll => 'Store all';

  @override
  String get dronecanConfigurationEraseAll => 'Erase all';

  @override
  String get dronecanConfigurationLoading => 'Reading parameters…';

  @override
  String get dronecanConfigurationModifiedHint =>
      'Values that differ from the default are highlighted.';

  @override
  String dronecanConfigurationParameterCount(int count) {
    return 'Parameters: $count';
  }

  @override
  String get dronecanConfigurationEmpty => 'The node reported no parameters.';

  @override
  String get dronecanConfigurationLoadFailed =>
      'Reading the parameters failed.';

  @override
  String get dronecanParameterColumnId => 'ID';

  @override
  String get dronecanParameterColumnName => 'Name';

  @override
  String get dronecanParameterColumnType => 'Type';

  @override
  String get dronecanParameterColumnValue => 'Value';

  @override
  String get dronecanParameterEditTooltip => 'Edit value';

  @override
  String get dronecanParameterTypeInteger => 'Integer';

  @override
  String get dronecanParameterTypeReal => 'Real';

  @override
  String get dronecanParameterTypeBoolean => 'Boolean';

  @override
  String get dronecanParameterTypeString => 'String';

  @override
  String get dronecanParameterTypeEmpty => 'Empty';

  @override
  String get dronecanParameterValueTrue => 'true';

  @override
  String get dronecanParameterValueFalse => 'false';

  @override
  String dronecanParameterDefaultValue(String value) {
    return 'default $value';
  }

  @override
  String get dronecanParameterEditTitle => 'Edit parameter';

  @override
  String get dronecanParameterTypeLabel => 'Type';

  @override
  String get dronecanParameterValueLabel => 'Value';

  @override
  String get dronecanParameterMinLabel => 'Min';

  @override
  String get dronecanParameterMaxLabel => 'Max';

  @override
  String get dronecanParameterDefaultLabel => 'Default';

  @override
  String get dronecanParameterInvalidInteger => 'Enter a whole number.';

  @override
  String get dronecanParameterInvalidNumber => 'Enter a valid number.';

  @override
  String dronecanParameterOutOfRange(String min, String max) {
    return 'Value must be between $min and $max.';
  }

  @override
  String dronecanParameterBelowMin(String min) {
    return 'Value must be at least $min.';
  }

  @override
  String dronecanParameterAboveMax(String max) {
    return 'Value must be at most $max.';
  }

  @override
  String dronecanParameterStringTooLong(int max) {
    return 'The text is too long (max $max characters).';
  }

  @override
  String dronecanParameterSetSuccess(String name) {
    return 'Parameter $name updated';
  }

  @override
  String dronecanParameterSetFailed(String name) {
    return 'Parameter $name could not be updated';
  }

  @override
  String get dronecanConfigurationStoreSuccess =>
      'Configuration stored to the node';

  @override
  String get dronecanConfigurationStoreFailed =>
      'Storing the configuration failed';

  @override
  String get dronecanConfigurationEraseConfirmTitle => 'Erase configuration';

  @override
  String dronecanConfigurationEraseConfirmMessage(String name, int id) {
    return 'All parameters of \"$name\" (ID $id) return to their defaults. Unsaved changes are lost and the node may need a restart.';
  }

  @override
  String get dronecanConfigurationEraseConfirmAction => 'Erase';

  @override
  String get dronecanConfigurationEraseSuccess => 'Configuration erased';

  @override
  String get dronecanConfigurationEraseFailed =>
      'Erasing the configuration failed';

  @override
  String takeoffsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count takeoffs',
      one: '1 takeoff',
    );
    return '$_temp0';
  }

  @override
  String get flightNotes => 'Notes';

  @override
  String enterPilotPin(String name) {
    return 'Enter PIN code for pilot \"$name\":';
  }

  @override
  String get pinCode => 'PIN code';

  @override
  String get incorrectPin => 'Incorrect PIN code!';

  @override
  String get confirm => 'Confirm';

  @override
  String get selectPilotTitle => 'Select Pilot';

  @override
  String get deletePilotTitle => 'Delete Pilot';

  @override
  String deletePilotConfirm(String name) {
    return 'Are you sure you want to delete pilot \"$name\"? This action is irreversible and will delete all their settings.';
  }

  @override
  String get deletePilotPinPrompt => 'Delete Pilot';

  @override
  String pilotDeletedSnackbar(String name) {
    return 'Pilot \"$name\" has been deleted.';
  }

  @override
  String settingsUpdateFailed(String error) {
    return 'Failed to update settings: $error';
  }

  @override
  String get addAircraftTitle => 'Add Aircraft';

  @override
  String get aircraftNameLabel => 'Registration Mark / Name';

  @override
  String get aircraftNameRequired => 'Please enter aircraft name!';

  @override
  String get create => 'Create';

  @override
  String get switchAircraftTitle => 'Switch Aircraft';

  @override
  String get addNewAircraft => 'Add new aircraft';

  @override
  String get savedAircraftsSection => 'Saved Aircraft';

  @override
  String get noAircraftsCreated => 'No aircraft have been created yet.';

  @override
  String get deselectAircraft => 'Deselect Aircraft (Unknown)';

  @override
  String get errorPrefix => 'Failed to load data';

  @override
  String get aircraftSettingsTitle => 'Aircraft Settings';

  @override
  String get initialFlightHoursLabel => 'Initial Flight Hours';

  @override
  String get hoursExampleHint => 'e.g. 10.5';

  @override
  String get invalidFlightHours => 'Please enter valid flight hours!';

  @override
  String get initialHoursSaved => 'Initial flight hours saved.';

  @override
  String get initialFlightsLabel => 'Initial Flights';

  @override
  String get flightsExampleHint => 'e.g. 24';

  @override
  String get invalidFlights => 'Please enter valid number of flights!';

  @override
  String get initialFlightsSaved => 'Initial number of flights saved.';

  @override
  String get deleteAircraftButton => 'Delete Aircraft';

  @override
  String deleteAircraftConfirm(String name) {
    return 'Are you sure you want to delete aircraft \"$name\"?';
  }

  @override
  String aircraftDeletedSnackbar(String name) {
    return 'Aircraft \"$name\" has been deleted.';
  }

  @override
  String get close => 'Close';

  @override
  String get addPilotTitle => 'Add Pilot';

  @override
  String get pilotNameLabel => 'Pilot Name';

  @override
  String get pilotNameRequired => 'Please enter pilot name!';

  @override
  String get optionalPinLabel => 'Optional PIN code (digits only)';

  @override
  String get switchPilotTitle => 'Switch Pilot';

  @override
  String get addNewPilot => 'Add new pilot';

  @override
  String get savedProfilesSection => 'Saved Profiles';

  @override
  String get noPilotsCreated => 'No pilots have been created yet.';

  @override
  String get protectedByPin => 'Protected by PIN';

  @override
  String get noPin => 'No PIN';

  @override
  String get profileAndAircraftPageTitle => 'Profile & Aircraft';

  @override
  String get pilotUppercase => 'PILOT';

  @override
  String get aircraftUppercase => 'AIRCRAFT';

  @override
  String get accessSettingsTitle => 'Access Settings';

  @override
  String get noPilotSelected => 'No Pilot Selected';

  @override
  String get unknown => 'Unknown';

  @override
  String get notLoggedIn => 'Logged out';

  @override
  String get localProfile => 'Local';

  @override
  String hoursFlown(String hours) {
    return 'Hours flown: $hours';
  }

  @override
  String get noActivePilot => 'No Active Pilot';

  @override
  String get noActivePilotInstructions =>
      'To view flight statistics and configure settings, select an active pilot from the list above.';

  @override
  String get pilotFlightStats => 'Pilot Flight Statistics';

  @override
  String get aircraftFlightStats => 'Aircraft Flight Statistics';

  @override
  String get today => 'Today';

  @override
  String get thisWeek => 'This Week';

  @override
  String get thisMonth => 'This Month';

  @override
  String get thisYear => 'This Year';

  @override
  String get overall => 'Total';

  @override
  String get statsCalcError => 'Failed to calculate statistics';

  @override
  String get aircraftStatsCalcError =>
      'Failed to calculate aircraft statistics';

  @override
  String get pilotSettingsTitle => 'Pilot Settings';

  @override
  String get pinSecurityLabel => 'PIN Code Security';

  @override
  String get newPinHint => 'New PIN (empty to disable)';

  @override
  String get pilotPinUpdatedSnackbar => 'Pilot PIN code has been updated.';

  @override
  String get deselectPilot => 'Deselect Pilot';

  @override
  String hoursMinutesFormat(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get hoursMinutesFallback => '---h --m';

  @override
  String get errorLoadingSettings => 'Error loading settings';

  @override
  String get tempUnitCelsius => 'Celsius';

  @override
  String get tempUnitKelvin => 'Kelvin';

  @override
  String get tempUnitFahrenheit => 'Fahrenheit';

  @override
  String get temperatureUnitSettings => 'Temperature Unit';

  @override
  String get pressureUnitSettings => 'Pressure Unit';

  @override
  String get oilTemperature => 'Oil Temperature';

  @override
  String get oilTemperatureShort => 'Oil T.';

  @override
  String get oilTemperatureSettings => 'Oil Temperature';

  @override
  String get oilTempMaxRange => 'Maximum Oil Temperature Range';

  @override
  String get oilPressure => 'Oil Pressure';

  @override
  String get oilPressureShort => 'Oil P.';

  @override
  String get oilPressureSettings => 'Oil Pressure';

  @override
  String get oilPressureMaxRange => 'Maximum Oil Pressure Range';

  @override
  String get cylinderHeadTemperatureShort => 'CHT';

  @override
  String get chtTemperature => 'Cylinder Head Temperature (CHT)';

  @override
  String get chtTemperatureSettings => 'Cylinder Head Temperature (CHT)';

  @override
  String get chtMaxRange => 'Maximum Cylinder Head Temperature Range';

  @override
  String get egtTemperature => 'Exhaust Gas Temperature';

  @override
  String get egtTemperatureShort => 'EGT';

  @override
  String get egtTemperatureSettings => 'Exhaust Gas Temperature';

  @override
  String get egtMaxRange => 'Maximum Exhaust Gas Temperature Range';

  @override
  String get fuelTankStatus => 'Fuel';

  @override
  String get fuelTankStatusShort => 'Fuel';

  @override
  String get fuelTankStatusSettings => 'Fuel Tank';

  @override
  String get engineRpm => 'Engine RPM';

  @override
  String get engineRpmShort => 'RPM';

  @override
  String get rpmThresholds => 'Engine RPM Thresholds';

  @override
  String get rpmMaxRange => 'Maximum RPM slider range';

  @override
  String vhfRadioTitle(int instance) {
    return 'Radio COM$instance';
  }

  @override
  String get vhfRadioActive => 'ACTIVE';

  @override
  String get vhfRadioStandby => 'STANDBY';

  @override
  String get vhfRadioNoName => 'No name';

  @override
  String get vhfRadioSwapTooltip => 'Swap frequencies';

  @override
  String get vhfRadioNearbyFrequencies => 'Nearby frequencies';

  @override
  String get vhfRadioAdvancedManual => 'Advanced / Manual';

  @override
  String get vhfRadioNearbyAirports => 'Nearby airports';

  @override
  String get vhfRadioNoAirportsNearby => 'No airports nearby';

  @override
  String get vhfRadioFavourites => 'Favourites';

  @override
  String get vhfRadioManage => 'Manage';

  @override
  String get vhfRadioNoFavoriteFrequencies => 'No favourite frequencies';

  @override
  String get vhfRadioAirspaces => 'Airspaces';

  @override
  String get vhfRadioNoAirspacesNearby => 'No airspaces nearby';

  @override
  String get vhfRadioInside => 'inside';

  @override
  String get vhfRadioBackToList => 'Back to list';

  @override
  String get vhfRadioActiveFreqLabel => 'Active Frequency (MHz)';

  @override
  String get vhfRadioActiveNameLabel => 'Active station name';

  @override
  String get vhfRadioApply => 'Apply';

  @override
  String get vhfRadioStandbyFreqLabel => 'Standby Frequency (MHz)';

  @override
  String get vhfRadioStandbyNameLabel => 'Standby station name';

  @override
  String get vhfRadioDualWatch => 'Dual Watch';

  @override
  String get vhfRadioHideAudio => 'Hide audio settings';

  @override
  String get vhfRadioShowAudio => 'Show audio settings';

  @override
  String get vhfRadioVolume => 'Volume';

  @override
  String get vhfRadioSquelch => 'Squelch';

  @override
  String get vhfRadioVox => 'VOX Sensitivity';

  @override
  String get vhfRadioIntercom => 'Intercom Volume';

  @override
  String get vhfRadioMicrophonesGain => 'Microphones (Gain)';

  @override
  String vhfRadioMicrophoneN(int n) {
    return 'Microphone $n';
  }

  @override
  String get vhfRadioSaveChange => 'Save change';

  @override
  String get vhfRadioErrorActiveFreq =>
      'Active frequency must be a valid aviation frequency (118.000 – 136.995 MHz).';

  @override
  String get vhfRadioErrorStandbyFreq =>
      'Standby frequency must be a valid aviation frequency (118.000 – 136.995 MHz).';

  @override
  String vhfRadioErrorTimeout(String action) {
    return 'DroneCAN did not respond to $action (timeout 1 s).';
  }

  @override
  String vhfRadioErrorGeneric(String action, String error) {
    return 'Failed to $action: $error';
  }

  @override
  String vhfRadioErrorFlip(String error) {
    return 'Flip failed: $error';
  }

  @override
  String vhfRadioErrorInvalidFreq(String freq) {
    return 'Frequency $freq MHz is not valid.';
  }

  @override
  String vhfRadioDronecanError(int status) {
    return 'DroneCAN request error (status: $status)';
  }

  @override
  String get vhfRadioFreqOutOfBand =>
      'Frequency is outside aviation band (118.000 – 136.995 MHz).';

  @override
  String get manageFavoritesTitle => 'Manage Favourites';

  @override
  String get manageFavoritesAddNew => 'Add new frequency';

  @override
  String get manageFavoritesFreqLabel => 'Frequency (MHz)';

  @override
  String get manageFavoritesFreqHint => '118.000';

  @override
  String get manageFavoritesNameLabel => 'Station name';

  @override
  String get manageFavoritesNameHint => 'FIR Bratislava';

  @override
  String get manageFavoritesAddToList => 'Add to list';

  @override
  String get manageFavoritesListTitle => 'Favourites list (drag to reorder)';

  @override
  String get manageFavoritesEmpty => 'The list is empty.';

  @override
  String get manageFavoritesInvalidFreq =>
      'Invalid aviation frequency (118.000 - 136.975 MHz).';

  @override
  String get manageFavoritesNameRequired => 'Name must not be empty.';

  @override
  String manageFavoritesLoadError(String error) {
    return 'Error loading favourites: $error';
  }

  @override
  String get radioNotConnected => 'Radio is not connected';

  @override
  String get radioSetAsActive => 'Set as ACTIVE';

  @override
  String get radioSetAsStandby => 'Set as STANDBY';

  @override
  String radioSetFreqError(String error) {
    return 'Error setting frequency: $error';
  }

  @override
  String get varioTitle => 'Vario';

  @override
  String get varioDetailsTitle => 'Vario Details';

  @override
  String get varioUnitMs => 'm/s';

  @override
  String get varioSourceBaro => 'BARO (Pressure)';

  @override
  String get varioSourceGps => 'GPS';

  @override
  String get varioSourceNone => 'N/A';

  @override
  String get varioCurrentValue => 'Vertical Speed';

  @override
  String get varioSourceLabel => 'Source';

  @override
  String get varioAirPressure => 'Air Pressure';

  @override
  String get varioQnhUsed => 'QNH used';

  @override
  String get varioLastUpdate => 'Last Update';

  @override
  String get ognSettingsSection => 'OGN Configuration';

  @override
  String get sendLivePosition => 'Send Live Position';

  @override
  String get sendLivePositionDesc => 'Send live tracking data to OGN servers';

  @override
  String get ognDeviceIdLabel => 'OGN Device ID';

  @override
  String get ognDeviceIdHint => 'Enter 6-char OGN ID';

  @override
  String get ognGuideTitle => 'How to get an OGN ID:';

  @override
  String get ognGuideStep1 => '1. Visit the free database ddb.glidernet.org.';

  @override
  String get ognGuideStep2 =>
      '2. Register your aircraft (choose device type: OGN Tracker / Lyntia / School, or link to your FLARM/ICAO code).';

  @override
  String get ognGuideStep3 =>
      '3. The system will generate a unique 6-character device ID (e.g. ICA74F), which you enter in this app. From then on, other pilots and rescue services will see you.';

  @override
  String get trafficTitle => 'Traffic';

  @override
  String get aircraftCountLabel => 'Aircraft count';

  @override
  String get callsignRegistrationLabel => 'Callsign / Registration';

  @override
  String get absoluteAltitudeLabel => 'Absolute Altitude (AMSL)';

  @override
  String get relativeAltitudeLabel => 'Relative Altitude';

  @override
  String get groundSpeedLabel => 'Ground Speed';

  @override
  String get verticalSpeedLabel => 'Vertical Speed (Vario)';

  @override
  String get distanceFromUsLabel => 'Distance from our position';

  @override
  String get gliderType => 'Glider';

  @override
  String get towPlaneType => 'Tow Plane';

  @override
  String get helicopterType => 'Helicopter';

  @override
  String get skydiverType => 'Skydiver';

  @override
  String get dropPlaneType => 'Drop Plane';

  @override
  String get hangGliderType => 'Hang Glider';

  @override
  String get paragliderType => 'Paraglider';

  @override
  String get poweredAircraftType => 'Powered Aircraft';

  @override
  String get jetType => 'Jet';

  @override
  String get balloonType => 'Balloon';

  @override
  String get airshipType => 'Airship';

  @override
  String get uavType => 'UAV / Drone';

  @override
  String get ultralightType => 'Ultralight';

  @override
  String get gaType => 'GA';

  @override
  String get otherType => 'Other';

  @override
  String get aircraftTypeLabel => 'Aircraft Type';

  @override
  String get invalidOgnId => 'Invalid OGN ID. Must be 6 characters.';

  @override
  String get anonymousAircraft => 'Anonymous aircraft';

  @override
  String get anonymousTrafficDesc =>
      'This aircraft has disabled public tracking. Telemetry is visible for safety reasons, but identification is anonymous.';

  @override
  String get lastSeenLabel => 'Last Seen';

  @override
  String get trafficSettings => 'Traffic Settings';

  @override
  String get enableHorizontalDistanceFilter => 'Filter by horizontal distance';

  @override
  String get trafficMaxHorizontalDistance => 'Max. horizontal distance';

  @override
  String get enableVerticalDistanceFilter => 'Filter by vertical distance';

  @override
  String get trafficMaxVerticalDistance => 'Max. vertical distance';

  @override
  String get trafficNoDataAvailable => 'No traffic data available.';

  @override
  String trafficMaxHorizontalDistanceSummary(String km) {
    return '$km km';
  }

  @override
  String get enableCas => 'Collision Avoidance System (CAS)';

  @override
  String get casEnabledDesc =>
      'Predict 3D trajectories and warn about potential collisions';

  @override
  String get casLookaheadTime => 'Lookahead Time';

  @override
  String get casHorizontalThreshold => 'Horizontal Warning Distance';

  @override
  String get casVerticalThreshold => 'Vertical Warning Distance';

  @override
  String get sameAltLabel => 'SAME ALT';

  @override
  String aboveAltLabel(String alt) {
    return '+$alt ABOVE';
  }

  @override
  String belowAltLabel(String alt) {
    return '-$alt BELOW';
  }

  @override
  String get collisionWarningLabel => 'COLLISION';

  @override
  String get collisionMinSeparation => 'Min. separation';

  @override
  String get collisionTimeToClosest => 'Time to closest';

  @override
  String get collisionAltitudeDifference => 'Altitude diff. now';

  @override
  String get pureTrackTitle => 'PureTrack Account';

  @override
  String get pureTrackDescription =>
      'Secondary live aircraft tracking data feed';

  @override
  String get pureTrackUsername => 'Username / Email';

  @override
  String get pureTrackPassword => 'Password';

  @override
  String get pureTrackLogin => 'Log In';

  @override
  String get pureTrackLogout => 'Log Out';

  @override
  String get pureTrackStatusConnected => 'Connected';

  @override
  String get pureTrackStatusDisconnected => 'Disconnected';

  @override
  String get pureTrackStatusAuthenticating => 'Authenticating...';

  @override
  String get pureTrackStatusTokenInvalid =>
      'Session Expired (Re-authentication required)';

  @override
  String get pureTrackStatusError => 'Authentication Error';

  @override
  String get pureTrackSessionExpiredBanner =>
      'PureTrack session expired. Tap to re-authenticate.';

  @override
  String get trafficSourceLabel => 'Data Source';

  @override
  String get trafficSourceOgn => 'OGN';

  @override
  String get trafficSourcePureTrack => 'PureTrack';

  @override
  String get trafficSourceGdl90 => 'GDL90';

  @override
  String get gdl90SettingsTitle => 'GDL90 / SafeSky Receiver';

  @override
  String get gdl90EnableTitle => 'Enable GDL90 Receiver';

  @override
  String get gdl90EnableDesc =>
      'Receive local GDL90 traffic over UDP (SafeSky, Stratux, SkyEcho 2, etc.)';

  @override
  String get gdl90BindIpTitle => 'Bind IP Address';

  @override
  String get gdl90PortTitle => 'UDP Port';

  @override
  String get gdl90TargetExpiryTitle => 'Target Expiry Timeout';

  @override
  String get gdl90StatusTitle => 'Receiver Status';

  @override
  String get gdl90StatusActive => 'Active';

  @override
  String get gdl90StatusInactive => 'Inactive (No signal)';

  @override
  String get ognEnableTitle => 'Enable OGN';

  @override
  String get ognEnableDesc =>
      'Receive and transmit traffic via Open Glider Network';

  @override
  String get pureTrackEnableTitle => 'Enable PureTrack';

  @override
  String get pureTrackEnableDesc => 'Receive traffic via PureTrack';

  @override
  String get hideAircraft => 'Hide';

  @override
  String get hiddenAircraftSection => 'Hidden Aircraft';

  @override
  String get noHiddenAircraft => 'No hidden aircraft.';

  @override
  String hiddenAircraftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hidden aircraft',
      one: '1 hidden aircraft',
    );
    return '$_temp0';
  }

  @override
  String get unhideAircraft => 'Unhide';

  @override
  String get clearAllHiddenAircraft => 'Clear all hidden';

  @override
  String get settingsMapAppearance => 'Map appearance';

  @override
  String get settingsMapZoom => 'Map zoom and tilt';

  @override
  String get settingsMapWeather => 'Weather';

  @override
  String get settingsWidgetSettings => 'Widget settings';

  @override
  String get settingsWidgetLayout => 'Widget layout';

  @override
  String get settingsResetLayoutConfirm =>
      'Reset the saved widget positions for the current layout? This cannot be undone.';

  @override
  String get settingsConnection => 'Gateway connection';

  @override
  String get settingsFlightMeasurements => 'Units and measurements';

  @override
  String get settingsFlightLimits => 'Flight and engine limits';

  @override
  String get settingsTrafficFilters => 'Traffic filters';

  @override
  String get settingsCollisionAvoidance => 'Collision avoidance';

  @override
  String get settingsTrafficSources => 'Traffic data sources';

  @override
  String get radarPlay => 'Play precipitation history';

  @override
  String get radarPreparing => 'Loading precipitation history…';

  @override
  String radarPlaybackTime(String time) {
    return 'Radar history · $time UTC';
  }

  @override
  String radarLatestTime(String time) {
    return 'Latest image · $time UTC';
  }

  @override
  String get radarUnavailable => 'Precipitation radar unavailable';

  @override
  String get mapAlertRadarBody =>
      'The radar layer is hidden because current precipitation data could not be loaded.';

  @override
  String get radarHistoryUnavailable => 'Precipitation history unavailable';

  @override
  String get mapAlertRadarHistoryBody =>
      'Precipitation history could not be played. The latest radar image is still visible.';

  @override
  String get radarAttribution => 'Weather data by RainViewer';

  @override
  String get menuFlightAndMap => 'Flight and map';

  @override
  String get menuRoute => 'Route';

  @override
  String get menuNoActiveRoute => 'No active route';

  @override
  String menuActiveRoute(String destination) {
    return 'Active · $destination';
  }

  @override
  String get menuFavoritePlaces => 'Favorite places';

  @override
  String get menuDone => 'Done';

  @override
  String get menuOfflineDownloading => 'Downloading maps';

  @override
  String menuOfflineDownloaded(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Downloaded $dateString';
  }

  @override
  String get menuMap => 'Map';

  @override
  String get menuMapSummary => 'Appearance, zoom, weather and widget layout';

  @override
  String get menuUnitsAndLimits => 'Units and limits';

  @override
  String menuUnitsSummary(String speed, String altitude) {
    return '$speed · $altitude · aircraft limits';
  }

  @override
  String get menuTrafficAndAlerts => 'Traffic and alerts';

  @override
  String get menuCollisionAlertsOn => 'Collision alerts on';

  @override
  String get menuCollisionAlertsOff => 'Collision alerts off';

  @override
  String get menuInstrumentsAndConnection => 'Instruments and connection';

  @override
  String get menuGatewayConnected => 'Gateway connected';

  @override
  String get menuGatewayDisconnected => 'Gateway disconnected';

  @override
  String get menuSearchingGateways => 'Searching for gateways…';

  @override
  String get menuFindGateways => 'Search again';

  @override
  String get mapAlertStatusTooltip => 'System status';

  @override
  String mapAlertSince(String time) {
    return 'Active since $time';
  }

  @override
  String get mapAlertAllGoodTitle => 'System status';

  @override
  String get mapAlertAllGoodBody =>
      'All monitored systems are working normally.';

  @override
  String get mapAlertMapStyleTitle => 'Map could not load';

  @override
  String get mapAlertMapStyleBody =>
      'The map failed to load. Try closing and reopening the map.';

  @override
  String get mapAlertGpsPermissionTitle => 'Location permission needed';

  @override
  String get mapAlertGpsPermissionBody =>
      'Stork is not allowed to use your location. Allow location access in your device settings.';

  @override
  String get mapAlertLocationServicesTitle => 'Location services are off';

  @override
  String get mapAlertLocationServicesBody =>
      'Turn on location services on your device so Stork can show your position.';

  @override
  String get mapAlertGpsStreamTitle => 'GPS stopped responding';

  @override
  String get mapAlertGpsStreamBody =>
      'Your device stopped sending position updates. Stork will try to restore them automatically.';

  @override
  String get mapAlertGpsLostTitle => 'GPS signal lost';

  @override
  String get mapAlertGpsLostBody =>
      'The aircraft position on the map may be out of date. Keep navigating visually and try to restore the GPS signal.';

  @override
  String get mapAlertGpsNoFixTitle => 'Waiting for GPS';

  @override
  String get mapAlertGpsNoFixBody =>
      'Stork does not have a GPS position yet. Make sure you have a clear view of the sky and that GPS is enabled.';

  @override
  String get mapAlertDroneCanGpsTitle => 'Using backup GPS';

  @override
  String get mapAlertDroneCanGpsBody =>
      'The aircraft GPS stopped sending data. Stork switched to the device GPS, which may be less accurate.';

  @override
  String get mapAlertTelemetryLinkTitle => 'Aircraft connection lost';

  @override
  String get mapAlertTelemetryLinkBody =>
      'Stork has no connection to the aircraft telemetry. Speed, altitude and engine values may be out of date.';

  @override
  String get mapAlertTelemetryStaleTitle => 'Telemetry is not updating';

  @override
  String get mapAlertTelemetryStaleBody =>
      'The connection is up, but no new data is arriving. Values on the screen may be frozen.';

  @override
  String get mapAlertAltitudeUnavailableTitle => 'Altitude is not available';

  @override
  String get mapAlertAltitudeUnavailableBody =>
      'Stork has no altitude reading. Terrain and collision warnings may be limited.';

  @override
  String get mapAlertTrafficOfflineTitle => 'Traffic data unavailable';

  @override
  String get mapAlertTrafficOfflineBody =>
      'Stork is not receiving nearby traffic, so collision warnings are not active. Check your internet connection or receiver.';

  @override
  String get mapAlertInternetTitle => 'No internet connection';

  @override
  String get mapAlertInternetBody =>
      'Map details and airspace updates may not refresh.';

  @override
  String get mapAlertAirspaceTitle => 'Airspace data unavailable';

  @override
  String get mapAlertAirspaceBody =>
      'Current airspace activity could not be downloaded. Active airspace highlights may be missing.';

  @override
  String get mapAlertTerrainTitle => 'Terrain data unavailable';

  @override
  String get mapAlertTerrainBody =>
      'Stork has no terrain elevation. Height above ground and terrain warnings may not work.';

  @override
  String get mapAlertOfflineMapsTitle => 'Offline map not ready';

  @override
  String get mapAlertOfflineMapsBody =>
      'The offline map could not be downloaded. The map may not be available without internet.';

  @override
  String get mapAlertAltitudeSourceTitle => 'Altitude source changed';

  @override
  String get mapAlertAltitudeSourceBody =>
      'The altitude source changed. The value may differ slightly from before.';

  @override
  String get mapAlertCollisionTitle => 'Collision warning';

  @override
  String get mapAlertCollisionBody =>
      'Stork detected a potential conflict with nearby traffic. See the map banner for details.';

  @override
  String mapAlertEngineOverheat(String instrument) {
    return 'Engine overheating · $instrument';
  }

  @override
  String mapAlertInstrumentLow(String instrument) {
    return '$instrument · Low';
  }

  @override
  String mapAlertInstrumentHigh(String instrument) {
    return '$instrument · High';
  }

  @override
  String mapAlertInstrumentUnavailable(String instrument) {
    return '$instrument · No data';
  }

  @override
  String get mapAlertInstrumentUnavailableBody =>
      'The instrument is currently receiving no reading.';

  @override
  String get mapAlertInstrumentLowWarningBody =>
      'The reading has reached the configured lower warning limit.';

  @override
  String get mapAlertInstrumentHighWarningBody =>
      'The reading has reached the configured upper warning limit.';

  @override
  String get mapAlertInstrumentLowErrorBody =>
      'The reading is at or below the configured lower critical limit.';

  @override
  String get mapAlertInstrumentHighErrorBody =>
      'The reading is at or above the configured upper critical limit.';

  @override
  String mapAlertInstrumentCylinder(int number) {
    return 'Cylinder $number';
  }

  @override
  String get mapAlertRadioLabel => 'Radio';

  @override
  String get mapAlertRadioFault => 'Radio fault';

  @override
  String get mapAlertRadioFaultBody =>
      'The radio is reporting a hardware fault.';

  @override
  String mapAlertActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active alerts',
      one: '1 active alert',
    );
    return '$_temp0';
  }

  @override
  String mapAlertMeasured(String value) {
    return 'Measured $value';
  }

  @override
  String mapAlertCriticalLimit(String value) {
    return 'Critical limit $value';
  }

  @override
  String mapAlertWarningLimit(String value) {
    return 'Warning limit $value';
  }

  @override
  String get mapAlertHistoryTitle => 'Alert history';

  @override
  String mapAlertHistoryPeak(String value) {
    return 'Most extreme reading $value';
  }

  @override
  String mapAlertHistoryTiming(String start, String end, String duration) {
    return '$start – $end · Duration $duration';
  }

  @override
  String get mapAlertTemperatureSteady => 'Temperature steady over 30 s';

  @override
  String mapAlertTemperatureRising(String amount) {
    return 'Temperature rising · +$amount in 30 s';
  }

  @override
  String mapAlertTemperatureFalling(String amount) {
    return 'Temperature falling · −$amount in 30 s';
  }

  @override
  String get flightNoRecordedAlerts => 'No alerts recorded for this flight.';

  @override
  String flightAlertNoRecordedEnd(String start) {
    return '$start · End not recorded';
  }

  @override
  String get solarClockTitle => 'Time and sun';

  @override
  String get clockUtc => 'UTC';

  @override
  String get clockLocalTime => 'Local time';

  @override
  String clockLocalTimeWithOffset(String offset) {
    return 'Local time · UTC$offset';
  }

  @override
  String get clockCivilDawn => 'Start of civil twilight';

  @override
  String get clockCivilDawnAbbrev => 'BMCT';

  @override
  String get clockSunrise => 'Sunrise';

  @override
  String get clockSunset => 'Sunset';

  @override
  String get clockCivilDusk => 'End of civil twilight';

  @override
  String get clockCivilDuskAbbrev => 'EECT';

  @override
  String clockDayLength(String duration) {
    return 'Day length: $duration';
  }

  @override
  String get clockDayLengthUnavailable => 'unavailable';

  @override
  String get settingsShowUtcClock => 'Show UTC clock';

  @override
  String get settingsSunsetWarningMinutes => 'Sunset warning (min)';

  @override
  String get clockUntilDawn => 'Until civil dawn';

  @override
  String get clockUntilDusk => 'Until end of civil twilight';

  @override
  String get clockUntilTomorrowDawn => 'Until civil dawn tomorrow';

  @override
  String get clockUntilTomorrowDusk => 'Until end of civil twilight tomorrow';

  @override
  String clockCountdownHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get notamsTitle => 'NOTAMs';

  @override
  String get notamDetails => 'NOTAM Details';

  @override
  String get notamStart => 'Start Time';

  @override
  String get notamEnd => 'End Time';

  @override
  String get notamFir => 'FIR';

  @override
  String get notamLimits => 'Vertical Limits';

  @override
  String get hideNotam => 'Hide';

  @override
  String get notamSchedule => 'Schedule (UTC)';

  @override
  String get notamRaw => 'Original ICAO message';

  @override
  String get notamSource => 'Data from notams.online';

  @override
  String get notamMessage => 'NOTAM message';

  @override
  String get notamMapArea =>
      'The circle on the map shows the approximate area from the Q line.';

  @override
  String get notamUnavailableTitle => 'NOTAM data unavailable';

  @override
  String get notamUnavailableBody =>
      'Stork could not load all NOTAM data for this area or route.';

  @override
  String get notamRefresh => 'Refresh NOTAMs';

  @override
  String notamOldestUpdate(String date, String time) {
    return 'Oldest NOTAM update $date at $time';
  }

  @override
  String notamFailedLocations(String codes) {
    return 'Download failed for $codes.';
  }

  @override
  String notamPartialLocations(String codes) {
    return 'Some records could not be read for $codes.';
  }

  @override
  String get notamRefreshing => 'Loading NOTAMs. Results are still incomplete.';

  @override
  String get mapSearch => 'Search the map';

  @override
  String get mapSearchHint => 'Airport, favourite or town';

  @override
  String get mapSearchClear => 'Clear search';

  @override
  String get mapSearchAirports => 'Airports';

  @override
  String get mapSearchMunicipalities => 'Towns and villages';

  @override
  String get mapSearchLoadingLocal => 'Loading airports and favourites…';

  @override
  String get mapSearchLocalFailed =>
      'Some airports or favourites could not be loaded.';

  @override
  String get mapSearchLoadingMunicipalities =>
      'Searching for towns and villages…';

  @override
  String get mapSearchNoMunicipalities => 'No towns or villages found.';

  @override
  String get mapSearchMunicipalitiesFailed =>
      'Could not load towns and villages.';

  @override
  String get flightWeather => 'Flight forecast';

  @override
  String get flightWeatherSettingsDescription =>
      'Weather on the map, wind-adjusted ETA and alerts.';

  @override
  String get weatherAttribution => 'Weather data by Open-Meteo.com';

  @override
  String get weatherDefaultAltitude => 'Default weather altitude';

  @override
  String get weatherAltitudeHelp =>
      'Used for the wind and temperature forecast at the aircraft and at route points using the default.';

  @override
  String get weatherAltitudeFt => 'ft AMSL';

  @override
  String get weatherAutomaticMode => 'Automatic';

  @override
  String get weatherAutomaticHeight => '1,000 ft AGL';

  @override
  String get weatherAutomaticAltitude => 'Automatic (1,000 ft AGL)';

  @override
  String get weatherInvalidAltitude => 'Enter a whole number in feet AMSL.';

  @override
  String get aircraftInvalidCruiseSpeed => 'Enter a valid cruising speed.';

  @override
  String get weatherSaveFailed => 'Could not save the settings.';

  @override
  String get weatherPointDetails => 'Route point details';

  @override
  String get weatherSectionAir => 'Air and wind';

  @override
  String get weatherSectionPressure => 'Pressure';

  @override
  String get weatherSampleDetails => 'Forecast at this point';

  @override
  String get weatherRouteStart => 'Start of route';

  @override
  String get weatherPlannedAltitude => 'Forecast altitude';

  @override
  String get weatherPlannedDeparture => 'Planned departure';

  @override
  String get weatherDepartureNow => 'Now';

  @override
  String get weatherForecastUnavailable =>
      'Forecast unavailable for this time and location.';

  @override
  String get weatherWindUnavailable => 'Wind unavailable at this altitude.';

  @override
  String get weatherBelowTerrain =>
      'The selected altitude is below the terrain.';

  @override
  String get weatherWindAtAltitude => 'Wind at planned altitude';

  @override
  String get weatherCalm => 'Calm';

  @override
  String get weatherHeadwind => 'Headwind';

  @override
  String get weatherTailwind => 'Tailwind';

  @override
  String get weatherCrosswindLeft => 'Crosswind from left';

  @override
  String get weatherCrosswindRight => 'Crosswind from right';

  @override
  String get weatherTemperature => 'Temperature at planned altitude';

  @override
  String get weatherSurfaceGusts => 'Surface gusts (10 m above ground)';

  @override
  String get weatherGustShort => 'ground gusts';

  @override
  String get weatherGustMapLabel => 'gusts';

  @override
  String get weatherPrecipitation => 'Precipitation';

  @override
  String get weatherLowCloud => 'Low cloud cover';

  @override
  String get weatherModelQnh => 'Estimated QNH';

  @override
  String get weatherModelQfe => 'Estimated QFE';

  @override
  String get weatherQfeAirport => 'Aerodrome elevation';

  @override
  String get weatherQfeTerrain => 'Terrain elevation';

  @override
  String get weatherDownloaded => 'Forecast downloaded';

  @override
  String get weatherNotRefreshed =>
      'Not refreshed · forecast from this session';

  @override
  String get weatherDisabled =>
      'Flight forecast is disabled. Enable it in Settings → Map.';

  @override
  String get navigationEtaGps => 'GPS progress';

  @override
  String get navigationEtaWind => 'Forecast wind';

  @override
  String get navigationEtaProfile => 'Aircraft TAS';

  @override
  String get navigationEtaBlocked =>
      'The forecast wind prevents progress on this route at the estimated TAS.';

  @override
  String navigationWindTimeChange(String minutes) {
    return 'Wind effect: $minutes min on forecast sections';
  }

  @override
  String get weatherDangerousWind => 'Dangerous wind';

  @override
  String get weatherDangerousGust => 'Dangerous surface gusts';

  @override
  String get weatherWindLimitHelp =>
      'Warn above this wind speed at planned altitude. Leave blank to disable this limit.';

  @override
  String get weatherGustLimitHelp =>
      'Warn above this gust speed at 10 m above ground. Leave blank to disable this limit.';

  @override
  String get weatherInvalidLimit =>
      'Enter a positive speed or leave the limit blank.';

  @override
  String get weatherAlertWindTitle => 'Forecast wind exceeds aircraft limit';

  @override
  String get weatherAlertGustTitle => 'Forecast gusts exceed aircraft limit';

  @override
  String get weatherAlertPrecipitationTitle =>
      'Precipitation forecast on the route';

  @override
  String get weatherAlertFogTitle => 'Fog forecast on the route';

  @override
  String get weatherAlertFreezingTitle => 'Freezing precipitation forecast';

  @override
  String get weatherAlertSnowTitle => 'Snow forecast on the route';

  @override
  String get weatherAlertThunderstormTitle =>
      'Thunderstorms forecast on the route';

  @override
  String get weatherAlertWindBody =>
      'Forecast wind at planned altitude exceeds the selected aircraft limit at the aircraft or a remaining route point. Open route point details for time, altitude and wind.';

  @override
  String get weatherAlertGustBody =>
      'Forecast hourly maximum gusts at 10 m above ground exceed the selected aircraft limit. Open route point details for the forecast interval.';

  @override
  String get weatherAlertConditionsBody =>
      'The forecast at the aircraft or a remaining route point indicates adverse weather at the expected time of passage. Review route point details and the aviation weather briefing.';

  @override
  String get weatherAlertStaleTitle => 'Forecast not up to date';

  @override
  String get weatherAlertStaleBody =>
      'The forecast could not be refreshed. The values shown come from this session and may be older than 30 minutes. Weather is a planning aid, not a safety function.';

  @override
  String get weatherRefresh => 'Refresh forecast';

  @override
  String get weatherRouteWarnings => 'Weather warnings on the route';

  @override
  String get weatherRouteSampleLocation => 'Route sample';

  @override
  String weatherExceededWind(String value, String limit) {
    return 'Wind $value exceeds limit $limit';
  }

  @override
  String weatherExceededGust(String value, String limit) {
    return 'Surface gusts $value exceed limit $limit';
  }

  @override
  String get dataSourcesTitle => 'Data sources';

  @override
  String get dataSourcesSummary =>
      'Providers of maps, aviation data, weather and traffic';

  @override
  String get dataSourcesMaps => 'Maps and terrain';

  @override
  String get dataSourcesAviation => 'Aeronautical information';

  @override
  String get dataSourcesWeather => 'Weather';

  @override
  String get dataSourcesTraffic => 'Air traffic';

  @override
  String get dataSourcesLocation => 'Search and location';

  @override
  String get dataSourcesWebsite => 'Website';

  @override
  String get dataSourcesLinkFailed => 'Could not open the website.';

  @override
  String get dataSourcesOsmDescription =>
      'Geographic data for the base map, including settlements, roads and landscape features.';

  @override
  String get dataSourcesProtomapsDescription =>
      'Vector tiles and map styling resources used to display the OpenStreetMap base map.';

  @override
  String get dataSourcesOpenAipDescription =>
      'Aeronautical map layers and information about airports, airspaces, navigation aids and radio frequencies, including airport images.';

  @override
  String get dataSourcesMapterhornDescription =>
      'Terrain elevation data for hillshading and height above ground (AGL) calculations.';

  @override
  String get dataSourcesDistributionTitle =>
      'Stork data distribution · Hugging Face';

  @override
  String get dataSourcesDistributionDescription =>
      'Hosts the openAIP data package and supporting airport and NOTAM area catalogs downloaded by Stork.';

  @override
  String get dataSourcesNotamsDescription =>
      'NOTAM messages displayed on the map and in NOTAM details.';

  @override
  String get dataSourcesSlovakiaTitle => 'LPS SR · Slovakia';

  @override
  String get dataSourcesSlovakiaDescription =>
      'Public GIS service providing current airspace reservations and activity in Slovakia.';

  @override
  String get dataSourcesCzechiaTitle => 'ŘLP ČR / AMC ČR · Czechia';

  @override
  String get dataSourcesCzechiaDescription =>
      'Published airspace use plans (AUP) and updates (UUP) for airspace activity in Czechia.';

  @override
  String get dataSourcesForecastDescription =>
      'Forecasts from the DWD ICON EU Native model, delivered by Open-Meteo. Stork interpolates forecast values for the planned arrival time and altitude and uses the wind to adjust route timing.';

  @override
  String get dataSourcesRadarDescription =>
      'Precipitation radar imagery displayed as a map layer.';

  @override
  String get dataSourcesOgnDescription =>
      'Live aircraft positions received through the Open Glider Network APRS feed.';

  @override
  String get dataSourcesDdbDescription =>
      'Aircraft identification and registration details associated with OGN traffic targets.';

  @override
  String get dataSourcesPureTrackDescription =>
      'An additional live aircraft position feed, available when PureTrack is enabled and connected.';

  @override
  String get dataSourcesGdl90Title => 'Local receiver · GDL90';

  @override
  String get dataSourcesGdl90Description =>
      'Traffic received from connected GDL90-compatible devices such as Stratux or SkyEcho 2. The original traffic source depends on the receiver.';

  @override
  String get dataSourcesPhotonDescription =>
      'City and municipality search using the Photon service hosted by Komoot. Airport search uses the aeronautical catalog.';

  @override
  String get dataSourcesIpDescription =>
      'Approximate location based on the IP address when GPS location cannot be obtained.';

  @override
  String get dataSourcesDevicesTitle => 'GPS, sensors and onboard instruments';

  @override
  String get dataSourcesDevicesDescription =>
      'Own position and sensor readings from the device, plus flight and engine telemetry from onboard instruments connected through DroneCAN/Cannelloni, depending on the available equipment.';

  @override
  String get dataSourcesOsmTitle => 'OpenStreetMap';

  @override
  String get dataSourcesProtomapsTitle => 'Protomaps';

  @override
  String get dataSourcesOpenAipTitle => 'openAIP';

  @override
  String get dataSourcesMapterhornTitle => 'Mapterhorn';

  @override
  String get dataSourcesNotamsTitle => 'notams.online';

  @override
  String get dataSourcesForecastTitle => 'Open-Meteo · DWD ICON EU';

  @override
  String get dataSourcesRadarTitle => 'RainViewer';

  @override
  String get dataSourcesOgnTitle => 'Open Glider Network · OGN';

  @override
  String get dataSourcesDdbTitle => 'OGN Device Database · DDB';

  @override
  String get dataSourcesPureTrackTitle => 'PureTrack';

  @override
  String get dataSourcesPhotonTitle => 'Photon · Komoot';

  @override
  String get dataSourcesIpTitle => 'ipapi.co';

  @override
  String get startupPreparing => 'Preparing your map';

  @override
  String get startupDescription => 'Loading your settings and local map data.';

  @override
  String get startupFooter => 'The map will open when preparation is complete.';

  @override
  String get startupFailed => 'Preparation failed';

  @override
  String get startupFailedDescription =>
      'Your settings are preserved. Please try again.';

  @override
  String get startupRetry => 'Try again';

  @override
  String get dronecanTitle => 'DroneCAN';

  @override
  String get dronecanTabGraphs => 'Graphs';

  @override
  String get dronecanTabMessages => 'Messages';

  @override
  String get dronecanTabGenerator => 'Generator';

  @override
  String get dronecanOpenTools => 'Open DroneCAN tools';

  @override
  String get dronecanGeneratorType => 'Message type';

  @override
  String get dronecanGeneratorRpm => 'Engine RPM';

  @override
  String get dronecanGeneratorAirspeed => 'Indicated airspeed';

  @override
  String get dronecanGeneratorFuel => 'Fuel tank status';

  @override
  String get dronecanGeneratorCustom => 'Custom message (hex)';

  @override
  String get dronecanGeneratorHint =>
      'Broadcast test data to the connected CAN bus. Receiving instruments may display these values. Use only on the ground.';

  @override
  String get dronecanGeneratorWaiting => 'Waiting for Stork node ID allocation';

  @override
  String get dronecanThisDeviceNodeId => 'This device node ID';

  @override
  String get dronecanGeneratorGateway => 'Gateway';

  @override
  String get dronecanGeneratorSendOnce => 'Send once';

  @override
  String get dronecanGeneratorStart => 'Start repeating';

  @override
  String get dronecanGeneratorStop => 'Stop';

  @override
  String get dronecanGeneratorApply => 'Apply values';

  @override
  String get dronecanGeneratorPending =>
      'Edited values have not been applied. Repeating the previous values.';

  @override
  String get dronecanGeneratorInterval => 'Interval (ms)';

  @override
  String get dronecanGeneratorIntervalHint => '100–60,000 ms';

  @override
  String get dronecanGeneratorActive => 'Test messages active';

  @override
  String get dronecanGeneratorOpen => 'Open generator';

  @override
  String get dronecanGeneratorSent => 'Sent';

  @override
  String get dronecanGeneratorLastSent => 'Last sent';

  @override
  String get dronecanGeneratorStopped => 'Repeating stopped.';

  @override
  String get dronecanGeneratorDisconnected =>
      'Repeating stopped because the connection changed or was lost. Start it again manually after reconnecting.';

  @override
  String get dronecanGeneratorBackground =>
      'Repeating stopped because the app went into the background.';

  @override
  String get dronecanGeneratorFailed =>
      'The message could not be sent. Check the connection and try again.';

  @override
  String get dronecanGeneratorInvalid =>
      'Enter a valid value within the stated range.';

  @override
  String get dronecanGeneratorHexInvalid =>
      'Enter hexadecimal bytes in pairs, up to 1,023 bytes.';

  @override
  String get dronecanGeneratorSignatureInvalid =>
      'Enter 1–16 hexadecimal digits.';

  @override
  String get dronecanGeneratorTechnical => 'Technical details';

  @override
  String get dronecanGeneratorPayload => 'Payload (hex)';

  @override
  String get dronecanGeneratorSignature => 'Data type signature (hex)';

  @override
  String get dronecanGeneratorMessageId => 'Data type ID';

  @override
  String get dronecanGeneratorRawHint =>
      'Encoded DroneCAN broadcast payload only, without CAN headers, transfer CRC or tail bytes. The signature must match the DSDL definition.';

  @override
  String get dronecanGeneratorLoad => 'Engine load (%)';

  @override
  String get dronecanGeneratorThrottle => 'Throttle position (%)';

  @override
  String get dronecanGeneratorEcu => 'ECU index';

  @override
  String get dronecanGeneratorEngineState => 'Engine state';

  @override
  String get dronecanGeneratorEngineStopped => 'Stopped';

  @override
  String get dronecanGeneratorEngineStarting => 'Starting';

  @override
  String get dronecanGeneratorEngineRunning => 'Running';

  @override
  String get dronecanGeneratorEngineFault => 'Fault';

  @override
  String get dronecanGeneratorSpeed => 'Indicated airspeed (m/s)';

  @override
  String get dronecanGeneratorVariance => 'Airspeed variance ((m/s)²)';

  @override
  String get dronecanGeneratorFuelPercent => 'Fuel remaining (%)';

  @override
  String get dronecanGeneratorFuelVolume => 'Fuel volume (cm³)';

  @override
  String get dronecanGeneratorFuelRate => 'Fuel consumption (cm³/min)';

  @override
  String get dronecanGeneratorFuelTemperature => 'Fuel temperature (K)';

  @override
  String get dronecanGeneratorTankId => 'Fuel tank ID';

  @override
  String get dronecanGeneratorRpmValue => 'Engine speed (rpm)';

  @override
  String dronecanGeneratorMessageLabel(String name, int id) {
    return '$name #$id';
  }

  @override
  String dronecanGeneratorRunningMessageLabel(
    String name,
    int id,
    String interval,
  ) {
    return '$name #$id · $interval ms';
  }

  @override
  String dronecanGeneratorIntervalPreset(String interval) {
    return '$interval ms';
  }

  @override
  String dronecanGeneratorTypeIdentity(String typeName, int typeId) {
    return '$typeName · ID $typeId';
  }

  @override
  String dronecanGeneratorSingleBanner(String name, int id, String interval) {
    return 'Test messages active · $name #$id · $interval ms';
  }

  @override
  String dronecanGeneratorMultipleBanner(int count) {
    return 'Test messages active: $count';
  }

  @override
  String dronecanGeneratorBannerWithNotice(String activity, String notice) {
    return '$activity · $notice';
  }

  @override
  String get dronecanGeneratorAddMessage => 'Add message';

  @override
  String get dronecanGeneratorRemoveMessage => 'Remove message';

  @override
  String get dronecanGeneratorStopAll => 'Stop all';

  @override
  String get dronecanTabOverview => 'Overview';

  @override
  String get dronecanOverviewIp => 'Gateway IP address';

  @override
  String get dronecanOverviewPort => 'Gateway UDP port';

  @override
  String get dronecanOverviewLocalPort => 'Local UDP port';

  @override
  String get dronecanOverviewTraffic => 'Connection traffic';

  @override
  String get dronecanOverviewSentPackets => 'Packets sent';

  @override
  String get dronecanOverviewReceivedPackets => 'Packets received';

  @override
  String get dronecanOverviewInvalidPackets => 'Invalid received packets';

  @override
  String get dronecanOverviewSendErrors => 'Send errors';

  @override
  String get dronecanOverviewSocketErrors => 'Socket errors';

  @override
  String get dronecanOverviewSentBytes => 'Data sent';

  @override
  String get dronecanOverviewReceivedBytes => 'Data received';

  @override
  String dronecanOverviewDataRate(String total, String unit, String rate) {
    return '$total $unit · $rate KB/s';
  }

  @override
  String get dronecanOverviewLastReceived => 'Last packet received';

  @override
  String get dronecanOverviewSince => 'Counting since';

  @override
  String get dronecanOverviewTrafficHint =>
      'Local Cannelloni UDP traffic since gateway selection, including telemetry and test messages. Invalid packets are included in received packets. Counters survive reconnects and reset when the selected gateway changes.';

  @override
  String get dronecanOverviewUnavailable =>
      'Connection overview is unavailable.';

  @override
  String get dronecanGeneratorCht => 'CHT temperatures';

  @override
  String get dronecanGeneratorCylinderCount => 'Number of cylinders';

  @override
  String get dronecanGeneratorChtHint =>
      'CHT is entered in °C and sent in Kelvin. This engine status message also includes RPM and engine state; other sensor readings are sent as unavailable.';

  @override
  String dronecanGeneratorChtCylinder(int cylinder) {
    return 'CHT cylinder $cylinder (°C)';
  }

  @override
  String get dronecanGeneratorEngineStatus => 'Engine status (1120)';

  @override
  String get dronecanGeneratorEngineStatusHint =>
      'All engine Status fields are editable. Temperatures are entered in °C and sent in Kelvin. Leave a sensor reading empty for unavailable (NaN).';

  @override
  String get dronecanGeneratorEngine => 'Engine';

  @override
  String get dronecanGeneratorEngineSensors => 'Engine sensors';

  @override
  String dronecanGeneratorCylinder(int cylinder) {
    return 'Cylinder $cylinder';
  }

  @override
  String get dronecanGeneratorUnavailableHint => 'Empty = unavailable (NaN)';

  @override
  String get dronecanGeneratorFlags => 'Flags (bitmask)';

  @override
  String get dronecanGeneratorSparkPlug => 'Spark plug usage';

  @override
  String get dronecanGeneratorSparkDwell => 'Spark dwell time (ms)';

  @override
  String get dronecanGeneratorAtmosphericPressure =>
      'Atmospheric pressure (kPa)';

  @override
  String get dronecanGeneratorManifoldPressure =>
      'Intake manifold pressure (kPa)';

  @override
  String get dronecanGeneratorManifoldTemperature =>
      'Intake manifold temperature (°C)';

  @override
  String get dronecanGeneratorCoolantTemperature => 'Coolant temperature (°C)';

  @override
  String get dronecanGeneratorOilPressure => 'Oil pressure (kPa)';

  @override
  String get dronecanGeneratorOilTemperature => 'Oil temperature (°C)';

  @override
  String get dronecanGeneratorFuelPressure => 'Fuel pressure (kPa)';

  @override
  String get dronecanGeneratorConsumedFuel => 'Consumed fuel volume (cm³)';

  @override
  String get dronecanGeneratorChtValue => 'CHT (°C)';

  @override
  String get dronecanGeneratorEgtValue => 'EGT (°C)';

  @override
  String get dronecanGeneratorIgnitionTiming => 'Ignition timing (°)';

  @override
  String get dronecanGeneratorInjectionTime => 'Injection time (ms)';

  @override
  String get dronecanGeneratorLambda => 'Lambda coefficient';

  @override
  String get dronecanGraphEngineStatus => 'Engine status';

  @override
  String get dronecanGraphParameter => 'Parameter';

  @override
  String get dronecanGraphAdd => 'Add to graph';

  @override
  String get dronecanGraphWaiting =>
      'Waiting for supported DroneCAN messages. Connect a gateway in Settings.';

  @override
  String get dronecanGraphUnavailable =>
      'Graph data is unavailable. Check the connection in Overview.';

  @override
  String get dronecanGraphPause => 'Pause view';

  @override
  String get dronecanGraphLive => 'Live';

  @override
  String get dronecanGraphZoomIn => 'Zoom in';

  @override
  String get dronecanGraphZoomOut => 'Zoom out';

  @override
  String get dronecanGraphReset => 'Reset view';

  @override
  String get dronecanGraphTime => 'Time';

  @override
  String get dronecanGraphEmpty =>
      'Choose a received message and parameter, then add it to the graph.';

  @override
  String get dronecanGraphAwaitingValues => 'Waiting for new values…';

  @override
  String get dronecanGraphHint =>
      'Drag to pan, pinch or scroll to zoom. Tap a series to show its Y axis. Manual Y ranges also support vertical pan and pinch. Capture continues while paused. History: 10 min, up to 6,000 samples per series.';

  @override
  String get dronecanGraphColor => 'Series color';

  @override
  String get dronecanGraphRange => 'Y axis range';

  @override
  String get dronecanGraphRemove => 'Remove series';

  @override
  String get dronecanGraphAuto => 'Auto';

  @override
  String get dronecanGraphManual => 'Manual';

  @override
  String get dronecanGraphMin => 'Minimum';

  @override
  String get dronecanGraphMax => 'Maximum';

  @override
  String get dronecanGraphInvalidRange =>
      'Enter finite numbers with minimum less than maximum.';

  @override
  String get dronecanGraphLimit =>
      'Maximum 12 series. Remove a series to add another.';

  @override
  String get dronecanMessagesStart => 'Start';

  @override
  String get dronecanMessagesStop => 'Stop';

  @override
  String dronecanMessagesCount(int visible, int total) {
    return '$visible shown · $total captured';
  }

  @override
  String get dronecanMessagesLatest => 'Latest messages';

  @override
  String get dronecanMessagesFilter => 'Message ID or name';

  @override
  String get dronecanMessagesFilterHint => 'e.g. 1120 or reciprocating';

  @override
  String get dronecanMessagesClearFilter => 'Clear message filter';

  @override
  String get dronecanMessagesSource => 'Source node ID';

  @override
  String get dronecanMessagesDestination => 'Destination node ID';

  @override
  String get dronecanMessagesDestinationHint => '0–127 / All';

  @override
  String get dronecanMessagesBroadcastDestination => 'All';

  @override
  String get dronecanMessagesInvalidNode => 'Enter 0–127';

  @override
  String get dronecanMessagesInvalidDestination => 'Enter 0–127 or All';

  @override
  String get dronecanMessagesUnavailable =>
      'Message capture is unavailable. Check the connection in Overview.';

  @override
  String dronecanMessagesDiscarded(int count) {
    return '$count oldest messages removed. History limit: 2,000 messages / 2 MiB of payloads.';
  }

  @override
  String get dronecanMessagesPaused =>
      'Capture stopped. Start clears the list and begins a new capture.';

  @override
  String get dronecanMessagesWaiting =>
      'Waiting for received DroneCAN messages…';

  @override
  String get dronecanMessagesNoMatch => 'No messages match these filters.';

  @override
  String get dronecanMessagesTime => 'Received at';

  @override
  String get dronecanMessagesSourceColumn => 'Source';

  @override
  String get dronecanMessagesDestinationColumn => 'To';

  @override
  String get dronecanMessagesId => 'Message ID';

  @override
  String get dronecanMessagesName => 'Message';

  @override
  String get dronecanMessagesKind => 'Type';

  @override
  String get dronecanMessagesUnknown => 'Unknown message type';

  @override
  String get dronecanMessagesBroadcast => 'Broadcast';

  @override
  String get dronecanMessagesRequest => 'Request';

  @override
  String get dronecanMessagesResponse => 'Response';

  @override
  String get dronecanMessagesDetails => 'Message details';

  @override
  String get dronecanMessagesNoFields => 'This request has no payload fields.';

  @override
  String get dronecanMessagesUnknownDetails =>
      'No decoder is available for this type. The original payload is shown below.';

  @override
  String get dronecanMessagesInvalidPayload =>
      'The payload could not be decoded or failed its CRC check. The original bytes remain available.';

  @override
  String get dronecanMessagesCanFd =>
      'CAN-FD payload captured. Structured decoding currently supports classic CAN layouts.';

  @override
  String get dronecanMessagesSingleFrame => 'Single frame (no transfer CRC)';

  @override
  String get dronecanMessagesCrcVerified => 'Transfer CRC verified';

  @override
  String get dronecanMessagesCrcUnknown =>
      'Transfer CRC not verified (unknown type signature)';

  @override
  String get dronecanMessagesCrcInvalid => 'Transfer CRC mismatch';

  @override
  String get dronecanMessagesPriority => 'Priority';

  @override
  String get dronecanMessagesSize => 'Payload size';

  @override
  String get dronecanMessagesIntegrity => 'Integrity';

  @override
  String get dronecanMessagesFields => 'Decoded fields';

  @override
  String get dronecanMessagesRaw => 'Raw payload (hex)';

  @override
  String get dronecanMessagesUnavailableValue => 'Unavailable';

  @override
  String get dronecanMessagesFilters => 'Filters';

  @override
  String get dronecanMessagesTransferDetails => 'Transfer details';

  @override
  String get filesTitle => 'Files';

  @override
  String get filesPath => 'Device path';

  @override
  String get filesOpen => 'Open path';

  @override
  String get filesRefresh => 'Refresh';

  @override
  String get filesNew => 'New file';

  @override
  String get filesImport => 'Import local file';

  @override
  String get filesExport => 'Export local copy';

  @override
  String get filesUpload => 'Upload to device';

  @override
  String get filesSaved => 'Saved to device';

  @override
  String get filesModified => 'Local changes';

  @override
  String get filesReady => 'No local changes';

  @override
  String get filesPartial =>
      'Upload incomplete. Local changes are preserved; retry will upload the complete file.';

  @override
  String get filesCancelled => 'Transfer cancelled';

  @override
  String get filesDiscard => 'Discard local changes?';

  @override
  String get filesDiscardBody =>
      'This file has changes that have not been saved to the device.';

  @override
  String get filesDiscardAction => 'Discard';

  @override
  String get filesDeleteBody =>
      'Delete this entry from the device? Deleting a directory also deletes all its contents.';

  @override
  String get filesEmpty =>
      'No entries. You can also open a known file path directly.';

  @override
  String get filesSelect => 'Select a file to edit';

  @override
  String get filesText => 'Text';

  @override
  String get filesHex => 'Hex';

  @override
  String get filesNpy => 'NPY table';

  @override
  String get filesRedo => 'Redo';

  @override
  String get filesInvalidText => 'Not valid UTF-8. Use the hex editor.';

  @override
  String get filesWrap => 'Wrap lines';

  @override
  String get filesFind => 'Find';

  @override
  String get filesReplace => 'Replace with';

  @override
  String get filesReplaceAll => 'Replace all';

  @override
  String get filesNext => 'Next match';

  @override
  String get filesOffset => 'Byte offset';

  @override
  String get filesValue => 'Value';

  @override
  String get filesInsert => 'Insert hex bytes';

  @override
  String get filesHexValue => 'Hex bytes (e.g. 01 FF 2A)';

  @override
  String get filesInvalidHex => 'Enter complete hexadecimal bytes.';

  @override
  String get filesInvalidOffset => 'Offset is outside the file.';

  @override
  String get filesGo => 'Go to offset';

  @override
  String get filesRows => 'Row offset';

  @override
  String get filesColumns => 'Column offset';

  @override
  String get filesAxis => 'Axis';

  @override
  String get filesRowAxis => 'Rows axis';

  @override
  String get filesColumnAxis => 'Columns axis';

  @override
  String get filesPaste => 'Paste table';

  @override
  String get filesPasteHint => 'Tab-separated columns, one row per line';

  @override
  String get filesCopy => 'Copy table';

  @override
  String get filesUploadConflict =>
      'The device file changed or its contents could not be verified. Your edits are still here. Reopen the file to reload it, or upload again to replace the entire file.';

  @override
  String get filesClipboardLimit =>
      'This table is too large to copy. Save it as a CSV file instead?';

  @override
  String get filesExportTable => 'Export table';

  @override
  String get filesCopied => 'Copied';

  @override
  String get filesOutOfBounds => 'Table exceeds array dimensions.';

  @override
  String get filesLimit => 'Editor limit is 32 KiB.';

  @override
  String get filesReadOnly => 'Read-only';

  @override
  String get filesOverwrite => 'A file exists at this path. Replace it?';

  @override
  String get filesMayOverwrite =>
      'The device could not confirm whether this path exists. Replace any existing file at this path?';

  @override
  String get filesBinarySize => 'bytes';

  @override
  String get filesNewNpy => 'New NPY file';

  @override
  String get filesNpyType => 'Data type';

  @override
  String get filesNpyCreateHint =>
      'Creates an empty table with no data rows. Blank names become column_1, column_2, etc. Fill the empty inputs in the editor and choose Add row.';

  @override
  String get filesNpyExtension => 'NPY file names must end with .npy.';

  @override
  String get filesAddRow => 'Add row';

  @override
  String get filesInvalidCells =>
      'Correct the highlighted cells before uploading.';

  @override
  String get filesCell => 'Cell';

  @override
  String get filesDeleteRow => 'Delete row';

  @override
  String get filesTxtExtension => 'TXT file names must end with .txt.';

  @override
  String get filesNpyColumns => 'Number of columns';

  @override
  String get filesNpyColumnsHint =>
      'Choose 1–256 columns, then set a name and type for each.';

  @override
  String get filesNpyInvalidColumns =>
      'Enter a whole number of columns from 1 to 256.';

  @override
  String get filesNpyColumnName => 'Column name';

  @override
  String get filesNpyColumnNamesInvalid =>
      'Column names must be unique and cannot contain NUL.';

  @override
  String get filesNpyDraftHint =>
      'Fill every column in the blank input row, then choose Add row.';

  @override
  String get filesValueRequired => 'Enter a value.';

  @override
  String get filesRowCount => 'rows';

  @override
  String get filesColumnCount => 'columns';

  @override
  String get filesInvalidPath =>
      'Invalid device path (maximum 200 UTF-8 bytes).';

  @override
  String get filesErrorNotFound => 'File or directory not found.';

  @override
  String get filesErrorIo => 'Device could not read or write the file.';

  @override
  String get filesErrorAccess => 'Access denied by the device.';

  @override
  String get filesErrorDirectory => 'The selected path is a directory.';

  @override
  String get filesErrorTooLarge => 'The file exceeds the device limit.';

  @override
  String get filesErrorStorageFull => 'Device storage is full.';

  @override
  String get filesErrorUnsupported =>
      'The device does not support this operation.';

  @override
  String filesErrorDevice(int code) {
    return 'Device file error ($code).';
  }

  @override
  String get filesErrorTimeout =>
      'The device did not respond within 10 seconds.';

  @override
  String get filesErrorDirectoryLimit =>
      'The directory contains too many entries.';

  @override
  String get filesErrorLocal => 'Could not read or save the local file.';

  @override
  String get filesErrorFailed =>
      'The file operation failed. Check the connection and try again.';

  @override
  String get filesInvalidFormat => 'Invalid or unsupported file format.';

  @override
  String get filesInvalidBoolean => 'Expected true, false, 0 or 1.';

  @override
  String get filesFloat32Overflow => 'Value exceeds float32 range.';

  @override
  String filesIntegerRange(String min, String max) {
    return 'Value must be between $min and $max.';
  }

  @override
  String get filesChooseColumn => 'Choose a column to edit a record value.';
}
