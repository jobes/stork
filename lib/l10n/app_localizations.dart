// Generated legacy delegate list is unused; see localizations.dart.
// ignore_for_file: deprecated_member_use

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_sk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('sk'),
  ];

  /// No description provided for @settingsDisplayPreferences.
  ///
  /// In en, this message translates to:
  /// **'Appearance and language'**
  String get settingsDisplayPreferences;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsFollowSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsFollowSystem;

  /// No description provided for @settingsLightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsLightTheme;

  /// No description provided for @settingsDarkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsDarkTheme;

  /// No description provided for @settingsEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsEnglish;

  /// No description provided for @settingsSlovak.
  ///
  /// In en, this message translates to:
  /// **'Slovak'**
  String get settingsSlovak;

  /// No description provided for @settingsPreferenceSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the preference.'**
  String get settingsPreferenceSaveFailed;

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Stork nav'**
  String get appTitle;

  /// Message displayed when the map style fails to load
  ///
  /// In en, this message translates to:
  /// **'Error loading map style'**
  String get mapLoadingError;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @offlineMaps.
  ///
  /// In en, this message translates to:
  /// **'Offline maps'**
  String get offlineMaps;

  /// No description provided for @aircraft.
  ///
  /// In en, this message translates to:
  /// **'Aircraft'**
  String get aircraft;

  /// No description provided for @pilot.
  ///
  /// In en, this message translates to:
  /// **'Pilot'**
  String get pilot;

  /// No description provided for @unknownAircraft.
  ///
  /// In en, this message translates to:
  /// **'Unknown aircraft'**
  String get unknownAircraft;

  /// No description provided for @anonymousPilot.
  ///
  /// In en, this message translates to:
  /// **'Anonymous pilot'**
  String get anonymousPilot;

  /// No description provided for @unknownPilotWithId.
  ///
  /// In en, this message translates to:
  /// **'Unknown pilot ({id})'**
  String unknownPilotWithId(String id);

  /// No description provided for @unknownAircraftWithId.
  ///
  /// In en, this message translates to:
  /// **'Unknown aircraft ({id})'**
  String unknownAircraftWithId(String id);

  /// No description provided for @filterAllPilots.
  ///
  /// In en, this message translates to:
  /// **'All pilots'**
  String get filterAllPilots;

  /// No description provided for @filterAllAircraft.
  ///
  /// In en, this message translates to:
  /// **'All aircraft'**
  String get filterAllAircraft;

  /// No description provided for @editSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get editSettings;

  /// No description provided for @pilotTotalHours.
  ///
  /// In en, this message translates to:
  /// **'Pilot total'**
  String get pilotTotalHours;

  /// No description provided for @aircraftTotalHours.
  ///
  /// In en, this message translates to:
  /// **'Aircraft total'**
  String get aircraftTotalHours;

  /// No description provided for @airportDetails.
  ///
  /// In en, this message translates to:
  /// **'Airport Details'**
  String get airportDetails;

  /// No description provided for @downloadMaps.
  ///
  /// In en, this message translates to:
  /// **'Download Maps'**
  String get downloadMaps;

  /// No description provided for @updateMaps.
  ///
  /// In en, this message translates to:
  /// **'Update Maps'**
  String get updateMaps;

  /// No description provided for @lastUpdate.
  ///
  /// In en, this message translates to:
  /// **'Last update: {date}'**
  String lastUpdate(String date);

  /// No description provided for @addArea.
  ///
  /// In en, this message translates to:
  /// **'Add Area'**
  String get addArea;

  /// No description provided for @deleteArea.
  ///
  /// In en, this message translates to:
  /// **'Delete Area'**
  String get deleteArea;

  /// No description provided for @deleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get deleteAll;

  /// No description provided for @areaCount.
  ///
  /// In en, this message translates to:
  /// **'Areas to download: {count}'**
  String areaCount(int count);

  /// No description provided for @noAreasSelected.
  ///
  /// In en, this message translates to:
  /// **'No areas to download'**
  String get noAreasSelected;

  /// No description provided for @selectOfflineArea.
  ///
  /// In en, this message translates to:
  /// **'Select area'**
  String get selectOfflineArea;

  /// No description provided for @drawOfflineAreaHint.
  ///
  /// In en, this message translates to:
  /// **'Drag on the map to draw the area to download.'**
  String get drawOfflineAreaHint;

  /// No description provided for @offlineMapsReady.
  ///
  /// In en, this message translates to:
  /// **'Ready to use offline'**
  String get offlineMapsReady;

  /// No description provided for @offlineMapsDownloadRequired.
  ///
  /// In en, this message translates to:
  /// **'Download required for the selected areas'**
  String get offlineMapsDownloadRequired;

  /// No description provided for @deleteConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get deleteConfirmationTitle;

  /// No description provided for @deleteConfirmationContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all areas and downloaded maps? This action is irreversible and will remove all data from storage.'**
  String get deleteConfirmationContent;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @tileProgress.
  ///
  /// In en, this message translates to:
  /// **'{downloaded} / {total} tiles ({size})'**
  String tileProgress(int downloaded, int total, String size);

  /// No description provided for @downloadingMetadata.
  ///
  /// In en, this message translates to:
  /// **'Downloading country metadata...'**
  String get downloadingMetadata;

  /// No description provided for @metadataProgress.
  ///
  /// In en, this message translates to:
  /// **'{current} / {total} files'**
  String metadataProgress(int current, int total);

  /// No description provided for @lastUpdateDetail.
  ///
  /// In en, this message translates to:
  /// **'({size} - World: {world}, openAIP: {openaip}, Terrain: {terrain}, Metadata: {metadata})'**
  String lastUpdateDetail(
    String size,
    String world,
    String openaip,
    String terrain,
    String metadata,
  );

  /// Button to cancel the current map download
  ///
  /// In en, this message translates to:
  /// **'Cancel Download'**
  String get cancelDownload;

  /// No description provided for @downloadError.
  ///
  /// In en, this message translates to:
  /// **'Error downloading maps. Please check your internet connection.'**
  String get downloadError;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @mapFontSize.
  ///
  /// In en, this message translates to:
  /// **'Map Font Size'**
  String get mapFontSize;

  /// No description provided for @mapControlSize.
  ///
  /// In en, this message translates to:
  /// **'Control Size'**
  String get mapControlSize;

  /// No description provided for @mapDefaultZoom.
  ///
  /// In en, this message translates to:
  /// **'Map Default Zoom'**
  String get mapDefaultZoom;

  /// No description provided for @mapOverviewZoom.
  ///
  /// In en, this message translates to:
  /// **'Map Overview Zoom'**
  String get mapOverviewZoom;

  /// No description provided for @mapFollowZoom.
  ///
  /// In en, this message translates to:
  /// **'Map Follow Zoom'**
  String get mapFollowZoom;

  /// No description provided for @mapFollowPitch.
  ///
  /// In en, this message translates to:
  /// **'Follow map tilt (°)'**
  String get mapFollowPitch;

  /// No description provided for @mapFollowPitchHint.
  ///
  /// In en, this message translates to:
  /// **'A steeper tilt improves the view ahead, but requires more processing power and may make the map stutter.'**
  String get mapFollowPitchHint;

  /// No description provided for @resetSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset Settings'**
  String get resetSettings;

  /// No description provided for @gpsEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable GPS'**
  String get gpsEnable;

  /// No description provided for @gpsWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for GPS...'**
  String get gpsWaiting;

  /// No description provided for @gpsFollow.
  ///
  /// In en, this message translates to:
  /// **'Follow location'**
  String get gpsFollow;

  /// No description provided for @gpsStopFollow.
  ///
  /// In en, this message translates to:
  /// **'Stop following location'**
  String get gpsStopFollow;

  /// No description provided for @cannelloniGateway.
  ///
  /// In en, this message translates to:
  /// **'Cannelloni Gateway'**
  String get cannelloniGateway;

  /// No description provided for @autoSelectDevice.
  ///
  /// In en, this message translates to:
  /// **'Auto-select device'**
  String get autoSelectDevice;

  /// No description provided for @selectedDevice.
  ///
  /// In en, this message translates to:
  /// **'Selected device'**
  String get selectedDevice;

  /// No description provided for @noneSelected.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noneSelected;

  /// No description provided for @flightSettings.
  ///
  /// In en, this message translates to:
  /// **'Flight Settings'**
  String get flightSettings;

  /// No description provided for @inactiveThreshold.
  ///
  /// In en, this message translates to:
  /// **'Inactive (Below minimum)'**
  String get inactiveThreshold;

  /// No description provided for @minErrorThreshold.
  ///
  /// In en, this message translates to:
  /// **'Critically low'**
  String get minErrorThreshold;

  /// No description provided for @minWarningThreshold.
  ///
  /// In en, this message translates to:
  /// **'Dangerously low'**
  String get minWarningThreshold;

  /// No description provided for @maxWarningThreshold.
  ///
  /// In en, this message translates to:
  /// **'Dangerously high'**
  String get maxWarningThreshold;

  /// No description provided for @maxErrorThreshold.
  ///
  /// In en, this message translates to:
  /// **'Critically high'**
  String get maxErrorThreshold;

  /// No description provided for @editThresholdValues.
  ///
  /// In en, this message translates to:
  /// **'Precise settings'**
  String get editThresholdValues;

  /// No description provided for @thresholdValueInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number.'**
  String get thresholdValueInvalid;

  /// No description provided for @thresholdValueOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Value is outside the slider range.'**
  String get thresholdValueOutOfRange;

  /// No description provided for @thresholdValuesOrder.
  ///
  /// In en, this message translates to:
  /// **'Use a value at least as high as the previous threshold.'**
  String get thresholdValuesOrder;

  /// No description provided for @mapSettings.
  ///
  /// In en, this message translates to:
  /// **'Map Settings'**
  String get mapSettings;

  /// No description provided for @operationalThreshold.
  ///
  /// In en, this message translates to:
  /// **'Operational (Normal)'**
  String get operationalThreshold;

  /// No description provided for @flightSpeed.
  ///
  /// In en, this message translates to:
  /// **'Flight Speed'**
  String get flightSpeed;

  /// No description provided for @flightSpeedMaxRange.
  ///
  /// In en, this message translates to:
  /// **'Maximum slider range'**
  String get flightSpeedMaxRange;

  /// No description provided for @moveWidgets.
  ///
  /// In en, this message translates to:
  /// **'Move widgets'**
  String get moveWidgets;

  /// No description provided for @resetWidgetLayout.
  ///
  /// In en, this message translates to:
  /// **'Reset widget positions'**
  String get resetWidgetLayout;

  /// Speed unit in kilometers per hour
  ///
  /// In en, this message translates to:
  /// **'kph'**
  String get speedUnitKmH;

  /// Ground speed label with speed value and unit
  ///
  /// In en, this message translates to:
  /// **'GS {value} {unit}'**
  String gsSpeedLabel(String value, String unit);

  /// Indicator when only GPS speed is available
  ///
  /// In en, this message translates to:
  /// **'GPS ONLY'**
  String get gpsOnly;

  /// Indicator when GPS is not available
  ///
  /// In en, this message translates to:
  /// **'NO GPS'**
  String get noGps;

  /// No description provided for @speedUnitSettings.
  ///
  /// In en, this message translates to:
  /// **'Speed Unit'**
  String get speedUnitSettings;

  /// No description provided for @windSpeedUnitSettings.
  ///
  /// In en, this message translates to:
  /// **'Wind speed unit'**
  String get windSpeedUnitSettings;

  /// No description provided for @speedUnitMs.
  ///
  /// In en, this message translates to:
  /// **'m/s'**
  String get speedUnitMs;

  /// No description provided for @speedUnitMph.
  ///
  /// In en, this message translates to:
  /// **'mph'**
  String get speedUnitMph;

  /// No description provided for @speedUnitKnots.
  ///
  /// In en, this message translates to:
  /// **'knots'**
  String get speedUnitKnots;

  /// Speed unit abbreviation for knots
  ///
  /// In en, this message translates to:
  /// **'kt'**
  String get speedUnitKnotsAbbreviation;

  /// No description provided for @courseLineSettings.
  ///
  /// In en, this message translates to:
  /// **'Course Line'**
  String get courseLineSettings;

  /// No description provided for @courseLineSegmentsCount.
  ///
  /// In en, this message translates to:
  /// **'Segment Count'**
  String get courseLineSegmentsCount;

  /// No description provided for @courseLineSegmentDuration.
  ///
  /// In en, this message translates to:
  /// **'Segment Duration (seconds)'**
  String get courseLineSegmentDuration;

  /// Suffix for duration values with a leading space
  ///
  /// In en, this message translates to:
  /// **' s'**
  String get durationSuffix;

  /// No description provided for @speedDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Speed Details'**
  String get speedDetailsTitle;

  /// No description provided for @iasAvailable.
  ///
  /// In en, this message translates to:
  /// **'IAS Available'**
  String get iasAvailable;

  /// No description provided for @gpsSpeedAvailable.
  ///
  /// In en, this message translates to:
  /// **'GPS Speed Available'**
  String get gpsSpeedAvailable;

  /// No description provided for @gpsAccuracy.
  ///
  /// In en, this message translates to:
  /// **'GPS Accuracy'**
  String get gpsAccuracy;

  /// No description provided for @horizontalAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Horizontal Accuracy'**
  String get horizontalAccuracy;

  /// No description provided for @verticalAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Vertical Accuracy'**
  String get verticalAccuracy;

  /// No description provided for @satelliteCount.
  ///
  /// In en, this message translates to:
  /// **'Satellite Count'**
  String get satelliteCount;

  /// No description provided for @gpsAltitude.
  ///
  /// In en, this message translates to:
  /// **'GPS Altitude'**
  String get gpsAltitude;

  /// No description provided for @valueYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get valueYes;

  /// No description provided for @valueNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get valueNo;

  /// No description provided for @valueNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get valueNotAvailable;

  /// No description provided for @iasShortTitle.
  ///
  /// In en, this message translates to:
  /// **'IAS'**
  String get iasShortTitle;

  /// No description provided for @gsShortTitle.
  ///
  /// In en, this message translates to:
  /// **'GS'**
  String get gsShortTitle;

  /// No description provided for @indicatedAirSpeedShort.
  ///
  /// In en, this message translates to:
  /// **'Indicated Airspeed (IAS)'**
  String get indicatedAirSpeedShort;

  /// No description provided for @groundSpeedShort.
  ///
  /// In en, this message translates to:
  /// **'Ground Speed (GS)'**
  String get groundSpeedShort;

  /// No description provided for @speedSource.
  ///
  /// In en, this message translates to:
  /// **'Speed Source'**
  String get speedSource;

  /// No description provided for @activeThreshold.
  ///
  /// In en, this message translates to:
  /// **'Active Speed Threshold'**
  String get activeThreshold;

  /// No description provided for @gpsSourceInternal.
  ///
  /// In en, this message translates to:
  /// **'Internal GPS (Phone)'**
  String get gpsSourceInternal;

  /// No description provided for @gpsSourceDroneCan.
  ///
  /// In en, this message translates to:
  /// **'DroneCAN (Receiver)'**
  String get gpsSourceDroneCan;

  /// No description provided for @gpsNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Stork GPS Service'**
  String get gpsNotificationTitle;

  /// No description provided for @gpsNotificationText.
  ///
  /// In en, this message translates to:
  /// **'Tracking location in background'**
  String get gpsNotificationText;

  /// No description provided for @locationAccess.
  ///
  /// In en, this message translates to:
  /// **'Location access'**
  String get locationAccess;

  /// No description provided for @backgroundLocation.
  ///
  /// In en, this message translates to:
  /// **'Background location'**
  String get backgroundLocation;

  /// No description provided for @backgroundLocationAllowAllTheTime.
  ///
  /// In en, this message translates to:
  /// **'Allow all the time'**
  String get backgroundLocationAllowAllTheTime;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// No description provided for @privacyPolicyBody.
  ///
  /// In en, this message translates to:
  /// **'STORK collects and uses precise device location for navigation and Black Box flight recording, including in the background when the screen is locked or you switch apps. You can limit location access or revoke it in Android settings. This can interrupt navigation and recording.\n\nSTORK stores flight tracks, pilot and aircraft profiles, routes and settings on your device. Delete individual flights in Flight Records or clear app storage in Android settings to remove local app data. GPX files you export and copies you share remain outside the app. Delete those separately.\n\nOnline providers receive your IP address when you connect. If GPS is unavailable, STORK may use ipapi.co to estimate your location from your IP address. Flight weather sends coordinates to Open-Meteo for forecasts. Traffic services can receive the area you request. If you connect PureTrack, it processes your sign-in and traffic requests.\n\nIf you enable live position sharing, STORK sends your aircraft identifier and position to the Open Glider Network (OGN). Others may see and record your flight. OGN traffic can travel over unencrypted connections. Disable live sharing in aircraft settings to stop future transmissions.\n\nClearing local data does not delete copies held by recipients or providers. Their own privacy and retention policies apply. Contact them directly about deletion.\n\nFor privacy questions, contact the STORK maintainer through the profile at https://github.com/jobes. Do not post personal data or flight tracks in public issues.'**
  String get privacyPolicyBody;

  /// No description provided for @locationAccessDisclosure.
  ///
  /// In en, this message translates to:
  /// **'STORK collects and uses location data to enable navigation and Black Box flight recording, including in the background when the screen is locked or you switch apps. Black Box saves flight tracks on this device. You can export and share them as GPX files. If flight weather is enabled, STORK sends location-derived coordinates to Open-Meteo to request forecasts. If you enable live sharing, STORK sends your position and aircraft identifier to OGN.'**
  String get locationAccessDisclosure;

  /// No description provided for @locationAccessForegroundInstructions.
  ///
  /// In en, this message translates to:
  /// **'You can allow location while using STORK. To review background location later, open Flight Records and select Background location.'**
  String get locationAccessForegroundInstructions;

  /// No description provided for @locationAccessBackgroundInstructions.
  ///
  /// In en, this message translates to:
  /// **'In Android settings, open Permissions, then Location, and select “{option}” to allow background location. You can keep using STORK with location allowed only while using the app.'**
  String locationAccessBackgroundInstructions(String option);

  /// No description provided for @locationAccessContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get locationAccessContinue;

  /// No description provided for @locationAccessOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Android settings'**
  String get locationAccessOpenSettings;

  /// No description provided for @locationAccessSettingsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not open Android settings. Open STORK’s app info in Android settings to review its location permissions.'**
  String get locationAccessSettingsUnavailable;

  /// No description provided for @altitude.
  ///
  /// In en, this message translates to:
  /// **'Altitude'**
  String get altitude;

  /// No description provided for @altitudeSourceBaro.
  ///
  /// In en, this message translates to:
  /// **'BARO (DroneCAN)'**
  String get altitudeSourceBaro;

  /// No description provided for @altitudeSourceGpsReceiver.
  ///
  /// In en, this message translates to:
  /// **'GPS (DroneCAN)'**
  String get altitudeSourceGpsReceiver;

  /// No description provided for @altitudeSourceGpsPhone.
  ///
  /// In en, this message translates to:
  /// **'GPS (Mobile)'**
  String get altitudeSourceGpsPhone;

  /// No description provided for @altitudeSourceNone.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get altitudeSourceNone;

  /// No description provided for @altitudeUnitMeters.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get altitudeUnitMeters;

  /// No description provided for @altitudeUnitSettings.
  ///
  /// In en, this message translates to:
  /// **'Altitude Unit'**
  String get altitudeUnitSettings;

  /// No description provided for @altitudeUnitMetersMsl.
  ///
  /// In en, this message translates to:
  /// **'m MSL'**
  String get altitudeUnitMetersMsl;

  /// No description provided for @altitudeUnitFeetMsl.
  ///
  /// In en, this message translates to:
  /// **'ft MSL'**
  String get altitudeUnitFeetMsl;

  /// No description provided for @altitudeUnitMetersGnd.
  ///
  /// In en, this message translates to:
  /// **'m AGL'**
  String get altitudeUnitMetersGnd;

  /// No description provided for @altitudeUnitFeetGnd.
  ///
  /// In en, this message translates to:
  /// **'ft AGL'**
  String get altitudeUnitFeetGnd;

  /// No description provided for @heightUnitSettings.
  ///
  /// In en, this message translates to:
  /// **'Height Unit (AGL)'**
  String get heightUnitSettings;

  /// No description provided for @altitudeDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Altitude Details'**
  String get altitudeDetailsTitle;

  /// No description provided for @altitudeSource.
  ///
  /// In en, this message translates to:
  /// **'Altitude Source'**
  String get altitudeSource;

  /// No description provided for @autoQnhLabel.
  ///
  /// In en, this message translates to:
  /// **'Automatic QNH Calculation'**
  String get autoQnhLabel;

  /// Label for the current QNH value
  ///
  /// In en, this message translates to:
  /// **'Current QNH'**
  String get currentQnhLabel;

  /// No description provided for @autoQnhHelpTooltip.
  ///
  /// In en, this message translates to:
  /// **'QNH is automatically set at startup on the ground and will be adjusted from GPS during flight because atmospheric pressure changes with weather.'**
  String get autoQnhHelpTooltip;

  /// No description provided for @qnhSetting.
  ///
  /// In en, this message translates to:
  /// **'QNH Setting'**
  String get qnhSetting;

  /// No description provided for @invalidQnhNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid number'**
  String get invalidQnhNumber;

  /// No description provided for @qnhOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Out of range ({min} - {max})'**
  String qnhOutOfRange(String min, String max);

  /// No description provided for @terrainElevation.
  ///
  /// In en, this message translates to:
  /// **'Terrain Elevation'**
  String get terrainElevation;

  /// No description provided for @terrainUnderPosition.
  ///
  /// In en, this message translates to:
  /// **'Terrain under position'**
  String get terrainUnderPosition;

  /// Fallback name for airport
  ///
  /// In en, this message translates to:
  /// **'Airport'**
  String get airport;

  /// Label for frequency badge
  ///
  /// In en, this message translates to:
  /// **'TUNE'**
  String get tune;

  /// Label for the main runway
  ///
  /// In en, this message translates to:
  /// **'Main runway'**
  String get mainRunway;

  /// No description provided for @airportLoadingDetails.
  ///
  /// In en, this message translates to:
  /// **'Loading details...'**
  String get airportLoadingDetails;

  /// No description provided for @airportFailedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load airport details.'**
  String get airportFailedToLoad;

  /// No description provided for @airportNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name: {name}'**
  String airportNameLabel(String name);

  /// No description provided for @airportIcao.
  ///
  /// In en, this message translates to:
  /// **'ICAO: {icao}'**
  String airportIcao(String icao);

  /// No description provided for @airportElevation.
  ///
  /// In en, this message translates to:
  /// **'Elevation'**
  String get airportElevation;

  /// No description provided for @airportFrequencies.
  ///
  /// In en, this message translates to:
  /// **'Frequencies'**
  String get airportFrequencies;

  /// No description provided for @airportRunways.
  ///
  /// In en, this message translates to:
  /// **'Runways'**
  String get airportRunways;

  /// No description provided for @airportPpr.
  ///
  /// In en, this message translates to:
  /// **'PPR'**
  String get airportPpr;

  /// No description provided for @airportPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get airportPrivate;

  /// No description provided for @airportSkydiveActivity.
  ///
  /// In en, this message translates to:
  /// **'Skydive'**
  String get airportSkydiveActivity;

  /// No description provided for @airportWinchOnly.
  ///
  /// In en, this message translates to:
  /// **'Winch'**
  String get airportWinchOnly;

  /// No description provided for @airportRunwayDimension.
  ///
  /// In en, this message translates to:
  /// **'{length}x{width} {unit}'**
  String airportRunwayDimension(String length, String width, String unit);

  /// No description provided for @airportSurface.
  ///
  /// In en, this message translates to:
  /// **'Surface'**
  String get airportSurface;

  /// No description provided for @airportTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get airportTypeLabel;

  /// No description provided for @airportViewOnOpenAip.
  ///
  /// In en, this message translates to:
  /// **'View on openAIP'**
  String get airportViewOnOpenAip;

  /// No description provided for @airportTypeAirport.
  ///
  /// In en, this message translates to:
  /// **'Airport'**
  String get airportTypeAirport;

  /// No description provided for @airportTypeGliderSite.
  ///
  /// In en, this message translates to:
  /// **'Glider Site'**
  String get airportTypeGliderSite;

  /// No description provided for @airportTypeAirfieldCivil.
  ///
  /// In en, this message translates to:
  /// **'Airfield Civil'**
  String get airportTypeAirfieldCivil;

  /// No description provided for @airportTypeInternationalAirport.
  ///
  /// In en, this message translates to:
  /// **'International Airport'**
  String get airportTypeInternationalAirport;

  /// No description provided for @airportTypeHeliportMilitary.
  ///
  /// In en, this message translates to:
  /// **'Heliport Military'**
  String get airportTypeHeliportMilitary;

  /// No description provided for @airportTypeMilitaryAerodrome.
  ///
  /// In en, this message translates to:
  /// **'Military Aerodrome'**
  String get airportTypeMilitaryAerodrome;

  /// No description provided for @airportTypeUltralightFlyingSite.
  ///
  /// In en, this message translates to:
  /// **'Ultralight Flying Site'**
  String get airportTypeUltralightFlyingSite;

  /// No description provided for @airportTypeHeliportCivil.
  ///
  /// In en, this message translates to:
  /// **'Heliport Civil'**
  String get airportTypeHeliportCivil;

  /// No description provided for @airportTypeAerodromeClosed.
  ///
  /// In en, this message translates to:
  /// **'Aerodrome Closed'**
  String get airportTypeAerodromeClosed;

  /// No description provided for @airportTypeIfr.
  ///
  /// In en, this message translates to:
  /// **'IFR'**
  String get airportTypeIfr;

  /// No description provided for @airportTypeAirfieldWater.
  ///
  /// In en, this message translates to:
  /// **'Airfield Water'**
  String get airportTypeAirfieldWater;

  /// No description provided for @airportTypeLandingStrip.
  ///
  /// In en, this message translates to:
  /// **'Landing Strip'**
  String get airportTypeLandingStrip;

  /// No description provided for @airportTypeAgriculturalLandingStrip.
  ///
  /// In en, this message translates to:
  /// **'Agricultural Landing Strip'**
  String get airportTypeAgriculturalLandingStrip;

  /// No description provided for @airportTypeAltiport.
  ///
  /// In en, this message translates to:
  /// **'Altiport'**
  String get airportTypeAltiport;

  /// No description provided for @airportTypeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown ({type})'**
  String airportTypeUnknown(String type);

  /// No description provided for @frequencyTypeApproach.
  ///
  /// In en, this message translates to:
  /// **'Approach'**
  String get frequencyTypeApproach;

  /// No description provided for @frequencyTypeApron.
  ///
  /// In en, this message translates to:
  /// **'Apron'**
  String get frequencyTypeApron;

  /// No description provided for @frequencyTypeArrival.
  ///
  /// In en, this message translates to:
  /// **'Arrival'**
  String get frequencyTypeArrival;

  /// No description provided for @frequencyTypeCenter.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get frequencyTypeCenter;

  /// No description provided for @frequencyTypeCtaf.
  ///
  /// In en, this message translates to:
  /// **'CTAF'**
  String get frequencyTypeCtaf;

  /// No description provided for @frequencyTypeDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get frequencyTypeDelivery;

  /// No description provided for @frequencyTypeDeparture.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get frequencyTypeDeparture;

  /// No description provided for @frequencyTypeFis.
  ///
  /// In en, this message translates to:
  /// **'FIS'**
  String get frequencyTypeFis;

  /// No description provided for @frequencyTypeGliding.
  ///
  /// In en, this message translates to:
  /// **'Gliding'**
  String get frequencyTypeGliding;

  /// No description provided for @frequencyTypeGround.
  ///
  /// In en, this message translates to:
  /// **'Ground'**
  String get frequencyTypeGround;

  /// No description provided for @frequencyTypeInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get frequencyTypeInfo;

  /// No description provided for @frequencyTypeMulticom.
  ///
  /// In en, this message translates to:
  /// **'Multicom'**
  String get frequencyTypeMulticom;

  /// No description provided for @frequencyTypeUnicom.
  ///
  /// In en, this message translates to:
  /// **'Unicom'**
  String get frequencyTypeUnicom;

  /// No description provided for @frequencyTypeRadar.
  ///
  /// In en, this message translates to:
  /// **'Radar'**
  String get frequencyTypeRadar;

  /// No description provided for @frequencyTypeTower.
  ///
  /// In en, this message translates to:
  /// **'Tower'**
  String get frequencyTypeTower;

  /// No description provided for @frequencyTypeAtis.
  ///
  /// In en, this message translates to:
  /// **'ATIS'**
  String get frequencyTypeAtis;

  /// No description provided for @frequencyTypeRadio.
  ///
  /// In en, this message translates to:
  /// **'Radio'**
  String get frequencyTypeRadio;

  /// No description provided for @frequencyTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get frequencyTypeOther;

  /// No description provided for @frequencyTypeAirmet.
  ///
  /// In en, this message translates to:
  /// **'AIRMET'**
  String get frequencyTypeAirmet;

  /// No description provided for @frequencyTypeAwos.
  ///
  /// In en, this message translates to:
  /// **'AWOS'**
  String get frequencyTypeAwos;

  /// No description provided for @frequencyTypeLights.
  ///
  /// In en, this message translates to:
  /// **'Lights'**
  String get frequencyTypeLights;

  /// No description provided for @frequencyTypeVolmet.
  ///
  /// In en, this message translates to:
  /// **'VOLMET'**
  String get frequencyTypeVolmet;

  /// No description provided for @frequencyTypeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown ({type})'**
  String frequencyTypeUnknown(String type);

  /// No description provided for @surfaceAsphalt.
  ///
  /// In en, this message translates to:
  /// **'Asphalt'**
  String get surfaceAsphalt;

  /// No description provided for @surfaceConcrete.
  ///
  /// In en, this message translates to:
  /// **'Concrete'**
  String get surfaceConcrete;

  /// No description provided for @surfaceGrass.
  ///
  /// In en, this message translates to:
  /// **'Grass'**
  String get surfaceGrass;

  /// No description provided for @surfaceSand.
  ///
  /// In en, this message translates to:
  /// **'Sand'**
  String get surfaceSand;

  /// No description provided for @surfaceWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get surfaceWater;

  /// No description provided for @surfaceBituminousTar.
  ///
  /// In en, this message translates to:
  /// **'Bituminous Tar'**
  String get surfaceBituminousTar;

  /// No description provided for @surfaceBrick.
  ///
  /// In en, this message translates to:
  /// **'Brick'**
  String get surfaceBrick;

  /// No description provided for @surfaceMacadam.
  ///
  /// In en, this message translates to:
  /// **'Macadam'**
  String get surfaceMacadam;

  /// No description provided for @surfaceStone.
  ///
  /// In en, this message translates to:
  /// **'Stone'**
  String get surfaceStone;

  /// No description provided for @surfaceCoral.
  ///
  /// In en, this message translates to:
  /// **'Coral'**
  String get surfaceCoral;

  /// No description provided for @surfaceClay.
  ///
  /// In en, this message translates to:
  /// **'Clay'**
  String get surfaceClay;

  /// No description provided for @surfaceLaterite.
  ///
  /// In en, this message translates to:
  /// **'Laterite'**
  String get surfaceLaterite;

  /// No description provided for @surfaceGravel.
  ///
  /// In en, this message translates to:
  /// **'Gravel'**
  String get surfaceGravel;

  /// No description provided for @surfaceEarth.
  ///
  /// In en, this message translates to:
  /// **'Earth'**
  String get surfaceEarth;

  /// No description provided for @surfaceIce.
  ///
  /// In en, this message translates to:
  /// **'Ice'**
  String get surfaceIce;

  /// No description provided for @surfaceSnow.
  ///
  /// In en, this message translates to:
  /// **'Snow'**
  String get surfaceSnow;

  /// No description provided for @surfaceProtectiveLaminate.
  ///
  /// In en, this message translates to:
  /// **'Protective Laminate'**
  String get surfaceProtectiveLaminate;

  /// No description provided for @surfaceMetal.
  ///
  /// In en, this message translates to:
  /// **'Metal'**
  String get surfaceMetal;

  /// No description provided for @surfaceLandingMat.
  ///
  /// In en, this message translates to:
  /// **'Landing Mat'**
  String get surfaceLandingMat;

  /// No description provided for @surfaceUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get surfaceUnknown;

  /// No description provided for @surfaceWood.
  ///
  /// In en, this message translates to:
  /// **'Wood'**
  String get surfaceWood;

  /// No description provided for @surfaceUnknownType.
  ///
  /// In en, this message translates to:
  /// **'Unknown ({type})'**
  String surfaceUnknownType(String type);

  /// Fallback name for airspace
  ///
  /// In en, this message translates to:
  /// **'Airspace'**
  String get airspace;

  /// No description provided for @airspacesTitle.
  ///
  /// In en, this message translates to:
  /// **'Airspaces'**
  String get airspacesTitle;

  /// No description provided for @airspaceClass.
  ///
  /// In en, this message translates to:
  /// **'Class'**
  String get airspaceClass;

  /// No description provided for @airspaceType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get airspaceType;

  /// No description provided for @airspaceLimits.
  ///
  /// In en, this message translates to:
  /// **'Limits'**
  String get airspaceLimits;

  /// No description provided for @airspaceLimitLower.
  ///
  /// In en, this message translates to:
  /// **'Lower Limit'**
  String get airspaceLimitLower;

  /// No description provided for @airspaceLimitUpper.
  ///
  /// In en, this message translates to:
  /// **'Upper Limit'**
  String get airspaceLimitUpper;

  /// No description provided for @airspaceActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get airspaceActivity;

  /// No description provided for @airspaceFrequencies.
  ///
  /// In en, this message translates to:
  /// **'Frequencies'**
  String get airspaceFrequencies;

  /// No description provided for @airspaceViewOnOpenAip.
  ///
  /// In en, this message translates to:
  /// **'View on openAIP'**
  String get airspaceViewOnOpenAip;

  /// No description provided for @airspacesLoadingDetails.
  ///
  /// In en, this message translates to:
  /// **'Loading airspace details...'**
  String get airspacesLoadingDetails;

  /// No description provided for @airspacesFailedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load airspace details.'**
  String get airspacesFailedToLoad;

  /// No description provided for @airspacesAtLocation.
  ///
  /// In en, this message translates to:
  /// **'Airspaces at this location'**
  String get airspacesAtLocation;

  /// No description provided for @airspaceFlagByNotam.
  ///
  /// In en, this message translates to:
  /// **'BY NOTAM'**
  String get airspaceFlagByNotam;

  /// No description provided for @airspaceFlagOnRequest.
  ///
  /// In en, this message translates to:
  /// **'ON REQUEST'**
  String get airspaceFlagOnRequest;

  /// No description provided for @airspaceFlagOnDemand.
  ///
  /// In en, this message translates to:
  /// **'ON DEMAND'**
  String get airspaceFlagOnDemand;

  /// No description provided for @airspaceClassA.
  ///
  /// In en, this message translates to:
  /// **'Class A'**
  String get airspaceClassA;

  /// No description provided for @airspaceClassB.
  ///
  /// In en, this message translates to:
  /// **'Class B'**
  String get airspaceClassB;

  /// No description provided for @airspaceClassC.
  ///
  /// In en, this message translates to:
  /// **'Class C'**
  String get airspaceClassC;

  /// No description provided for @airspaceClassD.
  ///
  /// In en, this message translates to:
  /// **'Class D'**
  String get airspaceClassD;

  /// No description provided for @airspaceClassE.
  ///
  /// In en, this message translates to:
  /// **'Class E'**
  String get airspaceClassE;

  /// No description provided for @airspaceClassF.
  ///
  /// In en, this message translates to:
  /// **'Class F'**
  String get airspaceClassF;

  /// No description provided for @airspaceClassG.
  ///
  /// In en, this message translates to:
  /// **'Class G'**
  String get airspaceClassG;

  /// No description provided for @airspaceClassUnclassified.
  ///
  /// In en, this message translates to:
  /// **'Unclassified / SUA'**
  String get airspaceClassUnclassified;

  /// No description provided for @airspaceClassUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown class'**
  String get airspaceClassUnknown;

  /// No description provided for @airspaceTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get airspaceTypeOther;

  /// No description provided for @airspaceTypeRestricted.
  ///
  /// In en, this message translates to:
  /// **'Restricted'**
  String get airspaceTypeRestricted;

  /// No description provided for @airspaceTypeDanger.
  ///
  /// In en, this message translates to:
  /// **'Danger'**
  String get airspaceTypeDanger;

  /// No description provided for @airspaceTypeProhibited.
  ///
  /// In en, this message translates to:
  /// **'Prohibited'**
  String get airspaceTypeProhibited;

  /// No description provided for @airspaceTypeCtr.
  ///
  /// In en, this message translates to:
  /// **'CTR'**
  String get airspaceTypeCtr;

  /// No description provided for @airspaceTypeTmz.
  ///
  /// In en, this message translates to:
  /// **'TMZ'**
  String get airspaceTypeTmz;

  /// No description provided for @airspaceTypeRmz.
  ///
  /// In en, this message translates to:
  /// **'RMZ'**
  String get airspaceTypeRmz;

  /// No description provided for @airspaceTypeTma.
  ///
  /// In en, this message translates to:
  /// **'TMA'**
  String get airspaceTypeTma;

  /// No description provided for @airspaceTypeTra.
  ///
  /// In en, this message translates to:
  /// **'TRA'**
  String get airspaceTypeTra;

  /// No description provided for @airspaceTypeTsa.
  ///
  /// In en, this message translates to:
  /// **'TSA'**
  String get airspaceTypeTsa;

  /// No description provided for @airspaceTypeFir.
  ///
  /// In en, this message translates to:
  /// **'FIR'**
  String get airspaceTypeFir;

  /// No description provided for @airspaceTypeUir.
  ///
  /// In en, this message translates to:
  /// **'UIR'**
  String get airspaceTypeUir;

  /// No description provided for @airspaceTypeAdiz.
  ///
  /// In en, this message translates to:
  /// **'ADIZ'**
  String get airspaceTypeAdiz;

  /// No description provided for @airspaceTypeAtz.
  ///
  /// In en, this message translates to:
  /// **'ATZ'**
  String get airspaceTypeAtz;

  /// No description provided for @airspaceTypeMatz.
  ///
  /// In en, this message translates to:
  /// **'MATZ'**
  String get airspaceTypeMatz;

  /// No description provided for @airspaceTypeAirway.
  ///
  /// In en, this message translates to:
  /// **'Airway'**
  String get airspaceTypeAirway;

  /// No description provided for @airspaceTypeMtr.
  ///
  /// In en, this message translates to:
  /// **'MTR'**
  String get airspaceTypeMtr;

  /// No description provided for @airspaceTypeAlert.
  ///
  /// In en, this message translates to:
  /// **'Alert Area'**
  String get airspaceTypeAlert;

  /// No description provided for @airspaceTypeWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning Area'**
  String get airspaceTypeWarning;

  /// No description provided for @airspaceTypeProtected.
  ///
  /// In en, this message translates to:
  /// **'Protected Area'**
  String get airspaceTypeProtected;

  /// No description provided for @airspaceTypeHtz.
  ///
  /// In en, this message translates to:
  /// **'HTZ'**
  String get airspaceTypeHtz;

  /// No description provided for @airspaceTypeGliding.
  ///
  /// In en, this message translates to:
  /// **'Gliding Sector'**
  String get airspaceTypeGliding;

  /// No description provided for @airspaceTypeTrp.
  ///
  /// In en, this message translates to:
  /// **'TRP'**
  String get airspaceTypeTrp;

  /// No description provided for @airspaceTypeTiz.
  ///
  /// In en, this message translates to:
  /// **'TIZ'**
  String get airspaceTypeTiz;

  /// No description provided for @airspaceTypeTia.
  ///
  /// In en, this message translates to:
  /// **'TIA'**
  String get airspaceTypeTia;

  /// No description provided for @airspaceTypeMta.
  ///
  /// In en, this message translates to:
  /// **'MTA'**
  String get airspaceTypeMta;

  /// No description provided for @airspaceTypeCta.
  ///
  /// In en, this message translates to:
  /// **'CTA'**
  String get airspaceTypeCta;

  /// No description provided for @airspaceTypeAcc.
  ///
  /// In en, this message translates to:
  /// **'ACC Sector'**
  String get airspaceTypeAcc;

  /// No description provided for @airspaceTypeSport.
  ///
  /// In en, this message translates to:
  /// **'Sport / Recreational Activity'**
  String get airspaceTypeSport;

  /// No description provided for @airspaceTypeLowOverflight.
  ///
  /// In en, this message translates to:
  /// **'Low Altitude Restriction'**
  String get airspaceTypeLowOverflight;

  /// No description provided for @airspaceTypeMrt.
  ///
  /// In en, this message translates to:
  /// **'MRT'**
  String get airspaceTypeMrt;

  /// No description provided for @airspaceTypeTfr.
  ///
  /// In en, this message translates to:
  /// **'TFR'**
  String get airspaceTypeTfr;

  /// No description provided for @airspaceTypeVfr.
  ///
  /// In en, this message translates to:
  /// **'VFR Sector'**
  String get airspaceTypeVfr;

  /// No description provided for @airspaceTypeFis.
  ///
  /// In en, this message translates to:
  /// **'FIS Sector'**
  String get airspaceTypeFis;

  /// No description provided for @airspaceTypeLta.
  ///
  /// In en, this message translates to:
  /// **'LTA'**
  String get airspaceTypeLta;

  /// No description provided for @airspaceTypeUta.
  ///
  /// In en, this message translates to:
  /// **'UTA'**
  String get airspaceTypeUta;

  /// No description provided for @airspaceTypeMctr.
  ///
  /// In en, this message translates to:
  /// **'MCTR'**
  String get airspaceTypeMctr;

  /// No description provided for @airspaceTypeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get airspaceTypeUnknown;

  /// No description provided for @airspaceActivityNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get airspaceActivityNone;

  /// No description provided for @airspaceActivityParachuting.
  ///
  /// In en, this message translates to:
  /// **'Parachuting'**
  String get airspaceActivityParachuting;

  /// No description provided for @airspaceActivityAerobatics.
  ///
  /// In en, this message translates to:
  /// **'Aerobatics'**
  String get airspaceActivityAerobatics;

  /// No description provided for @airspaceActivityAeroclub.
  ///
  /// In en, this message translates to:
  /// **'Aeroclub'**
  String get airspaceActivityAeroclub;

  /// No description provided for @airspaceActivityUlm.
  ///
  /// In en, this message translates to:
  /// **'ULM'**
  String get airspaceActivityUlm;

  /// No description provided for @airspaceActivityGliding.
  ///
  /// In en, this message translates to:
  /// **'Gliding'**
  String get airspaceActivityGliding;

  /// No description provided for @airspaceActivityUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get airspaceActivityUnknown;

  /// No description provided for @airspaceActivityStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get airspaceActivityStatusActive;

  /// No description provided for @airspaceActivityStatusInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get airspaceActivityStatusInactive;

  /// No description provided for @airspaceActivityStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Activity Unknown'**
  String get airspaceActivityStatusUnknown;

  /// No description provided for @airspaceActivityTimeWindow.
  ///
  /// In en, this message translates to:
  /// **'Validity'**
  String get airspaceActivityTimeWindow;

  /// No description provided for @flightTime.
  ///
  /// In en, this message translates to:
  /// **'Flight Time'**
  String get flightTime;

  /// No description provided for @flightDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Flight Details'**
  String get flightDetailsTitle;

  /// No description provided for @flightDuration.
  ///
  /// In en, this message translates to:
  /// **'Flight Duration'**
  String get flightDuration;

  /// No description provided for @flightDistance.
  ///
  /// In en, this message translates to:
  /// **'Flight Distance'**
  String get flightDistance;

  /// No description provided for @flightStartTime.
  ///
  /// In en, this message translates to:
  /// **'Flight Start Time'**
  String get flightStartTime;

  /// No description provided for @navigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get navigation;

  /// No description provided for @navigateToPoint.
  ///
  /// In en, this message translates to:
  /// **'Navigate to point'**
  String get navigateToPoint;

  /// No description provided for @addPointToNavigation.
  ///
  /// In en, this message translates to:
  /// **'Add point to navigation'**
  String get addPointToNavigation;

  /// Cruising true airspeed of the selected aircraft.
  ///
  /// In en, this message translates to:
  /// **'Cruising speed'**
  String get aircraftCruiseSpeed;

  /// No description provided for @groundSpeed.
  ///
  /// In en, this message translates to:
  /// **'Ground speed'**
  String get groundSpeed;

  /// No description provided for @navigationRequiresLocation.
  ///
  /// In en, this message translates to:
  /// **'Navigation requires current location.'**
  String get navigationRequiresLocation;

  /// No description provided for @noNavigationPoints.
  ///
  /// In en, this message translates to:
  /// **'No navigation points. Tap on the map to add points.'**
  String get noNavigationPoints;

  /// No description provided for @leg.
  ///
  /// In en, this message translates to:
  /// **'Leg'**
  String get leg;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @navigationActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get navigationActive;

  /// No description provided for @navigationStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get navigationStopped;

  /// No description provided for @startNavigation.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startNavigation;

  /// No description provided for @stopNavigation.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopNavigation;

  /// No description provided for @clearNavigation.
  ///
  /// In en, this message translates to:
  /// **'Clear route'**
  String get clearNavigation;

  /// No description provided for @clearNavigationConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear the navigation route?'**
  String get clearNavigationConfirm;

  /// No description provided for @navigationDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Navigation Details'**
  String get navigationDetailsTitle;

  /// No description provided for @weatherInWindy.
  ///
  /// In en, this message translates to:
  /// **'Weather in Windy'**
  String get weatherInWindy;

  /// No description provided for @nearestPoint.
  ///
  /// In en, this message translates to:
  /// **'Nearest Point'**
  String get nearestPoint;

  /// No description provided for @destinationPoint.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get destinationPoint;

  /// No description provided for @waypointsList.
  ///
  /// In en, this message translates to:
  /// **'Waypoints List'**
  String get waypointsList;

  /// No description provided for @placeholderDash.
  ///
  /// In en, this message translates to:
  /// **'---'**
  String get placeholderDash;

  /// No description provided for @minutesAbbrev.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesAbbrev;

  /// No description provided for @etaLabel.
  ///
  /// In en, this message translates to:
  /// **'ETA'**
  String get etaLabel;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @navigationEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No route yet'**
  String get navigationEmptyTitle;

  /// No description provided for @navigationEmptyStepMap.
  ///
  /// In en, this message translates to:
  /// **'Open the map with the back arrow.'**
  String get navigationEmptyStepMap;

  /// No description provided for @navigationEmptyStepTap.
  ///
  /// In en, this message translates to:
  /// **'Tap an airport, town or favourite.'**
  String get navigationEmptyStepTap;

  /// No description provided for @navigationEmptyStepAdd.
  ///
  /// In en, this message translates to:
  /// **'Choose \"Add point to navigation\".'**
  String get navigationEmptyStepAdd;

  /// No description provided for @navigationEmptyTip.
  ///
  /// In en, this message translates to:
  /// **'Waypoints can be reordered later.'**
  String get navigationEmptyTip;

  /// No description provided for @navigationAddFromFavourites.
  ///
  /// In en, this message translates to:
  /// **'Add from favourites'**
  String get navigationAddFromFavourites;

  /// No description provided for @navigationWaitingForLocation.
  ///
  /// In en, this message translates to:
  /// **'Waiting for GPS fix…'**
  String get navigationWaitingForLocation;

  /// No description provided for @navigationWaitingForLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Navigation starts automatically once your position is known. Allow location access in system settings if needed.'**
  String get navigationWaitingForLocationHint;

  /// No description provided for @navigationNextWaypoint.
  ///
  /// In en, this message translates to:
  /// **'NEXT'**
  String get navigationNextWaypoint;

  /// No description provided for @navigationDestination.
  ///
  /// In en, this message translates to:
  /// **'DEST'**
  String get navigationDestination;

  /// No description provided for @navigationWaypointDetails.
  ///
  /// In en, this message translates to:
  /// **'Point details'**
  String get navigationWaypointDetails;

  /// No description provided for @navigationRemoveWaypoint.
  ///
  /// In en, this message translates to:
  /// **'Remove point'**
  String get navigationRemoveWaypoint;

  /// No description provided for @navigationWaypointActions.
  ///
  /// In en, this message translates to:
  /// **'Waypoint actions'**
  String get navigationWaypointActions;

  /// No description provided for @navigationRouteActions.
  ///
  /// In en, this message translates to:
  /// **'Route actions'**
  String get navigationRouteActions;

  /// No description provided for @navigationWaypointRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed {name}.'**
  String navigationWaypointRemoved(String name);

  /// No description provided for @navigationWaypointRemovalFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove the waypoint. Please try again.'**
  String get navigationWaypointRemovalFailed;

  /// No description provided for @routeWeatherWarnings.
  ///
  /// In en, this message translates to:
  /// **'Weather warnings on the route ({count})'**
  String routeWeatherWarnings(int count);

  /// No description provided for @routeWeatherDestinationWind.
  ///
  /// In en, this message translates to:
  /// **'Wind at destination'**
  String get routeWeatherDestinationWind;

  /// No description provided for @departureTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Departure time'**
  String get departureTimeTitle;

  /// No description provided for @departureToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get departureToday;

  /// No description provided for @departureNowPreset.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get departureNowPreset;

  /// No description provided for @departureIn30Min.
  ///
  /// In en, this message translates to:
  /// **'+30 min'**
  String get departureIn30Min;

  /// No description provided for @departureIn1Hour.
  ///
  /// In en, this message translates to:
  /// **'+1 h'**
  String get departureIn1Hour;

  /// No description provided for @departureForecastEta.
  ///
  /// In en, this message translates to:
  /// **'Destination ETA: {eta}'**
  String departureForecastEta(String eta);

  /// No description provided for @departureOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Pick a time within the next four days.'**
  String get departureOutOfRange;

  /// No description provided for @departureLocalUtcHint.
  ///
  /// In en, this message translates to:
  /// **'Departure uses local time. Route times are shown in UTC.'**
  String get departureLocalUtcHint;

  /// No description provided for @departureSet.
  ///
  /// In en, this message translates to:
  /// **'Set departure'**
  String get departureSet;

  /// No description provided for @departureInvalidTime.
  ///
  /// In en, this message translates to:
  /// **'Enter a time as HH:mm.'**
  String get departureInvalidTime;

  /// No description provided for @departureShiftEarlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get departureShiftEarlier;

  /// No description provided for @departureShiftLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get departureShiftLater;

  /// No description provided for @altitudeDefaultOption.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get altitudeDefaultOption;

  /// No description provided for @altitudeCustomOption.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get altitudeCustomOption;

  /// No description provided for @altitudeAircraftDefault.
  ///
  /// In en, this message translates to:
  /// **'Aircraft default {value} ft'**
  String altitudeAircraftDefault(String value);

  /// No description provided for @altitudeSetAction.
  ///
  /// In en, this message translates to:
  /// **'Set altitude'**
  String get altitudeSetAction;

  /// No description provided for @altitudeChipValue.
  ///
  /// In en, this message translates to:
  /// **'{value} ft'**
  String altitudeChipValue(String value);

  /// No description provided for @altitudeDefaultChip.
  ///
  /// In en, this message translates to:
  /// **'Default · {value} ft'**
  String altitudeDefaultChip(String value);

  /// No description provided for @altitudeWindPreview.
  ///
  /// In en, this message translates to:
  /// **'Wind at ETA: {value}'**
  String altitudeWindPreview(String value);

  /// No description provided for @altitudeDecrease.
  ///
  /// In en, this message translates to:
  /// **'Lower altitude'**
  String get altitudeDecrease;

  /// No description provided for @altitudeIncrease.
  ///
  /// In en, this message translates to:
  /// **'Raise altitude'**
  String get altitudeIncrease;

  /// No description provided for @flightRecords.
  ///
  /// In en, this message translates to:
  /// **'Flight Records'**
  String get flightRecords;

  /// No description provided for @flightRecordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Flight Records'**
  String get flightRecordsTitle;

  /// No description provided for @flightName.
  ///
  /// In en, this message translates to:
  /// **'Flight Name'**
  String get flightName;

  /// No description provided for @pilotId.
  ///
  /// In en, this message translates to:
  /// **'Pilot ID'**
  String get pilotId;

  /// No description provided for @airplaneId.
  ///
  /// In en, this message translates to:
  /// **'Aircraft ID'**
  String get airplaneId;

  /// No description provided for @editFlight.
  ///
  /// In en, this message translates to:
  /// **'Edit Flight'**
  String get editFlight;

  /// No description provided for @shareGpx.
  ///
  /// In en, this message translates to:
  /// **'Share GPX'**
  String get shareGpx;

  /// No description provided for @downloadGpx.
  ///
  /// In en, this message translates to:
  /// **'Download GPX'**
  String get downloadGpx;

  /// No description provided for @flightRecordsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No flight records found'**
  String get flightRecordsEmpty;

  /// No description provided for @flightDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get flightDate;

  /// No description provided for @startTime.
  ///
  /// In en, this message translates to:
  /// **'Start Time'**
  String get startTime;

  /// No description provided for @endTime.
  ///
  /// In en, this message translates to:
  /// **'End Time'**
  String get endTime;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @shareError.
  ///
  /// In en, this message translates to:
  /// **'Failed to share GPX file'**
  String get shareError;

  /// No description provided for @shareSuccess.
  ///
  /// In en, this message translates to:
  /// **'GPX file shared successfully'**
  String get shareSuccess;

  /// No description provided for @maxAltitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Max altitude'**
  String get maxAltitudeLabel;

  /// No description provided for @totalAscentLabel.
  ///
  /// In en, this message translates to:
  /// **'Total ascent'**
  String get totalAscentLabel;

  /// No description provided for @totalDescentLabel.
  ///
  /// In en, this message translates to:
  /// **'Total descent'**
  String get totalDescentLabel;

  /// No description provided for @avgAltitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Average altitude'**
  String get avgAltitudeLabel;

  /// No description provided for @maxSpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'Max speed'**
  String get maxSpeedLabel;

  /// No description provided for @avgSpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'Average speed'**
  String get avgSpeedLabel;

  /// No description provided for @flownDistanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Flown distance'**
  String get flownDistanceLabel;

  /// No description provided for @maxDistanceTakeoffLabel.
  ///
  /// In en, this message translates to:
  /// **'Max distance from takeoff'**
  String get maxDistanceTakeoffLabel;

  /// No description provided for @avgRpmLabel.
  ///
  /// In en, this message translates to:
  /// **'Average engine RPM'**
  String get avgRpmLabel;

  /// No description provided for @failedToAddNavigationPoint.
  ///
  /// In en, this message translates to:
  /// **'Failed to add navigation point'**
  String get failedToAddNavigationPoint;

  /// No description provided for @pleaseEnterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get pleaseEnterName;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get addToFavorites;

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get favoritesTitle;

  /// No description provided for @favoritePointTitle.
  ///
  /// In en, this message translates to:
  /// **'New favourite point'**
  String get favoritePointTitle;

  /// No description provided for @favoriteIconLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get favoriteIconLabel;

  /// No description provided for @favoriteNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get favoriteNameLabel;

  /// No description provided for @favoriteNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Home airfield'**
  String get favoriteNameHint;

  /// No description provided for @favoriteDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get favoriteDescriptionLabel;

  /// No description provided for @favoriteDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Add a description…'**
  String get favoriteDescriptionHint;

  /// No description provided for @favoriteFormattingHelp.
  ///
  /// In en, this message translates to:
  /// **'Select text and use the toolbar for **bold** and *italic*, or type the markers manually.'**
  String get favoriteFormattingHelp;

  /// No description provided for @favoriteFormatBold.
  ///
  /// In en, this message translates to:
  /// **'Bold'**
  String get favoriteFormatBold;

  /// No description provided for @favoriteFormatItalic.
  ///
  /// In en, this message translates to:
  /// **'Italic'**
  String get favoriteFormatItalic;

  /// No description provided for @favoriteSaved.
  ///
  /// In en, this message translates to:
  /// **'Favourite point saved'**
  String get favoriteSaved;

  /// No description provided for @favoriteFailedToSave.
  ///
  /// In en, this message translates to:
  /// **'Failed to save favourite point'**
  String get favoriteFailedToSave;

  /// No description provided for @favoriteDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Favourite point'**
  String get favoriteDetailsTitle;

  /// No description provided for @favoriteDescriptionEmpty.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get favoriteDescriptionEmpty;

  /// No description provided for @favoriteEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit favourite point'**
  String get favoriteEditTitle;

  /// No description provided for @favoriteFailedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load favourite points'**
  String get favoriteFailedToLoad;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No favourite points yet'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Save points from the map to manage them here.'**
  String get favoritesEmptyHint;

  /// No description provided for @showOnMap.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get showOnMap;

  /// No description provided for @favoriteAddedToNavigation.
  ///
  /// In en, this message translates to:
  /// **'Added to navigation'**
  String get favoriteAddedToNavigation;

  /// No description provided for @favoriteDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete favourite point \"{name}\"?'**
  String favoriteDeleteConfirm(String name);

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @deleteFlightConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String deleteFlightConfirmation(String name);

  /// No description provided for @noTelemetryRecords.
  ///
  /// In en, this message translates to:
  /// **'No telemetry records found for this flight.'**
  String get noTelemetryRecords;

  /// No description provided for @durationHoursSuffix.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get durationHoursSuffix;

  /// No description provided for @durationMinutesSuffix.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get durationMinutesSuffix;

  /// No description provided for @durationSecondsSuffix.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get durationSecondsSuffix;

  /// No description provided for @flightRecordsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load flight records'**
  String get flightRecordsLoadError;

  /// No description provided for @dronecanInstruments.
  ///
  /// In en, this message translates to:
  /// **'DroneCAN instruments'**
  String get dronecanInstruments;

  /// No description provided for @dronecanRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh node information'**
  String get dronecanRefresh;

  /// No description provided for @dronecanRefreshNoNodes.
  ///
  /// In en, this message translates to:
  /// **'No DroneCAN node to refresh'**
  String get dronecanRefreshNoNodes;

  /// No description provided for @dronecanRefreshSuccess.
  ///
  /// In en, this message translates to:
  /// **'Node information refreshed for {count, plural, =1{1 node} other{{count} nodes}}'**
  String dronecanRefreshSuccess(int count);

  /// No description provided for @dronecanRefreshPartial.
  ///
  /// In en, this message translates to:
  /// **'Only {answered} of {requested} nodes answered'**
  String dronecanRefreshPartial(int answered, int requested);

  /// No description provided for @dronecanRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to refresh node information'**
  String get dronecanRefreshFailed;

  /// No description provided for @dronecanInstrumentsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No DroneCAN devices detected'**
  String get dronecanInstrumentsEmpty;

  /// No description provided for @dronecanInstrumentsDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected to a DroneCAN gateway'**
  String get dronecanInstrumentsDisconnected;

  /// No description provided for @dronecanInstrumentsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load DroneCAN devices'**
  String get dronecanInstrumentsLoadError;

  /// No description provided for @dronecanNodeId.
  ///
  /// In en, this message translates to:
  /// **'Node ID'**
  String get dronecanNodeId;

  /// No description provided for @dronecanNodeName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get dronecanNodeName;

  /// No description provided for @dronecanUniqueId.
  ///
  /// In en, this message translates to:
  /// **'Unique ID'**
  String get dronecanUniqueId;

  /// No description provided for @dronecanHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get dronecanHealth;

  /// No description provided for @dronecanMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get dronecanMode;

  /// No description provided for @dronecanUptime.
  ///
  /// In en, this message translates to:
  /// **'Uptime'**
  String get dronecanUptime;

  /// No description provided for @dronecanLastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen'**
  String get dronecanLastSeen;

  /// No description provided for @dronecanHealthOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get dronecanHealthOk;

  /// No description provided for @dronecanHealthWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get dronecanHealthWarning;

  /// No description provided for @dronecanHealthError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get dronecanHealthError;

  /// No description provided for @dronecanHealthCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get dronecanHealthCritical;

  /// No description provided for @dronecanModeOperational.
  ///
  /// In en, this message translates to:
  /// **'Operational'**
  String get dronecanModeOperational;

  /// No description provided for @dronecanModeInitialization.
  ///
  /// In en, this message translates to:
  /// **'Initialization'**
  String get dronecanModeInitialization;

  /// No description provided for @dronecanModeMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get dronecanModeMaintenance;

  /// No description provided for @dronecanModeSoftwareUpdate.
  ///
  /// In en, this message translates to:
  /// **'Software update'**
  String get dronecanModeSoftwareUpdate;

  /// No description provided for @dronecanModeOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get dronecanModeOffline;

  /// No description provided for @dronecanNodeDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'DroneCAN node'**
  String get dronecanNodeDetailsTitle;

  /// No description provided for @dronecanSoftwareVersion.
  ///
  /// In en, this message translates to:
  /// **'Software version'**
  String get dronecanSoftwareVersion;

  /// No description provided for @dronecanVcsCommit.
  ///
  /// In en, this message translates to:
  /// **'VCS commit'**
  String get dronecanVcsCommit;

  /// No description provided for @dronecanImageCrc.
  ///
  /// In en, this message translates to:
  /// **'Image CRC'**
  String get dronecanImageCrc;

  /// No description provided for @dronecanHardwareVersion.
  ///
  /// In en, this message translates to:
  /// **'Hardware version'**
  String get dronecanHardwareVersion;

  /// No description provided for @dronecanCertificateOfAuthenticity.
  ///
  /// In en, this message translates to:
  /// **'Certificate of authenticity'**
  String get dronecanCertificateOfAuthenticity;

  /// No description provided for @dronecanDetailsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Details are not available yet.'**
  String get dronecanDetailsUnavailable;

  /// No description provided for @dronecanVendorStatusCode.
  ///
  /// In en, this message translates to:
  /// **'Vendor status code'**
  String get dronecanVendorStatusCode;

  /// No description provided for @dronecanActionRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get dronecanActionRestart;

  /// No description provided for @dronecanActionTransportStats.
  ///
  /// In en, this message translates to:
  /// **'Transport stats'**
  String get dronecanActionTransportStats;

  /// No description provided for @dronecanActionUpdateFirmware.
  ///
  /// In en, this message translates to:
  /// **'Update firmware'**
  String get dronecanActionUpdateFirmware;

  /// No description provided for @dronecanActionConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Configuration'**
  String get dronecanActionConfiguration;

  /// No description provided for @dronecanRestartConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restart node'**
  String get dronecanRestartConfirmTitle;

  /// No description provided for @dronecanRestartConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Node \"{name}\" (ID {id}) will restart immediately.'**
  String dronecanRestartConfirmMessage(String name, int id);

  /// No description provided for @dronecanRestartConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Restart anyway'**
  String get dronecanRestartConfirmAction;

  /// No description provided for @dronecanRestartRiskUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The node stops sending data for several seconds and everything it provides is unavailable meanwhile.'**
  String get dronecanRestartRiskUnavailable;

  /// No description provided for @dronecanRestartRiskUnsavedConfig.
  ///
  /// In en, this message translates to:
  /// **'Any unsaved node configuration will be lost.'**
  String get dronecanRestartRiskUnsavedConfig;

  /// No description provided for @dronecanRestartRiskInFlight.
  ///
  /// In en, this message translates to:
  /// **'Never restart a node in flight. It can take away instruments you rely on.'**
  String get dronecanRestartRiskInFlight;

  /// No description provided for @dronecanRestartRiskOffline.
  ///
  /// In en, this message translates to:
  /// **'If the restart fails, the node may stay offline until the CAN bus is power-cycled.'**
  String get dronecanRestartRiskOffline;

  /// No description provided for @dronecanRestartSuccess.
  ///
  /// In en, this message translates to:
  /// **'Restart command accepted'**
  String get dronecanRestartSuccess;

  /// No description provided for @dronecanRestartRejected.
  ///
  /// In en, this message translates to:
  /// **'Node rejected the restart'**
  String get dronecanRestartRejected;

  /// No description provided for @dronecanRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Request failed. Check the DroneCAN connection.'**
  String get dronecanRequestFailed;

  /// No description provided for @dronecanTransportStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Transport statistics · {nodeId}'**
  String dronecanTransportStatsTitle(int nodeId);

  /// No description provided for @dronecanStatsAutoRefreshHint.
  ///
  /// In en, this message translates to:
  /// **'Updates every second; the value in brackets is the change since the previous reading.'**
  String get dronecanStatsAutoRefreshHint;

  /// No description provided for @dronecanTransfersTx.
  ///
  /// In en, this message translates to:
  /// **'Transfers TX'**
  String get dronecanTransfersTx;

  /// No description provided for @dronecanTransfersRx.
  ///
  /// In en, this message translates to:
  /// **'Transfers RX'**
  String get dronecanTransfersRx;

  /// No description provided for @dronecanTransferErrors.
  ///
  /// In en, this message translates to:
  /// **'Transfer errors'**
  String get dronecanTransferErrors;

  /// No description provided for @dronecanCanInterfaces.
  ///
  /// In en, this message translates to:
  /// **'CAN interfaces'**
  String get dronecanCanInterfaces;

  /// No description provided for @dronecanFramesTx.
  ///
  /// In en, this message translates to:
  /// **'Frames TX'**
  String get dronecanFramesTx;

  /// No description provided for @dronecanFramesRx.
  ///
  /// In en, this message translates to:
  /// **'Frames RX'**
  String get dronecanFramesRx;

  /// No description provided for @dronecanErrors.
  ///
  /// In en, this message translates to:
  /// **'Errors'**
  String get dronecanErrors;

  /// No description provided for @dronecanNoInterfaceStats.
  ///
  /// In en, this message translates to:
  /// **'No CAN interface statistics reported.'**
  String get dronecanNoInterfaceStats;

  /// No description provided for @dronecanCanInterfaceLabel.
  ///
  /// In en, this message translates to:
  /// **'Interface {index}'**
  String dronecanCanInterfaceLabel(int index);

  /// No description provided for @dronecanFirmwareUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Firmware update'**
  String get dronecanFirmwareUpdateTitle;

  /// No description provided for @dronecanFirmwareUpdateHint.
  ///
  /// In en, this message translates to:
  /// **'Select a DroneCAN firmware image (.bin). The node pulls it over the CAN bus.'**
  String get dronecanFirmwareUpdateHint;

  /// No description provided for @dronecanFirmwareUpdateChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get dronecanFirmwareUpdateChooseFile;

  /// No description provided for @dronecanFirmwareUpdateChangeFile.
  ///
  /// In en, this message translates to:
  /// **'Change file'**
  String get dronecanFirmwareUpdateChangeFile;

  /// No description provided for @dronecanFirmwareUpdateNoFile.
  ///
  /// In en, this message translates to:
  /// **'No firmware file selected'**
  String get dronecanFirmwareUpdateNoFile;

  /// No description provided for @dronecanFirmwareUpdateUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload firmware'**
  String get dronecanFirmwareUpdateUpload;

  /// No description provided for @dronecanFirmwareUpdatePreparing.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the node to request the image…'**
  String get dronecanFirmwareUpdatePreparing;

  /// No description provided for @dronecanFirmwareUpdateUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading firmware…'**
  String get dronecanFirmwareUpdateUploading;

  /// No description provided for @dronecanFirmwareUpdateProgress.
  ///
  /// In en, this message translates to:
  /// **'{percent} % ({transferred} of {total})'**
  String dronecanFirmwareUpdateProgress(
    int percent,
    String transferred,
    String total,
  );

  /// No description provided for @dronecanFirmwareUpdateCompleted.
  ///
  /// In en, this message translates to:
  /// **'Firmware uploaded. The node verifies the image and restarts with the new version.'**
  String get dronecanFirmwareUpdateCompleted;

  /// No description provided for @dronecanFirmwareUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'The firmware update failed.'**
  String get dronecanFirmwareUpdateFailed;

  /// No description provided for @dronecanFirmwareUpdateRejected.
  ///
  /// In en, this message translates to:
  /// **'The node refused the update (error {code}).'**
  String dronecanFirmwareUpdateRejected(int code);

  /// No description provided for @dronecanFirmwareUpdateRejectedWithMessage.
  ///
  /// In en, this message translates to:
  /// **'The node refused the update: {message}'**
  String dronecanFirmwareUpdateRejectedWithMessage(String message);

  /// No description provided for @dronecanFirmwareUpdateTimeout.
  ///
  /// In en, this message translates to:
  /// **'The node stopped requesting firmware data.'**
  String get dronecanFirmwareUpdateTimeout;

  /// No description provided for @dronecanFirmwareUpdateEmptyFile.
  ///
  /// In en, this message translates to:
  /// **'The selected file is empty.'**
  String get dronecanFirmwareUpdateEmptyFile;

  /// No description provided for @dronecanFirmwareUpdateReadFailed.
  ///
  /// In en, this message translates to:
  /// **'The selected file could not be read.'**
  String get dronecanFirmwareUpdateReadFailed;

  /// No description provided for @dronecanFirmwareUpdateNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Firmware update is not supported on this platform.'**
  String get dronecanFirmwareUpdateNotSupported;

  /// No description provided for @dronecanFirmwareUpdateRiskInFlight.
  ///
  /// In en, this message translates to:
  /// **'Never update firmware in flight. The node is unavailable while it updates.'**
  String get dronecanFirmwareUpdateRiskInFlight;

  /// No description provided for @dronecanFirmwareUpdateRiskPower.
  ///
  /// In en, this message translates to:
  /// **'Do not disconnect power or the CAN connection during the upload, the node could be left without usable firmware.'**
  String get dronecanFirmwareUpdateRiskPower;

  /// No description provided for @dronecanFirmwareUpdateRiskDataLoss.
  ///
  /// In en, this message translates to:
  /// **'Updating firmware may erase files on the device. Back them up before updating.'**
  String get dronecanFirmwareUpdateRiskDataLoss;

  /// No description provided for @dronecanFirmwareUpdateRiskRestart.
  ///
  /// In en, this message translates to:
  /// **'The node restarts into its bootloader, then comes back with the new firmware.'**
  String get dronecanFirmwareUpdateRiskRestart;

  /// No description provided for @dronecanFirmwareUpdateKeepOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep this dialog open until the upload finishes.'**
  String get dronecanFirmwareUpdateKeepOpen;

  /// No description provided for @dronecanNodeIdBadge.
  ///
  /// In en, this message translates to:
  /// **'ID {id}'**
  String dronecanNodeIdBadge(int id);

  /// No description provided for @dronecanConfigurationTitle.
  ///
  /// In en, this message translates to:
  /// **'Configuration'**
  String get dronecanConfigurationTitle;

  /// No description provided for @dronecanConfigurationRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get dronecanConfigurationRefresh;

  /// No description provided for @dronecanConfigurationStoreAll.
  ///
  /// In en, this message translates to:
  /// **'Store all'**
  String get dronecanConfigurationStoreAll;

  /// No description provided for @dronecanConfigurationEraseAll.
  ///
  /// In en, this message translates to:
  /// **'Erase all'**
  String get dronecanConfigurationEraseAll;

  /// No description provided for @dronecanConfigurationLoading.
  ///
  /// In en, this message translates to:
  /// **'Reading parameters…'**
  String get dronecanConfigurationLoading;

  /// No description provided for @dronecanConfigurationModifiedHint.
  ///
  /// In en, this message translates to:
  /// **'Values that differ from the default are highlighted.'**
  String get dronecanConfigurationModifiedHint;

  /// No description provided for @dronecanConfigurationParameterCount.
  ///
  /// In en, this message translates to:
  /// **'Parameters: {count}'**
  String dronecanConfigurationParameterCount(int count);

  /// No description provided for @dronecanConfigurationEmpty.
  ///
  /// In en, this message translates to:
  /// **'The node reported no parameters.'**
  String get dronecanConfigurationEmpty;

  /// No description provided for @dronecanConfigurationLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Reading the parameters failed.'**
  String get dronecanConfigurationLoadFailed;

  /// No description provided for @dronecanParameterColumnId.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get dronecanParameterColumnId;

  /// No description provided for @dronecanParameterColumnName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get dronecanParameterColumnName;

  /// No description provided for @dronecanParameterColumnType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get dronecanParameterColumnType;

  /// No description provided for @dronecanParameterColumnValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get dronecanParameterColumnValue;

  /// No description provided for @dronecanParameterEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit value'**
  String get dronecanParameterEditTooltip;

  /// No description provided for @dronecanParameterTypeInteger.
  ///
  /// In en, this message translates to:
  /// **'Integer'**
  String get dronecanParameterTypeInteger;

  /// No description provided for @dronecanParameterTypeReal.
  ///
  /// In en, this message translates to:
  /// **'Real'**
  String get dronecanParameterTypeReal;

  /// No description provided for @dronecanParameterTypeBoolean.
  ///
  /// In en, this message translates to:
  /// **'Boolean'**
  String get dronecanParameterTypeBoolean;

  /// No description provided for @dronecanParameterTypeString.
  ///
  /// In en, this message translates to:
  /// **'String'**
  String get dronecanParameterTypeString;

  /// No description provided for @dronecanParameterTypeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get dronecanParameterTypeEmpty;

  /// No description provided for @dronecanParameterValueTrue.
  ///
  /// In en, this message translates to:
  /// **'true'**
  String get dronecanParameterValueTrue;

  /// No description provided for @dronecanParameterValueFalse.
  ///
  /// In en, this message translates to:
  /// **'false'**
  String get dronecanParameterValueFalse;

  /// No description provided for @dronecanParameterDefaultValue.
  ///
  /// In en, this message translates to:
  /// **'default {value}'**
  String dronecanParameterDefaultValue(String value);

  /// No description provided for @dronecanParameterEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit parameter'**
  String get dronecanParameterEditTitle;

  /// No description provided for @dronecanParameterTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get dronecanParameterTypeLabel;

  /// No description provided for @dronecanParameterValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get dronecanParameterValueLabel;

  /// No description provided for @dronecanParameterMinLabel.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get dronecanParameterMinLabel;

  /// No description provided for @dronecanParameterMaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get dronecanParameterMaxLabel;

  /// No description provided for @dronecanParameterDefaultLabel.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get dronecanParameterDefaultLabel;

  /// No description provided for @dronecanParameterInvalidInteger.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number.'**
  String get dronecanParameterInvalidInteger;

  /// No description provided for @dronecanParameterInvalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number.'**
  String get dronecanParameterInvalidNumber;

  /// No description provided for @dronecanParameterOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Value must be between {min} and {max}.'**
  String dronecanParameterOutOfRange(String min, String max);

  /// No description provided for @dronecanParameterBelowMin.
  ///
  /// In en, this message translates to:
  /// **'Value must be at least {min}.'**
  String dronecanParameterBelowMin(String min);

  /// No description provided for @dronecanParameterAboveMax.
  ///
  /// In en, this message translates to:
  /// **'Value must be at most {max}.'**
  String dronecanParameterAboveMax(String max);

  /// No description provided for @dronecanParameterStringTooLong.
  ///
  /// In en, this message translates to:
  /// **'The text is too long (max {max} characters).'**
  String dronecanParameterStringTooLong(int max);

  /// No description provided for @dronecanParameterSetSuccess.
  ///
  /// In en, this message translates to:
  /// **'Parameter {name} updated'**
  String dronecanParameterSetSuccess(String name);

  /// No description provided for @dronecanParameterSetFailed.
  ///
  /// In en, this message translates to:
  /// **'Parameter {name} could not be updated'**
  String dronecanParameterSetFailed(String name);

  /// No description provided for @dronecanConfigurationStoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Configuration stored to the node'**
  String get dronecanConfigurationStoreSuccess;

  /// No description provided for @dronecanConfigurationStoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Storing the configuration failed'**
  String get dronecanConfigurationStoreFailed;

  /// No description provided for @dronecanConfigurationEraseConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Erase configuration'**
  String get dronecanConfigurationEraseConfirmTitle;

  /// No description provided for @dronecanConfigurationEraseConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'All parameters of \"{name}\" (ID {id}) return to their defaults. Unsaved changes are lost and the node may need a restart.'**
  String dronecanConfigurationEraseConfirmMessage(String name, int id);

  /// No description provided for @dronecanConfigurationEraseConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get dronecanConfigurationEraseConfirmAction;

  /// No description provided for @dronecanConfigurationEraseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Configuration erased'**
  String get dronecanConfigurationEraseSuccess;

  /// No description provided for @dronecanConfigurationEraseFailed.
  ///
  /// In en, this message translates to:
  /// **'Erasing the configuration failed'**
  String get dronecanConfigurationEraseFailed;

  /// Number of takeoffs/flights
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 takeoff} other{{count} takeoffs}}'**
  String takeoffsCount(int count);

  /// No description provided for @flightNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get flightNotes;

  /// No description provided for @enterPilotPin.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN code for pilot \"{name}\":'**
  String enterPilotPin(String name);

  /// No description provided for @pinCode.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get pinCode;

  /// No description provided for @incorrectPin.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN code!'**
  String get incorrectPin;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @selectPilotTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Pilot'**
  String get selectPilotTitle;

  /// No description provided for @deletePilotTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Pilot'**
  String get deletePilotTitle;

  /// No description provided for @deletePilotConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete pilot \"{name}\"? This action is irreversible and will delete all their settings.'**
  String deletePilotConfirm(String name);

  /// No description provided for @deletePilotPinPrompt.
  ///
  /// In en, this message translates to:
  /// **'Delete Pilot'**
  String get deletePilotPinPrompt;

  /// No description provided for @pilotDeletedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Pilot \"{name}\" has been deleted.'**
  String pilotDeletedSnackbar(String name);

  /// Error message for settings update failure
  ///
  /// In en, this message translates to:
  /// **'Failed to update settings: {error}'**
  String settingsUpdateFailed(String error);

  /// Dialog title for creating a new aircraft
  ///
  /// In en, this message translates to:
  /// **'Add Aircraft'**
  String get addAircraftTitle;

  /// No description provided for @aircraftNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Registration Mark / Name'**
  String get aircraftNameLabel;

  /// No description provided for @aircraftNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter aircraft name!'**
  String get aircraftNameRequired;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @switchAircraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch Aircraft'**
  String get switchAircraftTitle;

  /// No description provided for @addNewAircraft.
  ///
  /// In en, this message translates to:
  /// **'Add new aircraft'**
  String get addNewAircraft;

  /// No description provided for @savedAircraftsSection.
  ///
  /// In en, this message translates to:
  /// **'Saved Aircraft'**
  String get savedAircraftsSection;

  /// No description provided for @noAircraftsCreated.
  ///
  /// In en, this message translates to:
  /// **'No aircraft have been created yet.'**
  String get noAircraftsCreated;

  /// No description provided for @deselectAircraft.
  ///
  /// In en, this message translates to:
  /// **'Deselect Aircraft (Unknown)'**
  String get deselectAircraft;

  /// No description provided for @errorPrefix.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data'**
  String get errorPrefix;

  /// No description provided for @aircraftSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Aircraft Settings'**
  String get aircraftSettingsTitle;

  /// No description provided for @initialFlightHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Initial Flight Hours'**
  String get initialFlightHoursLabel;

  /// No description provided for @hoursExampleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 10.5'**
  String get hoursExampleHint;

  /// No description provided for @invalidFlightHours.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid flight hours!'**
  String get invalidFlightHours;

  /// No description provided for @initialHoursSaved.
  ///
  /// In en, this message translates to:
  /// **'Initial flight hours saved.'**
  String get initialHoursSaved;

  /// No description provided for @initialFlightsLabel.
  ///
  /// In en, this message translates to:
  /// **'Initial Flights'**
  String get initialFlightsLabel;

  /// No description provided for @flightsExampleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 24'**
  String get flightsExampleHint;

  /// No description provided for @invalidFlights.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid number of flights!'**
  String get invalidFlights;

  /// No description provided for @initialFlightsSaved.
  ///
  /// In en, this message translates to:
  /// **'Initial number of flights saved.'**
  String get initialFlightsSaved;

  /// No description provided for @deleteAircraftButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Aircraft'**
  String get deleteAircraftButton;

  /// No description provided for @deleteAircraftConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete aircraft \"{name}\"?'**
  String deleteAircraftConfirm(String name);

  /// No description provided for @aircraftDeletedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Aircraft \"{name}\" has been deleted.'**
  String aircraftDeletedSnackbar(String name);

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @addPilotTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Pilot'**
  String get addPilotTitle;

  /// No description provided for @pilotNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Pilot Name'**
  String get pilotNameLabel;

  /// No description provided for @pilotNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter pilot name!'**
  String get pilotNameRequired;

  /// No description provided for @optionalPinLabel.
  ///
  /// In en, this message translates to:
  /// **'Optional PIN code (digits only)'**
  String get optionalPinLabel;

  /// No description provided for @switchPilotTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch Pilot'**
  String get switchPilotTitle;

  /// No description provided for @addNewPilot.
  ///
  /// In en, this message translates to:
  /// **'Add new pilot'**
  String get addNewPilot;

  /// No description provided for @savedProfilesSection.
  ///
  /// In en, this message translates to:
  /// **'Saved Profiles'**
  String get savedProfilesSection;

  /// No description provided for @noPilotsCreated.
  ///
  /// In en, this message translates to:
  /// **'No pilots have been created yet.'**
  String get noPilotsCreated;

  /// No description provided for @protectedByPin.
  ///
  /// In en, this message translates to:
  /// **'Protected by PIN'**
  String get protectedByPin;

  /// No description provided for @noPin.
  ///
  /// In en, this message translates to:
  /// **'No PIN'**
  String get noPin;

  /// No description provided for @profileAndAircraftPageTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile & Aircraft'**
  String get profileAndAircraftPageTitle;

  /// No description provided for @pilotUppercase.
  ///
  /// In en, this message translates to:
  /// **'PILOT'**
  String get pilotUppercase;

  /// No description provided for @aircraftUppercase.
  ///
  /// In en, this message translates to:
  /// **'AIRCRAFT'**
  String get aircraftUppercase;

  /// No description provided for @accessSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Access Settings'**
  String get accessSettingsTitle;

  /// No description provided for @noPilotSelected.
  ///
  /// In en, this message translates to:
  /// **'No Pilot Selected'**
  String get noPilotSelected;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @notLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'Logged out'**
  String get notLoggedIn;

  /// No description provided for @localProfile.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get localProfile;

  /// No description provided for @hoursFlown.
  ///
  /// In en, this message translates to:
  /// **'Hours flown: {hours}'**
  String hoursFlown(String hours);

  /// No description provided for @noActivePilot.
  ///
  /// In en, this message translates to:
  /// **'No Active Pilot'**
  String get noActivePilot;

  /// No description provided for @noActivePilotInstructions.
  ///
  /// In en, this message translates to:
  /// **'To view flight statistics and configure settings, select an active pilot from the list above.'**
  String get noActivePilotInstructions;

  /// No description provided for @pilotFlightStats.
  ///
  /// In en, this message translates to:
  /// **'Pilot Flight Statistics'**
  String get pilotFlightStats;

  /// No description provided for @aircraftFlightStats.
  ///
  /// In en, this message translates to:
  /// **'Aircraft Flight Statistics'**
  String get aircraftFlightStats;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @thisYear.
  ///
  /// In en, this message translates to:
  /// **'This Year'**
  String get thisYear;

  /// No description provided for @overall.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get overall;

  /// No description provided for @statsCalcError.
  ///
  /// In en, this message translates to:
  /// **'Failed to calculate statistics'**
  String get statsCalcError;

  /// No description provided for @aircraftStatsCalcError.
  ///
  /// In en, this message translates to:
  /// **'Failed to calculate aircraft statistics'**
  String get aircraftStatsCalcError;

  /// No description provided for @pilotSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pilot Settings'**
  String get pilotSettingsTitle;

  /// No description provided for @pinSecurityLabel.
  ///
  /// In en, this message translates to:
  /// **'PIN Code Security'**
  String get pinSecurityLabel;

  /// No description provided for @newPinHint.
  ///
  /// In en, this message translates to:
  /// **'New PIN (empty to disable)'**
  String get newPinHint;

  /// No description provided for @pilotPinUpdatedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Pilot PIN code has been updated.'**
  String get pilotPinUpdatedSnackbar;

  /// No description provided for @deselectPilot.
  ///
  /// In en, this message translates to:
  /// **'Deselect Pilot'**
  String get deselectPilot;

  /// No description provided for @hoursMinutesFormat.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String hoursMinutesFormat(int hours, int minutes);

  /// No description provided for @hoursMinutesFallback.
  ///
  /// In en, this message translates to:
  /// **'---h --m'**
  String get hoursMinutesFallback;

  /// No description provided for @errorLoadingSettings.
  ///
  /// In en, this message translates to:
  /// **'Error loading settings'**
  String get errorLoadingSettings;

  /// No description provided for @tempUnitCelsius.
  ///
  /// In en, this message translates to:
  /// **'Celsius'**
  String get tempUnitCelsius;

  /// No description provided for @tempUnitKelvin.
  ///
  /// In en, this message translates to:
  /// **'Kelvin'**
  String get tempUnitKelvin;

  /// No description provided for @tempUnitFahrenheit.
  ///
  /// In en, this message translates to:
  /// **'Fahrenheit'**
  String get tempUnitFahrenheit;

  /// No description provided for @temperatureUnitSettings.
  ///
  /// In en, this message translates to:
  /// **'Temperature Unit'**
  String get temperatureUnitSettings;

  /// No description provided for @pressureUnitSettings.
  ///
  /// In en, this message translates to:
  /// **'Pressure Unit'**
  String get pressureUnitSettings;

  /// No description provided for @oilTemperature.
  ///
  /// In en, this message translates to:
  /// **'Oil Temperature'**
  String get oilTemperature;

  /// No description provided for @oilTemperatureShort.
  ///
  /// In en, this message translates to:
  /// **'Oil T.'**
  String get oilTemperatureShort;

  /// No description provided for @oilTemperatureSettings.
  ///
  /// In en, this message translates to:
  /// **'Oil Temperature'**
  String get oilTemperatureSettings;

  /// No description provided for @oilTempMaxRange.
  ///
  /// In en, this message translates to:
  /// **'Maximum Oil Temperature Range'**
  String get oilTempMaxRange;

  /// No description provided for @oilPressure.
  ///
  /// In en, this message translates to:
  /// **'Oil Pressure'**
  String get oilPressure;

  /// No description provided for @oilPressureShort.
  ///
  /// In en, this message translates to:
  /// **'Oil P.'**
  String get oilPressureShort;

  /// No description provided for @oilPressureSettings.
  ///
  /// In en, this message translates to:
  /// **'Oil Pressure'**
  String get oilPressureSettings;

  /// No description provided for @oilPressureMaxRange.
  ///
  /// In en, this message translates to:
  /// **'Maximum Oil Pressure Range'**
  String get oilPressureMaxRange;

  /// No description provided for @cylinderHeadTemperatureShort.
  ///
  /// In en, this message translates to:
  /// **'CHT'**
  String get cylinderHeadTemperatureShort;

  /// No description provided for @chtTemperature.
  ///
  /// In en, this message translates to:
  /// **'Cylinder Head Temperature (CHT)'**
  String get chtTemperature;

  /// No description provided for @chtTemperatureSettings.
  ///
  /// In en, this message translates to:
  /// **'Cylinder Head Temperature (CHT)'**
  String get chtTemperatureSettings;

  /// No description provided for @chtMaxRange.
  ///
  /// In en, this message translates to:
  /// **'Maximum Cylinder Head Temperature Range'**
  String get chtMaxRange;

  /// No description provided for @egtTemperature.
  ///
  /// In en, this message translates to:
  /// **'Exhaust Gas Temperature'**
  String get egtTemperature;

  /// No description provided for @egtTemperatureShort.
  ///
  /// In en, this message translates to:
  /// **'EGT'**
  String get egtTemperatureShort;

  /// No description provided for @egtTemperatureSettings.
  ///
  /// In en, this message translates to:
  /// **'Exhaust Gas Temperature'**
  String get egtTemperatureSettings;

  /// No description provided for @egtMaxRange.
  ///
  /// In en, this message translates to:
  /// **'Maximum Exhaust Gas Temperature Range'**
  String get egtMaxRange;

  /// No description provided for @fuelTankStatus.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get fuelTankStatus;

  /// No description provided for @fuelTankStatusShort.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get fuelTankStatusShort;

  /// No description provided for @fuelTankStatusSettings.
  ///
  /// In en, this message translates to:
  /// **'Fuel Tank'**
  String get fuelTankStatusSettings;

  /// No description provided for @engineRpm.
  ///
  /// In en, this message translates to:
  /// **'Engine RPM'**
  String get engineRpm;

  /// No description provided for @engineRpmShort.
  ///
  /// In en, this message translates to:
  /// **'RPM'**
  String get engineRpmShort;

  /// No description provided for @rpmThresholds.
  ///
  /// In en, this message translates to:
  /// **'Engine RPM Thresholds'**
  String get rpmThresholds;

  /// No description provided for @rpmMaxRange.
  ///
  /// In en, this message translates to:
  /// **'Maximum RPM slider range'**
  String get rpmMaxRange;

  /// No description provided for @vhfRadioTitle.
  ///
  /// In en, this message translates to:
  /// **'Radio COM{instance}'**
  String vhfRadioTitle(int instance);

  /// No description provided for @vhfRadioActive.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get vhfRadioActive;

  /// No description provided for @vhfRadioStandby.
  ///
  /// In en, this message translates to:
  /// **'STANDBY'**
  String get vhfRadioStandby;

  /// No description provided for @vhfRadioNoName.
  ///
  /// In en, this message translates to:
  /// **'No name'**
  String get vhfRadioNoName;

  /// No description provided for @vhfRadioSwapTooltip.
  ///
  /// In en, this message translates to:
  /// **'Swap frequencies'**
  String get vhfRadioSwapTooltip;

  /// No description provided for @vhfRadioNearbyFrequencies.
  ///
  /// In en, this message translates to:
  /// **'Nearby frequencies'**
  String get vhfRadioNearbyFrequencies;

  /// No description provided for @vhfRadioAdvancedManual.
  ///
  /// In en, this message translates to:
  /// **'Advanced / Manual'**
  String get vhfRadioAdvancedManual;

  /// No description provided for @vhfRadioNearbyAirports.
  ///
  /// In en, this message translates to:
  /// **'Nearby airports'**
  String get vhfRadioNearbyAirports;

  /// No description provided for @vhfRadioNoAirportsNearby.
  ///
  /// In en, this message translates to:
  /// **'No airports nearby'**
  String get vhfRadioNoAirportsNearby;

  /// No description provided for @vhfRadioFavourites.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get vhfRadioFavourites;

  /// No description provided for @vhfRadioManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get vhfRadioManage;

  /// No description provided for @vhfRadioNoFavoriteFrequencies.
  ///
  /// In en, this message translates to:
  /// **'No favourite frequencies'**
  String get vhfRadioNoFavoriteFrequencies;

  /// No description provided for @vhfRadioAirspaces.
  ///
  /// In en, this message translates to:
  /// **'Airspaces'**
  String get vhfRadioAirspaces;

  /// No description provided for @vhfRadioNoAirspacesNearby.
  ///
  /// In en, this message translates to:
  /// **'No airspaces nearby'**
  String get vhfRadioNoAirspacesNearby;

  /// No description provided for @vhfRadioInside.
  ///
  /// In en, this message translates to:
  /// **'inside'**
  String get vhfRadioInside;

  /// No description provided for @vhfRadioBackToList.
  ///
  /// In en, this message translates to:
  /// **'Back to list'**
  String get vhfRadioBackToList;

  /// No description provided for @vhfRadioActiveFreqLabel.
  ///
  /// In en, this message translates to:
  /// **'Active Frequency (MHz)'**
  String get vhfRadioActiveFreqLabel;

  /// No description provided for @vhfRadioActiveNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Active station name'**
  String get vhfRadioActiveNameLabel;

  /// No description provided for @vhfRadioApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get vhfRadioApply;

  /// No description provided for @vhfRadioStandbyFreqLabel.
  ///
  /// In en, this message translates to:
  /// **'Standby Frequency (MHz)'**
  String get vhfRadioStandbyFreqLabel;

  /// No description provided for @vhfRadioStandbyNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Standby station name'**
  String get vhfRadioStandbyNameLabel;

  /// No description provided for @vhfRadioDualWatch.
  ///
  /// In en, this message translates to:
  /// **'Dual Watch'**
  String get vhfRadioDualWatch;

  /// No description provided for @vhfRadioHideAudio.
  ///
  /// In en, this message translates to:
  /// **'Hide audio settings'**
  String get vhfRadioHideAudio;

  /// No description provided for @vhfRadioShowAudio.
  ///
  /// In en, this message translates to:
  /// **'Show audio settings'**
  String get vhfRadioShowAudio;

  /// No description provided for @vhfRadioVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get vhfRadioVolume;

  /// No description provided for @vhfRadioSquelch.
  ///
  /// In en, this message translates to:
  /// **'Squelch'**
  String get vhfRadioSquelch;

  /// No description provided for @vhfRadioVox.
  ///
  /// In en, this message translates to:
  /// **'VOX Sensitivity'**
  String get vhfRadioVox;

  /// No description provided for @vhfRadioIntercom.
  ///
  /// In en, this message translates to:
  /// **'Intercom Volume'**
  String get vhfRadioIntercom;

  /// No description provided for @vhfRadioMicrophonesGain.
  ///
  /// In en, this message translates to:
  /// **'Microphones (Gain)'**
  String get vhfRadioMicrophonesGain;

  /// No description provided for @vhfRadioMicrophoneN.
  ///
  /// In en, this message translates to:
  /// **'Microphone {n}'**
  String vhfRadioMicrophoneN(int n);

  /// No description provided for @vhfRadioSaveChange.
  ///
  /// In en, this message translates to:
  /// **'Save change'**
  String get vhfRadioSaveChange;

  /// No description provided for @vhfRadioErrorActiveFreq.
  ///
  /// In en, this message translates to:
  /// **'Active frequency must be a valid aviation frequency (118.000 – 136.995 MHz).'**
  String get vhfRadioErrorActiveFreq;

  /// No description provided for @vhfRadioErrorStandbyFreq.
  ///
  /// In en, this message translates to:
  /// **'Standby frequency must be a valid aviation frequency (118.000 – 136.995 MHz).'**
  String get vhfRadioErrorStandbyFreq;

  /// No description provided for @vhfRadioErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'DroneCAN did not respond to {action} (timeout 1 s).'**
  String vhfRadioErrorTimeout(String action);

  /// No description provided for @vhfRadioErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Failed to {action}: {error}'**
  String vhfRadioErrorGeneric(String action, String error);

  /// No description provided for @vhfRadioErrorFlip.
  ///
  /// In en, this message translates to:
  /// **'Flip failed: {error}'**
  String vhfRadioErrorFlip(String error);

  /// No description provided for @vhfRadioErrorInvalidFreq.
  ///
  /// In en, this message translates to:
  /// **'Frequency {freq} MHz is not valid.'**
  String vhfRadioErrorInvalidFreq(String freq);

  /// No description provided for @vhfRadioDronecanError.
  ///
  /// In en, this message translates to:
  /// **'DroneCAN request error (status: {status})'**
  String vhfRadioDronecanError(int status);

  /// No description provided for @vhfRadioFreqOutOfBand.
  ///
  /// In en, this message translates to:
  /// **'Frequency is outside aviation band (118.000 – 136.995 MHz).'**
  String get vhfRadioFreqOutOfBand;

  /// No description provided for @manageFavoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Favourites'**
  String get manageFavoritesTitle;

  /// No description provided for @manageFavoritesAddNew.
  ///
  /// In en, this message translates to:
  /// **'Add new frequency'**
  String get manageFavoritesAddNew;

  /// No description provided for @manageFavoritesFreqLabel.
  ///
  /// In en, this message translates to:
  /// **'Frequency (MHz)'**
  String get manageFavoritesFreqLabel;

  /// No description provided for @manageFavoritesFreqHint.
  ///
  /// In en, this message translates to:
  /// **'118.000'**
  String get manageFavoritesFreqHint;

  /// No description provided for @manageFavoritesNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Station name'**
  String get manageFavoritesNameLabel;

  /// No description provided for @manageFavoritesNameHint.
  ///
  /// In en, this message translates to:
  /// **'FIR Bratislava'**
  String get manageFavoritesNameHint;

  /// No description provided for @manageFavoritesAddToList.
  ///
  /// In en, this message translates to:
  /// **'Add to list'**
  String get manageFavoritesAddToList;

  /// No description provided for @manageFavoritesListTitle.
  ///
  /// In en, this message translates to:
  /// **'Favourites list (drag to reorder)'**
  String get manageFavoritesListTitle;

  /// No description provided for @manageFavoritesEmpty.
  ///
  /// In en, this message translates to:
  /// **'The list is empty.'**
  String get manageFavoritesEmpty;

  /// No description provided for @manageFavoritesInvalidFreq.
  ///
  /// In en, this message translates to:
  /// **'Invalid aviation frequency (118.000 - 136.975 MHz).'**
  String get manageFavoritesInvalidFreq;

  /// No description provided for @manageFavoritesNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name must not be empty.'**
  String get manageFavoritesNameRequired;

  /// No description provided for @manageFavoritesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading favourites: {error}'**
  String manageFavoritesLoadError(String error);

  /// No description provided for @radioNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Radio is not connected'**
  String get radioNotConnected;

  /// No description provided for @radioSetAsActive.
  ///
  /// In en, this message translates to:
  /// **'Set as ACTIVE'**
  String get radioSetAsActive;

  /// No description provided for @radioSetAsStandby.
  ///
  /// In en, this message translates to:
  /// **'Set as STANDBY'**
  String get radioSetAsStandby;

  /// No description provided for @radioSetFreqError.
  ///
  /// In en, this message translates to:
  /// **'Error setting frequency: {error}'**
  String radioSetFreqError(String error);

  /// No description provided for @varioTitle.
  ///
  /// In en, this message translates to:
  /// **'Vario'**
  String get varioTitle;

  /// No description provided for @varioDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Vario Details'**
  String get varioDetailsTitle;

  /// No description provided for @varioUnitMs.
  ///
  /// In en, this message translates to:
  /// **'m/s'**
  String get varioUnitMs;

  /// No description provided for @varioSourceBaro.
  ///
  /// In en, this message translates to:
  /// **'BARO (Pressure)'**
  String get varioSourceBaro;

  /// No description provided for @varioSourceGps.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get varioSourceGps;

  /// No description provided for @varioSourceNone.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get varioSourceNone;

  /// No description provided for @varioCurrentValue.
  ///
  /// In en, this message translates to:
  /// **'Vertical Speed'**
  String get varioCurrentValue;

  /// No description provided for @varioSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get varioSourceLabel;

  /// No description provided for @varioAirPressure.
  ///
  /// In en, this message translates to:
  /// **'Air Pressure'**
  String get varioAirPressure;

  /// No description provided for @varioQnhUsed.
  ///
  /// In en, this message translates to:
  /// **'QNH used'**
  String get varioQnhUsed;

  /// No description provided for @varioLastUpdate.
  ///
  /// In en, this message translates to:
  /// **'Last Update'**
  String get varioLastUpdate;

  /// No description provided for @ognSettingsSection.
  ///
  /// In en, this message translates to:
  /// **'OGN Configuration'**
  String get ognSettingsSection;

  /// No description provided for @sendLivePosition.
  ///
  /// In en, this message translates to:
  /// **'Send Live Position'**
  String get sendLivePosition;

  /// No description provided for @sendLivePositionDesc.
  ///
  /// In en, this message translates to:
  /// **'Send live tracking data to OGN servers'**
  String get sendLivePositionDesc;

  /// No description provided for @ognDeviceIdLabel.
  ///
  /// In en, this message translates to:
  /// **'OGN Device ID'**
  String get ognDeviceIdLabel;

  /// No description provided for @ognDeviceIdHint.
  ///
  /// In en, this message translates to:
  /// **'Enter 6-char OGN ID'**
  String get ognDeviceIdHint;

  /// No description provided for @ognGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'How to get an OGN ID:'**
  String get ognGuideTitle;

  /// No description provided for @ognGuideStep1.
  ///
  /// In en, this message translates to:
  /// **'1. Visit the free database ddb.glidernet.org.'**
  String get ognGuideStep1;

  /// No description provided for @ognGuideStep2.
  ///
  /// In en, this message translates to:
  /// **'2. Register your aircraft (choose device type: OGN Tracker / Lyntia / School, or link to your FLARM/ICAO code).'**
  String get ognGuideStep2;

  /// No description provided for @ognGuideStep3.
  ///
  /// In en, this message translates to:
  /// **'3. The system will generate a unique 6-character device ID (e.g. ICA74F), which you enter in this app. From then on, other pilots and rescue services will see you.'**
  String get ognGuideStep3;

  /// No description provided for @trafficTitle.
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get trafficTitle;

  /// No description provided for @aircraftCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Aircraft count'**
  String get aircraftCountLabel;

  /// No description provided for @callsignRegistrationLabel.
  ///
  /// In en, this message translates to:
  /// **'Callsign / Registration'**
  String get callsignRegistrationLabel;

  /// No description provided for @absoluteAltitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Absolute Altitude (AMSL)'**
  String get absoluteAltitudeLabel;

  /// No description provided for @relativeAltitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Relative Altitude'**
  String get relativeAltitudeLabel;

  /// No description provided for @groundSpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'Ground Speed'**
  String get groundSpeedLabel;

  /// No description provided for @verticalSpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'Vertical Speed (Vario)'**
  String get verticalSpeedLabel;

  /// No description provided for @distanceFromUsLabel.
  ///
  /// In en, this message translates to:
  /// **'Distance from our position'**
  String get distanceFromUsLabel;

  /// No description provided for @gliderType.
  ///
  /// In en, this message translates to:
  /// **'Glider'**
  String get gliderType;

  /// No description provided for @towPlaneType.
  ///
  /// In en, this message translates to:
  /// **'Tow Plane'**
  String get towPlaneType;

  /// No description provided for @helicopterType.
  ///
  /// In en, this message translates to:
  /// **'Helicopter'**
  String get helicopterType;

  /// No description provided for @skydiverType.
  ///
  /// In en, this message translates to:
  /// **'Skydiver'**
  String get skydiverType;

  /// No description provided for @dropPlaneType.
  ///
  /// In en, this message translates to:
  /// **'Drop Plane'**
  String get dropPlaneType;

  /// No description provided for @hangGliderType.
  ///
  /// In en, this message translates to:
  /// **'Hang Glider'**
  String get hangGliderType;

  /// No description provided for @paragliderType.
  ///
  /// In en, this message translates to:
  /// **'Paraglider'**
  String get paragliderType;

  /// No description provided for @poweredAircraftType.
  ///
  /// In en, this message translates to:
  /// **'Powered Aircraft'**
  String get poweredAircraftType;

  /// No description provided for @jetType.
  ///
  /// In en, this message translates to:
  /// **'Jet'**
  String get jetType;

  /// No description provided for @balloonType.
  ///
  /// In en, this message translates to:
  /// **'Balloon'**
  String get balloonType;

  /// No description provided for @airshipType.
  ///
  /// In en, this message translates to:
  /// **'Airship'**
  String get airshipType;

  /// No description provided for @uavType.
  ///
  /// In en, this message translates to:
  /// **'UAV / Drone'**
  String get uavType;

  /// No description provided for @ultralightType.
  ///
  /// In en, this message translates to:
  /// **'Ultralight'**
  String get ultralightType;

  /// No description provided for @gaType.
  ///
  /// In en, this message translates to:
  /// **'GA'**
  String get gaType;

  /// No description provided for @otherType.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherType;

  /// No description provided for @aircraftTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Aircraft Type'**
  String get aircraftTypeLabel;

  /// No description provided for @invalidOgnId.
  ///
  /// In en, this message translates to:
  /// **'Invalid OGN ID. Must be 6 characters.'**
  String get invalidOgnId;

  /// No description provided for @anonymousAircraft.
  ///
  /// In en, this message translates to:
  /// **'Anonymous aircraft'**
  String get anonymousAircraft;

  /// No description provided for @anonymousTrafficDesc.
  ///
  /// In en, this message translates to:
  /// **'This aircraft has disabled public tracking. Telemetry is visible for safety reasons, but identification is anonymous.'**
  String get anonymousTrafficDesc;

  /// No description provided for @lastSeenLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Seen'**
  String get lastSeenLabel;

  /// No description provided for @trafficSettings.
  ///
  /// In en, this message translates to:
  /// **'Traffic Settings'**
  String get trafficSettings;

  /// No description provided for @enableHorizontalDistanceFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter by horizontal distance'**
  String get enableHorizontalDistanceFilter;

  /// No description provided for @trafficMaxHorizontalDistance.
  ///
  /// In en, this message translates to:
  /// **'Max. horizontal distance'**
  String get trafficMaxHorizontalDistance;

  /// No description provided for @enableVerticalDistanceFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter by vertical distance'**
  String get enableVerticalDistanceFilter;

  /// No description provided for @trafficMaxVerticalDistance.
  ///
  /// In en, this message translates to:
  /// **'Max. vertical distance'**
  String get trafficMaxVerticalDistance;

  /// No description provided for @trafficNoDataAvailable.
  ///
  /// In en, this message translates to:
  /// **'No traffic data available.'**
  String get trafficNoDataAvailable;

  /// No description provided for @trafficMaxHorizontalDistanceSummary.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String trafficMaxHorizontalDistanceSummary(String km);

  /// No description provided for @enableCas.
  ///
  /// In en, this message translates to:
  /// **'Collision Avoidance System (CAS)'**
  String get enableCas;

  /// No description provided for @casEnabledDesc.
  ///
  /// In en, this message translates to:
  /// **'Predict 3D trajectories and warn about potential collisions'**
  String get casEnabledDesc;

  /// No description provided for @casLookaheadTime.
  ///
  /// In en, this message translates to:
  /// **'Lookahead Time'**
  String get casLookaheadTime;

  /// No description provided for @casHorizontalThreshold.
  ///
  /// In en, this message translates to:
  /// **'Horizontal Warning Distance'**
  String get casHorizontalThreshold;

  /// No description provided for @casVerticalThreshold.
  ///
  /// In en, this message translates to:
  /// **'Vertical Warning Distance'**
  String get casVerticalThreshold;

  /// No description provided for @sameAltLabel.
  ///
  /// In en, this message translates to:
  /// **'SAME ALT'**
  String get sameAltLabel;

  /// No description provided for @aboveAltLabel.
  ///
  /// In en, this message translates to:
  /// **'+{alt} ABOVE'**
  String aboveAltLabel(String alt);

  /// No description provided for @belowAltLabel.
  ///
  /// In en, this message translates to:
  /// **'-{alt} BELOW'**
  String belowAltLabel(String alt);

  /// No description provided for @collisionWarningLabel.
  ///
  /// In en, this message translates to:
  /// **'COLLISION'**
  String get collisionWarningLabel;

  /// No description provided for @collisionMinSeparation.
  ///
  /// In en, this message translates to:
  /// **'Min. separation'**
  String get collisionMinSeparation;

  /// No description provided for @collisionTimeToClosest.
  ///
  /// In en, this message translates to:
  /// **'Time to closest'**
  String get collisionTimeToClosest;

  /// No description provided for @collisionAltitudeDifference.
  ///
  /// In en, this message translates to:
  /// **'Altitude diff. now'**
  String get collisionAltitudeDifference;

  /// No description provided for @pureTrackTitle.
  ///
  /// In en, this message translates to:
  /// **'PureTrack Account'**
  String get pureTrackTitle;

  /// No description provided for @pureTrackDescription.
  ///
  /// In en, this message translates to:
  /// **'Secondary live aircraft tracking data feed'**
  String get pureTrackDescription;

  /// No description provided for @pureTrackUsername.
  ///
  /// In en, this message translates to:
  /// **'Username / Email'**
  String get pureTrackUsername;

  /// No description provided for @pureTrackPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get pureTrackPassword;

  /// No description provided for @pureTrackLogin.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get pureTrackLogin;

  /// No description provided for @pureTrackLogout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get pureTrackLogout;

  /// No description provided for @pureTrackStatusConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get pureTrackStatusConnected;

  /// No description provided for @pureTrackStatusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get pureTrackStatusDisconnected;

  /// No description provided for @pureTrackStatusAuthenticating.
  ///
  /// In en, this message translates to:
  /// **'Authenticating...'**
  String get pureTrackStatusAuthenticating;

  /// No description provided for @pureTrackStatusTokenInvalid.
  ///
  /// In en, this message translates to:
  /// **'Session Expired (Re-authentication required)'**
  String get pureTrackStatusTokenInvalid;

  /// No description provided for @pureTrackStatusError.
  ///
  /// In en, this message translates to:
  /// **'Authentication Error'**
  String get pureTrackStatusError;

  /// No description provided for @pureTrackSessionExpiredBanner.
  ///
  /// In en, this message translates to:
  /// **'PureTrack session expired. Tap to re-authenticate.'**
  String get pureTrackSessionExpiredBanner;

  /// No description provided for @trafficSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Data Source'**
  String get trafficSourceLabel;

  /// No description provided for @trafficSourceOgn.
  ///
  /// In en, this message translates to:
  /// **'OGN'**
  String get trafficSourceOgn;

  /// No description provided for @trafficSourcePureTrack.
  ///
  /// In en, this message translates to:
  /// **'PureTrack'**
  String get trafficSourcePureTrack;

  /// No description provided for @trafficSourceGdl90.
  ///
  /// In en, this message translates to:
  /// **'GDL90'**
  String get trafficSourceGdl90;

  /// No description provided for @gdl90SettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'GDL90 / SafeSky Receiver'**
  String get gdl90SettingsTitle;

  /// No description provided for @gdl90EnableTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable GDL90 Receiver'**
  String get gdl90EnableTitle;

  /// No description provided for @gdl90EnableDesc.
  ///
  /// In en, this message translates to:
  /// **'Receive local GDL90 traffic over UDP (SafeSky, Stratux, SkyEcho 2, etc.)'**
  String get gdl90EnableDesc;

  /// No description provided for @gdl90BindIpTitle.
  ///
  /// In en, this message translates to:
  /// **'Bind IP Address'**
  String get gdl90BindIpTitle;

  /// No description provided for @gdl90PortTitle.
  ///
  /// In en, this message translates to:
  /// **'UDP Port'**
  String get gdl90PortTitle;

  /// No description provided for @gdl90TargetExpiryTitle.
  ///
  /// In en, this message translates to:
  /// **'Target Expiry Timeout'**
  String get gdl90TargetExpiryTitle;

  /// No description provided for @gdl90StatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Receiver Status'**
  String get gdl90StatusTitle;

  /// No description provided for @gdl90StatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get gdl90StatusActive;

  /// No description provided for @gdl90StatusInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive (No signal)'**
  String get gdl90StatusInactive;

  /// No description provided for @ognEnableTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable OGN'**
  String get ognEnableTitle;

  /// No description provided for @ognEnableDesc.
  ///
  /// In en, this message translates to:
  /// **'Receive and transmit traffic via Open Glider Network'**
  String get ognEnableDesc;

  /// No description provided for @pureTrackEnableTitle.
  ///
  /// In en, this message translates to:
  /// **'Enable PureTrack'**
  String get pureTrackEnableTitle;

  /// No description provided for @pureTrackEnableDesc.
  ///
  /// In en, this message translates to:
  /// **'Receive traffic via PureTrack'**
  String get pureTrackEnableDesc;

  /// No description provided for @hideAircraft.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hideAircraft;

  /// No description provided for @hiddenAircraftSection.
  ///
  /// In en, this message translates to:
  /// **'Hidden Aircraft'**
  String get hiddenAircraftSection;

  /// No description provided for @noHiddenAircraft.
  ///
  /// In en, this message translates to:
  /// **'No hidden aircraft.'**
  String get noHiddenAircraft;

  /// Number of hidden aircraft
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hidden aircraft} other{{count} hidden aircraft}}'**
  String hiddenAircraftCount(int count);

  /// No description provided for @unhideAircraft.
  ///
  /// In en, this message translates to:
  /// **'Unhide'**
  String get unhideAircraft;

  /// No description provided for @clearAllHiddenAircraft.
  ///
  /// In en, this message translates to:
  /// **'Clear all hidden'**
  String get clearAllHiddenAircraft;

  /// No description provided for @settingsMapAppearance.
  ///
  /// In en, this message translates to:
  /// **'Map appearance'**
  String get settingsMapAppearance;

  /// No description provided for @settingsMapZoom.
  ///
  /// In en, this message translates to:
  /// **'Map zoom and tilt'**
  String get settingsMapZoom;

  /// No description provided for @settingsMapWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get settingsMapWeather;

  /// No description provided for @settingsWidgetSettings.
  ///
  /// In en, this message translates to:
  /// **'Widget settings'**
  String get settingsWidgetSettings;

  /// No description provided for @settingsWidgetLayout.
  ///
  /// In en, this message translates to:
  /// **'Widget layout'**
  String get settingsWidgetLayout;

  /// No description provided for @settingsResetLayoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reset the saved widget positions for the current layout? This cannot be undone.'**
  String get settingsResetLayoutConfirm;

  /// No description provided for @settingsConnection.
  ///
  /// In en, this message translates to:
  /// **'Gateway connection'**
  String get settingsConnection;

  /// No description provided for @settingsFlightMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Units and measurements'**
  String get settingsFlightMeasurements;

  /// No description provided for @settingsFlightLimits.
  ///
  /// In en, this message translates to:
  /// **'Flight and engine limits'**
  String get settingsFlightLimits;

  /// No description provided for @settingsTrafficFilters.
  ///
  /// In en, this message translates to:
  /// **'Traffic filters'**
  String get settingsTrafficFilters;

  /// No description provided for @settingsCollisionAvoidance.
  ///
  /// In en, this message translates to:
  /// **'Collision avoidance'**
  String get settingsCollisionAvoidance;

  /// No description provided for @settingsTrafficSources.
  ///
  /// In en, this message translates to:
  /// **'Traffic data sources'**
  String get settingsTrafficSources;

  /// No description provided for @radarPlay.
  ///
  /// In en, this message translates to:
  /// **'Play precipitation history'**
  String get radarPlay;

  /// No description provided for @radarPreparing.
  ///
  /// In en, this message translates to:
  /// **'Loading precipitation history…'**
  String get radarPreparing;

  /// No description provided for @radarPlaybackTime.
  ///
  /// In en, this message translates to:
  /// **'Radar history · {time} UTC'**
  String radarPlaybackTime(String time);

  /// No description provided for @radarLatestTime.
  ///
  /// In en, this message translates to:
  /// **'Latest image · {time} UTC'**
  String radarLatestTime(String time);

  /// No description provided for @radarUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Precipitation radar unavailable'**
  String get radarUnavailable;

  /// No description provided for @mapAlertRadarBody.
  ///
  /// In en, this message translates to:
  /// **'The radar layer is hidden because current precipitation data could not be loaded.'**
  String get mapAlertRadarBody;

  /// No description provided for @radarHistoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Precipitation history unavailable'**
  String get radarHistoryUnavailable;

  /// No description provided for @mapAlertRadarHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Precipitation history could not be played. The latest radar image is still visible.'**
  String get mapAlertRadarHistoryBody;

  /// No description provided for @radarAttribution.
  ///
  /// In en, this message translates to:
  /// **'Weather data by RainViewer'**
  String get radarAttribution;

  /// No description provided for @menuFlightAndMap.
  ///
  /// In en, this message translates to:
  /// **'Flight and map'**
  String get menuFlightAndMap;

  /// No description provided for @menuRoute.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get menuRoute;

  /// No description provided for @menuNoActiveRoute.
  ///
  /// In en, this message translates to:
  /// **'No active route'**
  String get menuNoActiveRoute;

  /// No description provided for @menuActiveRoute.
  ///
  /// In en, this message translates to:
  /// **'Active · {destination}'**
  String menuActiveRoute(String destination);

  /// No description provided for @menuFavoritePlaces.
  ///
  /// In en, this message translates to:
  /// **'Favorite places'**
  String get menuFavoritePlaces;

  /// No description provided for @menuDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get menuDone;

  /// No description provided for @menuOfflineDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading maps'**
  String get menuOfflineDownloading;

  /// No description provided for @menuOfflineDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded {date}'**
  String menuOfflineDownloaded(DateTime date);

  /// No description provided for @menuMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get menuMap;

  /// No description provided for @menuMapSummary.
  ///
  /// In en, this message translates to:
  /// **'Appearance, zoom, weather and widget layout'**
  String get menuMapSummary;

  /// No description provided for @menuUnitsAndLimits.
  ///
  /// In en, this message translates to:
  /// **'Units and limits'**
  String get menuUnitsAndLimits;

  /// No description provided for @menuUnitsSummary.
  ///
  /// In en, this message translates to:
  /// **'{speed} · {altitude} · aircraft limits'**
  String menuUnitsSummary(String speed, String altitude);

  /// No description provided for @menuTrafficAndAlerts.
  ///
  /// In en, this message translates to:
  /// **'Traffic and alerts'**
  String get menuTrafficAndAlerts;

  /// No description provided for @menuCollisionAlertsOn.
  ///
  /// In en, this message translates to:
  /// **'Collision alerts on'**
  String get menuCollisionAlertsOn;

  /// No description provided for @menuCollisionAlertsOff.
  ///
  /// In en, this message translates to:
  /// **'Collision alerts off'**
  String get menuCollisionAlertsOff;

  /// No description provided for @menuInstrumentsAndConnection.
  ///
  /// In en, this message translates to:
  /// **'Instruments and connection'**
  String get menuInstrumentsAndConnection;

  /// No description provided for @menuGatewayConnected.
  ///
  /// In en, this message translates to:
  /// **'Gateway connected'**
  String get menuGatewayConnected;

  /// No description provided for @menuGatewayDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Gateway disconnected'**
  String get menuGatewayDisconnected;

  /// No description provided for @menuSearchingGateways.
  ///
  /// In en, this message translates to:
  /// **'Searching for gateways…'**
  String get menuSearchingGateways;

  /// No description provided for @menuFindGateways.
  ///
  /// In en, this message translates to:
  /// **'Search again'**
  String get menuFindGateways;

  /// No description provided for @mapAlertStatusTooltip.
  ///
  /// In en, this message translates to:
  /// **'System status'**
  String get mapAlertStatusTooltip;

  /// No description provided for @mapAlertSince.
  ///
  /// In en, this message translates to:
  /// **'Active since {time}'**
  String mapAlertSince(String time);

  /// No description provided for @mapAlertAllGoodTitle.
  ///
  /// In en, this message translates to:
  /// **'System status'**
  String get mapAlertAllGoodTitle;

  /// No description provided for @mapAlertAllGoodBody.
  ///
  /// In en, this message translates to:
  /// **'All monitored systems are working normally.'**
  String get mapAlertAllGoodBody;

  /// No description provided for @mapAlertMapStyleTitle.
  ///
  /// In en, this message translates to:
  /// **'Map could not load'**
  String get mapAlertMapStyleTitle;

  /// No description provided for @mapAlertMapStyleBody.
  ///
  /// In en, this message translates to:
  /// **'The map failed to load. Try closing and reopening the map.'**
  String get mapAlertMapStyleBody;

  /// No description provided for @mapAlertGpsPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Location permission needed'**
  String get mapAlertGpsPermissionTitle;

  /// No description provided for @mapAlertGpsPermissionBody.
  ///
  /// In en, this message translates to:
  /// **'Stork is not allowed to use your location. Allow location access in your device settings.'**
  String get mapAlertGpsPermissionBody;

  /// No description provided for @mapAlertLocationServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Location services are off'**
  String get mapAlertLocationServicesTitle;

  /// No description provided for @mapAlertLocationServicesBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on location services on your device so Stork can show your position.'**
  String get mapAlertLocationServicesBody;

  /// No description provided for @mapAlertGpsStreamTitle.
  ///
  /// In en, this message translates to:
  /// **'GPS stopped responding'**
  String get mapAlertGpsStreamTitle;

  /// No description provided for @mapAlertGpsStreamBody.
  ///
  /// In en, this message translates to:
  /// **'Your device stopped sending position updates. Stork will try to restore them automatically.'**
  String get mapAlertGpsStreamBody;

  /// No description provided for @mapAlertGpsLostTitle.
  ///
  /// In en, this message translates to:
  /// **'GPS signal lost'**
  String get mapAlertGpsLostTitle;

  /// No description provided for @mapAlertGpsLostBody.
  ///
  /// In en, this message translates to:
  /// **'The aircraft position on the map may be out of date. Keep navigating visually and try to restore the GPS signal.'**
  String get mapAlertGpsLostBody;

  /// No description provided for @mapAlertGpsNoFixTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting for GPS'**
  String get mapAlertGpsNoFixTitle;

  /// No description provided for @mapAlertGpsNoFixBody.
  ///
  /// In en, this message translates to:
  /// **'Stork does not have a GPS position yet. Make sure you have a clear view of the sky and that GPS is enabled.'**
  String get mapAlertGpsNoFixBody;

  /// No description provided for @mapAlertDroneCanGpsTitle.
  ///
  /// In en, this message translates to:
  /// **'Using backup GPS'**
  String get mapAlertDroneCanGpsTitle;

  /// No description provided for @mapAlertDroneCanGpsBody.
  ///
  /// In en, this message translates to:
  /// **'The aircraft GPS stopped sending data. Stork switched to the device GPS, which may be less accurate.'**
  String get mapAlertDroneCanGpsBody;

  /// No description provided for @mapAlertTelemetryLinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Aircraft connection lost'**
  String get mapAlertTelemetryLinkTitle;

  /// No description provided for @mapAlertTelemetryLinkBody.
  ///
  /// In en, this message translates to:
  /// **'Stork has no connection to the aircraft telemetry. Speed, altitude and engine values may be out of date.'**
  String get mapAlertTelemetryLinkBody;

  /// No description provided for @mapAlertTelemetryStaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Telemetry is not updating'**
  String get mapAlertTelemetryStaleTitle;

  /// No description provided for @mapAlertTelemetryStaleBody.
  ///
  /// In en, this message translates to:
  /// **'The connection is up, but no new data is arriving. Values on the screen may be frozen.'**
  String get mapAlertTelemetryStaleBody;

  /// No description provided for @mapAlertAltitudeUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Altitude is not available'**
  String get mapAlertAltitudeUnavailableTitle;

  /// No description provided for @mapAlertAltitudeUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Stork has no altitude reading. Terrain and collision warnings may be limited.'**
  String get mapAlertAltitudeUnavailableBody;

  /// No description provided for @mapAlertTrafficOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Traffic data unavailable'**
  String get mapAlertTrafficOfflineTitle;

  /// No description provided for @mapAlertTrafficOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'Stork is not receiving nearby traffic, so collision warnings are not active. Check your internet connection or receiver.'**
  String get mapAlertTrafficOfflineBody;

  /// No description provided for @mapAlertInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get mapAlertInternetTitle;

  /// No description provided for @mapAlertInternetBody.
  ///
  /// In en, this message translates to:
  /// **'Map details and airspace updates may not refresh.'**
  String get mapAlertInternetBody;

  /// No description provided for @mapAlertAirspaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Airspace data unavailable'**
  String get mapAlertAirspaceTitle;

  /// No description provided for @mapAlertAirspaceBody.
  ///
  /// In en, this message translates to:
  /// **'Current airspace activity could not be downloaded. Active airspace highlights may be missing.'**
  String get mapAlertAirspaceBody;

  /// No description provided for @mapAlertTerrainTitle.
  ///
  /// In en, this message translates to:
  /// **'Terrain data unavailable'**
  String get mapAlertTerrainTitle;

  /// No description provided for @mapAlertTerrainBody.
  ///
  /// In en, this message translates to:
  /// **'Stork has no terrain elevation. Height above ground and terrain warnings may not work.'**
  String get mapAlertTerrainBody;

  /// No description provided for @mapAlertOfflineMapsTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline map not ready'**
  String get mapAlertOfflineMapsTitle;

  /// No description provided for @mapAlertOfflineMapsBody.
  ///
  /// In en, this message translates to:
  /// **'The offline map could not be downloaded. The map may not be available without internet.'**
  String get mapAlertOfflineMapsBody;

  /// No description provided for @mapAlertAltitudeSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Altitude source changed'**
  String get mapAlertAltitudeSourceTitle;

  /// No description provided for @mapAlertAltitudeSourceBody.
  ///
  /// In en, this message translates to:
  /// **'The altitude source changed. The value may differ slightly from before.'**
  String get mapAlertAltitudeSourceBody;

  /// No description provided for @mapAlertCollisionTitle.
  ///
  /// In en, this message translates to:
  /// **'Collision warning'**
  String get mapAlertCollisionTitle;

  /// No description provided for @mapAlertCollisionBody.
  ///
  /// In en, this message translates to:
  /// **'Stork detected a potential conflict with nearby traffic. See the map banner for details.'**
  String get mapAlertCollisionBody;

  /// No description provided for @mapAlertEngineOverheat.
  ///
  /// In en, this message translates to:
  /// **'Engine overheating · {instrument}'**
  String mapAlertEngineOverheat(String instrument);

  /// No description provided for @mapAlertInstrumentLow.
  ///
  /// In en, this message translates to:
  /// **'{instrument} · Low'**
  String mapAlertInstrumentLow(String instrument);

  /// No description provided for @mapAlertInstrumentHigh.
  ///
  /// In en, this message translates to:
  /// **'{instrument} · High'**
  String mapAlertInstrumentHigh(String instrument);

  /// No description provided for @mapAlertInstrumentUnavailable.
  ///
  /// In en, this message translates to:
  /// **'{instrument} · No data'**
  String mapAlertInstrumentUnavailable(String instrument);

  /// No description provided for @mapAlertInstrumentUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'The instrument is currently receiving no reading.'**
  String get mapAlertInstrumentUnavailableBody;

  /// No description provided for @mapAlertInstrumentLowWarningBody.
  ///
  /// In en, this message translates to:
  /// **'The reading has reached the configured lower warning limit.'**
  String get mapAlertInstrumentLowWarningBody;

  /// No description provided for @mapAlertInstrumentHighWarningBody.
  ///
  /// In en, this message translates to:
  /// **'The reading has reached the configured upper warning limit.'**
  String get mapAlertInstrumentHighWarningBody;

  /// No description provided for @mapAlertInstrumentLowErrorBody.
  ///
  /// In en, this message translates to:
  /// **'The reading is at or below the configured lower critical limit.'**
  String get mapAlertInstrumentLowErrorBody;

  /// No description provided for @mapAlertInstrumentHighErrorBody.
  ///
  /// In en, this message translates to:
  /// **'The reading is at or above the configured upper critical limit.'**
  String get mapAlertInstrumentHighErrorBody;

  /// No description provided for @mapAlertInstrumentCylinder.
  ///
  /// In en, this message translates to:
  /// **'Cylinder {number}'**
  String mapAlertInstrumentCylinder(int number);

  /// No description provided for @mapAlertRadioLabel.
  ///
  /// In en, this message translates to:
  /// **'Radio'**
  String get mapAlertRadioLabel;

  /// No description provided for @mapAlertRadioFault.
  ///
  /// In en, this message translates to:
  /// **'Radio fault'**
  String get mapAlertRadioFault;

  /// No description provided for @mapAlertRadioFaultBody.
  ///
  /// In en, this message translates to:
  /// **'The radio is reporting a hardware fault.'**
  String get mapAlertRadioFaultBody;

  /// No description provided for @mapAlertActiveCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 active alert} other{{count} active alerts}}'**
  String mapAlertActiveCount(int count);

  /// No description provided for @mapAlertMeasured.
  ///
  /// In en, this message translates to:
  /// **'Measured {value}'**
  String mapAlertMeasured(String value);

  /// No description provided for @mapAlertCriticalLimit.
  ///
  /// In en, this message translates to:
  /// **'Critical limit {value}'**
  String mapAlertCriticalLimit(String value);

  /// No description provided for @mapAlertWarningLimit.
  ///
  /// In en, this message translates to:
  /// **'Warning limit {value}'**
  String mapAlertWarningLimit(String value);

  /// No description provided for @mapAlertHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Alert history'**
  String get mapAlertHistoryTitle;

  /// No description provided for @mapAlertHistoryPeak.
  ///
  /// In en, this message translates to:
  /// **'Most extreme reading {value}'**
  String mapAlertHistoryPeak(String value);

  /// No description provided for @mapAlertHistoryTiming.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end} · Duration {duration}'**
  String mapAlertHistoryTiming(String start, String end, String duration);

  /// No description provided for @mapAlertTemperatureSteady.
  ///
  /// In en, this message translates to:
  /// **'Temperature steady over 30 s'**
  String get mapAlertTemperatureSteady;

  /// No description provided for @mapAlertTemperatureRising.
  ///
  /// In en, this message translates to:
  /// **'Temperature rising · +{amount} in 30 s'**
  String mapAlertTemperatureRising(String amount);

  /// No description provided for @mapAlertTemperatureFalling.
  ///
  /// In en, this message translates to:
  /// **'Temperature falling · −{amount} in 30 s'**
  String mapAlertTemperatureFalling(String amount);

  /// No description provided for @flightNoRecordedAlerts.
  ///
  /// In en, this message translates to:
  /// **'No alerts recorded for this flight.'**
  String get flightNoRecordedAlerts;

  /// No description provided for @flightAlertNoRecordedEnd.
  ///
  /// In en, this message translates to:
  /// **'{start} · End not recorded'**
  String flightAlertNoRecordedEnd(String start);

  /// No description provided for @solarClockTitle.
  ///
  /// In en, this message translates to:
  /// **'Time and sun'**
  String get solarClockTitle;

  /// No description provided for @clockUtc.
  ///
  /// In en, this message translates to:
  /// **'UTC'**
  String get clockUtc;

  /// No description provided for @clockLocalTime.
  ///
  /// In en, this message translates to:
  /// **'Local time'**
  String get clockLocalTime;

  /// No description provided for @clockLocalTimeWithOffset.
  ///
  /// In en, this message translates to:
  /// **'Local time · UTC{offset}'**
  String clockLocalTimeWithOffset(String offset);

  /// No description provided for @clockCivilDawn.
  ///
  /// In en, this message translates to:
  /// **'Start of civil twilight'**
  String get clockCivilDawn;

  /// No description provided for @clockCivilDawnAbbrev.
  ///
  /// In en, this message translates to:
  /// **'BMCT'**
  String get clockCivilDawnAbbrev;

  /// No description provided for @clockSunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get clockSunrise;

  /// No description provided for @clockSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get clockSunset;

  /// No description provided for @clockCivilDusk.
  ///
  /// In en, this message translates to:
  /// **'End of civil twilight'**
  String get clockCivilDusk;

  /// No description provided for @clockCivilDuskAbbrev.
  ///
  /// In en, this message translates to:
  /// **'EECT'**
  String get clockCivilDuskAbbrev;

  /// No description provided for @clockDayLength.
  ///
  /// In en, this message translates to:
  /// **'Day length: {duration}'**
  String clockDayLength(String duration);

  /// No description provided for @clockDayLengthUnavailable.
  ///
  /// In en, this message translates to:
  /// **'unavailable'**
  String get clockDayLengthUnavailable;

  /// No description provided for @settingsShowUtcClock.
  ///
  /// In en, this message translates to:
  /// **'Show UTC clock'**
  String get settingsShowUtcClock;

  /// No description provided for @settingsSunsetWarningMinutes.
  ///
  /// In en, this message translates to:
  /// **'Sunset warning (min)'**
  String get settingsSunsetWarningMinutes;

  /// No description provided for @clockUntilDawn.
  ///
  /// In en, this message translates to:
  /// **'Until civil dawn'**
  String get clockUntilDawn;

  /// No description provided for @clockUntilDusk.
  ///
  /// In en, this message translates to:
  /// **'Until end of civil twilight'**
  String get clockUntilDusk;

  /// No description provided for @clockUntilTomorrowDawn.
  ///
  /// In en, this message translates to:
  /// **'Until civil dawn tomorrow'**
  String get clockUntilTomorrowDawn;

  /// No description provided for @clockUntilTomorrowDusk.
  ///
  /// In en, this message translates to:
  /// **'Until end of civil twilight tomorrow'**
  String get clockUntilTomorrowDusk;

  /// No description provided for @clockCountdownHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String clockCountdownHoursMinutes(int hours, int minutes);

  /// No description provided for @notamsTitle.
  ///
  /// In en, this message translates to:
  /// **'NOTAMs'**
  String get notamsTitle;

  /// No description provided for @notamDetails.
  ///
  /// In en, this message translates to:
  /// **'NOTAM Details'**
  String get notamDetails;

  /// No description provided for @notamStart.
  ///
  /// In en, this message translates to:
  /// **'Start Time'**
  String get notamStart;

  /// No description provided for @notamEnd.
  ///
  /// In en, this message translates to:
  /// **'End Time'**
  String get notamEnd;

  /// No description provided for @notamFir.
  ///
  /// In en, this message translates to:
  /// **'FIR'**
  String get notamFir;

  /// No description provided for @notamLimits.
  ///
  /// In en, this message translates to:
  /// **'Vertical Limits'**
  String get notamLimits;

  /// No description provided for @hideNotam.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hideNotam;

  /// No description provided for @notamSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule (UTC)'**
  String get notamSchedule;

  /// No description provided for @notamRaw.
  ///
  /// In en, this message translates to:
  /// **'Original ICAO message'**
  String get notamRaw;

  /// No description provided for @notamSource.
  ///
  /// In en, this message translates to:
  /// **'Data from notams.online'**
  String get notamSource;

  /// No description provided for @notamMessage.
  ///
  /// In en, this message translates to:
  /// **'NOTAM message'**
  String get notamMessage;

  /// No description provided for @notamMapArea.
  ///
  /// In en, this message translates to:
  /// **'The circle on the map shows the approximate area from the Q line.'**
  String get notamMapArea;

  /// No description provided for @notamUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'NOTAM data unavailable'**
  String get notamUnavailableTitle;

  /// No description provided for @notamUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Stork could not load all NOTAM data for this area or route.'**
  String get notamUnavailableBody;

  /// No description provided for @notamRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh NOTAMs'**
  String get notamRefresh;

  /// No description provided for @notamOldestUpdate.
  ///
  /// In en, this message translates to:
  /// **'Oldest NOTAM update {date} at {time}'**
  String notamOldestUpdate(String date, String time);

  /// No description provided for @notamFailedLocations.
  ///
  /// In en, this message translates to:
  /// **'Download failed for {codes}.'**
  String notamFailedLocations(String codes);

  /// No description provided for @notamPartialLocations.
  ///
  /// In en, this message translates to:
  /// **'Some records could not be read for {codes}.'**
  String notamPartialLocations(String codes);

  /// No description provided for @notamRefreshing.
  ///
  /// In en, this message translates to:
  /// **'Loading NOTAMs. Results are still incomplete.'**
  String get notamRefreshing;

  /// No description provided for @mapSearch.
  ///
  /// In en, this message translates to:
  /// **'Search the map'**
  String get mapSearch;

  /// No description provided for @mapSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Airport, favourite or town'**
  String get mapSearchHint;

  /// No description provided for @mapSearchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get mapSearchClear;

  /// No description provided for @mapSearchAirports.
  ///
  /// In en, this message translates to:
  /// **'Airports'**
  String get mapSearchAirports;

  /// No description provided for @mapSearchMunicipalities.
  ///
  /// In en, this message translates to:
  /// **'Towns and villages'**
  String get mapSearchMunicipalities;

  /// No description provided for @mapSearchLoadingLocal.
  ///
  /// In en, this message translates to:
  /// **'Loading airports and favourites…'**
  String get mapSearchLoadingLocal;

  /// No description provided for @mapSearchLocalFailed.
  ///
  /// In en, this message translates to:
  /// **'Some airports or favourites could not be loaded.'**
  String get mapSearchLocalFailed;

  /// No description provided for @mapSearchLoadingMunicipalities.
  ///
  /// In en, this message translates to:
  /// **'Searching for towns and villages…'**
  String get mapSearchLoadingMunicipalities;

  /// No description provided for @mapSearchNoMunicipalities.
  ///
  /// In en, this message translates to:
  /// **'No towns or villages found.'**
  String get mapSearchNoMunicipalities;

  /// No description provided for @mapSearchMunicipalitiesFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load towns and villages.'**
  String get mapSearchMunicipalitiesFailed;

  /// No description provided for @flightWeather.
  ///
  /// In en, this message translates to:
  /// **'Flight forecast'**
  String get flightWeather;

  /// No description provided for @flightWeatherSettingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Weather on the map, wind-adjusted ETA and alerts.'**
  String get flightWeatherSettingsDescription;

  /// No description provided for @weatherAttribution.
  ///
  /// In en, this message translates to:
  /// **'Weather data by Open-Meteo.com'**
  String get weatherAttribution;

  /// No description provided for @weatherDefaultAltitude.
  ///
  /// In en, this message translates to:
  /// **'Default weather altitude'**
  String get weatherDefaultAltitude;

  /// No description provided for @weatherAltitudeHelp.
  ///
  /// In en, this message translates to:
  /// **'Used for the wind and temperature forecast at the aircraft and at route points using the default.'**
  String get weatherAltitudeHelp;

  /// No description provided for @weatherAltitudeFt.
  ///
  /// In en, this message translates to:
  /// **'ft AMSL'**
  String get weatherAltitudeFt;

  /// No description provided for @weatherAutomaticMode.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get weatherAutomaticMode;

  /// No description provided for @weatherAutomaticHeight.
  ///
  /// In en, this message translates to:
  /// **'1,000 ft AGL'**
  String get weatherAutomaticHeight;

  /// No description provided for @weatherAutomaticAltitude.
  ///
  /// In en, this message translates to:
  /// **'Automatic (1,000 ft AGL)'**
  String get weatherAutomaticAltitude;

  /// No description provided for @weatherInvalidAltitude.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number in feet AMSL.'**
  String get weatherInvalidAltitude;

  /// No description provided for @aircraftInvalidCruiseSpeed.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid cruising speed.'**
  String get aircraftInvalidCruiseSpeed;

  /// No description provided for @weatherSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the settings.'**
  String get weatherSaveFailed;

  /// No description provided for @weatherPointDetails.
  ///
  /// In en, this message translates to:
  /// **'Route point details'**
  String get weatherPointDetails;

  /// No description provided for @weatherSectionAir.
  ///
  /// In en, this message translates to:
  /// **'Air and wind'**
  String get weatherSectionAir;

  /// No description provided for @weatherSectionPressure.
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get weatherSectionPressure;

  /// No description provided for @weatherSampleDetails.
  ///
  /// In en, this message translates to:
  /// **'Forecast at this point'**
  String get weatherSampleDetails;

  /// No description provided for @weatherRouteStart.
  ///
  /// In en, this message translates to:
  /// **'Start of route'**
  String get weatherRouteStart;

  /// No description provided for @weatherPlannedAltitude.
  ///
  /// In en, this message translates to:
  /// **'Forecast altitude'**
  String get weatherPlannedAltitude;

  /// No description provided for @weatherPlannedDeparture.
  ///
  /// In en, this message translates to:
  /// **'Planned departure'**
  String get weatherPlannedDeparture;

  /// No description provided for @weatherDepartureNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get weatherDepartureNow;

  /// No description provided for @weatherForecastUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Forecast unavailable for this time and location.'**
  String get weatherForecastUnavailable;

  /// No description provided for @weatherWindUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Wind unavailable at this altitude.'**
  String get weatherWindUnavailable;

  /// No description provided for @weatherBelowTerrain.
  ///
  /// In en, this message translates to:
  /// **'The selected altitude is below the terrain.'**
  String get weatherBelowTerrain;

  /// No description provided for @weatherWindAtAltitude.
  ///
  /// In en, this message translates to:
  /// **'Wind at planned altitude'**
  String get weatherWindAtAltitude;

  /// No description provided for @weatherCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get weatherCalm;

  /// No description provided for @weatherHeadwind.
  ///
  /// In en, this message translates to:
  /// **'Headwind'**
  String get weatherHeadwind;

  /// No description provided for @weatherTailwind.
  ///
  /// In en, this message translates to:
  /// **'Tailwind'**
  String get weatherTailwind;

  /// No description provided for @weatherCrosswindLeft.
  ///
  /// In en, this message translates to:
  /// **'Crosswind from left'**
  String get weatherCrosswindLeft;

  /// No description provided for @weatherCrosswindRight.
  ///
  /// In en, this message translates to:
  /// **'Crosswind from right'**
  String get weatherCrosswindRight;

  /// No description provided for @weatherTemperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature at planned altitude'**
  String get weatherTemperature;

  /// No description provided for @weatherSurfaceGusts.
  ///
  /// In en, this message translates to:
  /// **'Surface gusts (10 m above ground)'**
  String get weatherSurfaceGusts;

  /// No description provided for @weatherGustShort.
  ///
  /// In en, this message translates to:
  /// **'ground gusts'**
  String get weatherGustShort;

  /// No description provided for @weatherGustMapLabel.
  ///
  /// In en, this message translates to:
  /// **'gusts'**
  String get weatherGustMapLabel;

  /// No description provided for @weatherPrecipitation.
  ///
  /// In en, this message translates to:
  /// **'Precipitation'**
  String get weatherPrecipitation;

  /// No description provided for @weatherLowCloud.
  ///
  /// In en, this message translates to:
  /// **'Low cloud cover'**
  String get weatherLowCloud;

  /// No description provided for @weatherModelQnh.
  ///
  /// In en, this message translates to:
  /// **'Estimated QNH'**
  String get weatherModelQnh;

  /// No description provided for @weatherModelQfe.
  ///
  /// In en, this message translates to:
  /// **'Estimated QFE'**
  String get weatherModelQfe;

  /// No description provided for @weatherQfeAirport.
  ///
  /// In en, this message translates to:
  /// **'Aerodrome elevation'**
  String get weatherQfeAirport;

  /// No description provided for @weatherQfeTerrain.
  ///
  /// In en, this message translates to:
  /// **'Terrain elevation'**
  String get weatherQfeTerrain;

  /// No description provided for @weatherDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Forecast downloaded'**
  String get weatherDownloaded;

  /// No description provided for @weatherNotRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Not refreshed · forecast from this session'**
  String get weatherNotRefreshed;

  /// No description provided for @weatherDisabled.
  ///
  /// In en, this message translates to:
  /// **'Flight forecast is disabled. Enable it in Settings → Map.'**
  String get weatherDisabled;

  /// No description provided for @navigationEtaGps.
  ///
  /// In en, this message translates to:
  /// **'GPS progress'**
  String get navigationEtaGps;

  /// No description provided for @navigationEtaWind.
  ///
  /// In en, this message translates to:
  /// **'Forecast wind'**
  String get navigationEtaWind;

  /// No description provided for @navigationEtaProfile.
  ///
  /// In en, this message translates to:
  /// **'Aircraft TAS'**
  String get navigationEtaProfile;

  /// No description provided for @navigationEtaBlocked.
  ///
  /// In en, this message translates to:
  /// **'The forecast wind prevents progress on this route at the estimated TAS.'**
  String get navigationEtaBlocked;

  /// No description provided for @navigationWindTimeChange.
  ///
  /// In en, this message translates to:
  /// **'Wind effect: {minutes} min on forecast sections'**
  String navigationWindTimeChange(String minutes);

  /// No description provided for @weatherDangerousWind.
  ///
  /// In en, this message translates to:
  /// **'Dangerous wind'**
  String get weatherDangerousWind;

  /// No description provided for @weatherDangerousGust.
  ///
  /// In en, this message translates to:
  /// **'Dangerous surface gusts'**
  String get weatherDangerousGust;

  /// No description provided for @weatherWindLimitHelp.
  ///
  /// In en, this message translates to:
  /// **'Warn above this wind speed at planned altitude. Leave blank to disable this limit.'**
  String get weatherWindLimitHelp;

  /// No description provided for @weatherGustLimitHelp.
  ///
  /// In en, this message translates to:
  /// **'Warn above this gust speed at 10 m above ground. Leave blank to disable this limit.'**
  String get weatherGustLimitHelp;

  /// No description provided for @weatherInvalidLimit.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive speed or leave the limit blank.'**
  String get weatherInvalidLimit;

  /// No description provided for @weatherAlertWindTitle.
  ///
  /// In en, this message translates to:
  /// **'Forecast wind exceeds aircraft limit'**
  String get weatherAlertWindTitle;

  /// No description provided for @weatherAlertGustTitle.
  ///
  /// In en, this message translates to:
  /// **'Forecast gusts exceed aircraft limit'**
  String get weatherAlertGustTitle;

  /// No description provided for @weatherAlertPrecipitationTitle.
  ///
  /// In en, this message translates to:
  /// **'Precipitation forecast on the route'**
  String get weatherAlertPrecipitationTitle;

  /// No description provided for @weatherAlertFogTitle.
  ///
  /// In en, this message translates to:
  /// **'Fog forecast on the route'**
  String get weatherAlertFogTitle;

  /// No description provided for @weatherAlertFreezingTitle.
  ///
  /// In en, this message translates to:
  /// **'Freezing precipitation forecast'**
  String get weatherAlertFreezingTitle;

  /// No description provided for @weatherAlertSnowTitle.
  ///
  /// In en, this message translates to:
  /// **'Snow forecast on the route'**
  String get weatherAlertSnowTitle;

  /// No description provided for @weatherAlertThunderstormTitle.
  ///
  /// In en, this message translates to:
  /// **'Thunderstorms forecast on the route'**
  String get weatherAlertThunderstormTitle;

  /// No description provided for @weatherAlertWindBody.
  ///
  /// In en, this message translates to:
  /// **'Forecast wind at planned altitude exceeds the selected aircraft limit at the aircraft or a remaining route point. Open route point details for time, altitude and wind.'**
  String get weatherAlertWindBody;

  /// No description provided for @weatherAlertGustBody.
  ///
  /// In en, this message translates to:
  /// **'Forecast hourly maximum gusts at 10 m above ground exceed the selected aircraft limit. Open route point details for the forecast interval.'**
  String get weatherAlertGustBody;

  /// No description provided for @weatherAlertConditionsBody.
  ///
  /// In en, this message translates to:
  /// **'The forecast at the aircraft or a remaining route point indicates adverse weather at the expected time of passage. Review route point details and the aviation weather briefing.'**
  String get weatherAlertConditionsBody;

  /// No description provided for @weatherAlertStaleTitle.
  ///
  /// In en, this message translates to:
  /// **'Forecast not up to date'**
  String get weatherAlertStaleTitle;

  /// No description provided for @weatherAlertStaleBody.
  ///
  /// In en, this message translates to:
  /// **'The forecast could not be refreshed. The values shown come from this session and may be older than 30 minutes. Weather is a planning aid, not a safety function.'**
  String get weatherAlertStaleBody;

  /// No description provided for @weatherRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh forecast'**
  String get weatherRefresh;

  /// No description provided for @weatherRouteWarnings.
  ///
  /// In en, this message translates to:
  /// **'Weather warnings on the route'**
  String get weatherRouteWarnings;

  /// No description provided for @weatherRouteSampleLocation.
  ///
  /// In en, this message translates to:
  /// **'Route sample'**
  String get weatherRouteSampleLocation;

  /// No description provided for @weatherExceededWind.
  ///
  /// In en, this message translates to:
  /// **'Wind {value} exceeds limit {limit}'**
  String weatherExceededWind(String value, String limit);

  /// No description provided for @weatherExceededGust.
  ///
  /// In en, this message translates to:
  /// **'Surface gusts {value} exceed limit {limit}'**
  String weatherExceededGust(String value, String limit);

  /// No description provided for @dataSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Data sources'**
  String get dataSourcesTitle;

  /// No description provided for @dataSourcesSummary.
  ///
  /// In en, this message translates to:
  /// **'Providers of maps, aviation data, weather and traffic'**
  String get dataSourcesSummary;

  /// No description provided for @dataSourcesMaps.
  ///
  /// In en, this message translates to:
  /// **'Maps and terrain'**
  String get dataSourcesMaps;

  /// No description provided for @dataSourcesAviation.
  ///
  /// In en, this message translates to:
  /// **'Aeronautical information'**
  String get dataSourcesAviation;

  /// No description provided for @dataSourcesWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get dataSourcesWeather;

  /// No description provided for @dataSourcesTraffic.
  ///
  /// In en, this message translates to:
  /// **'Air traffic'**
  String get dataSourcesTraffic;

  /// No description provided for @dataSourcesLocation.
  ///
  /// In en, this message translates to:
  /// **'Search and location'**
  String get dataSourcesLocation;

  /// No description provided for @dataSourcesWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get dataSourcesWebsite;

  /// No description provided for @dataSourcesLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the website.'**
  String get dataSourcesLinkFailed;

  /// No description provided for @dataSourcesOsmDescription.
  ///
  /// In en, this message translates to:
  /// **'Geographic data for the base map, including settlements, roads and landscape features.'**
  String get dataSourcesOsmDescription;

  /// No description provided for @dataSourcesProtomapsDescription.
  ///
  /// In en, this message translates to:
  /// **'Vector tiles and map styling resources used to display the OpenStreetMap base map.'**
  String get dataSourcesProtomapsDescription;

  /// No description provided for @dataSourcesOpenAipDescription.
  ///
  /// In en, this message translates to:
  /// **'Aeronautical map layers and information about airports, airspaces, navigation aids and radio frequencies, including airport images.'**
  String get dataSourcesOpenAipDescription;

  /// No description provided for @dataSourcesMapterhornDescription.
  ///
  /// In en, this message translates to:
  /// **'Terrain elevation data for hillshading and height above ground (AGL) calculations.'**
  String get dataSourcesMapterhornDescription;

  /// No description provided for @dataSourcesDistributionTitle.
  ///
  /// In en, this message translates to:
  /// **'Stork data distribution · Hugging Face'**
  String get dataSourcesDistributionTitle;

  /// No description provided for @dataSourcesDistributionDescription.
  ///
  /// In en, this message translates to:
  /// **'Hosts the openAIP data package and supporting airport and NOTAM area catalogs downloaded by Stork.'**
  String get dataSourcesDistributionDescription;

  /// No description provided for @dataSourcesNotamsDescription.
  ///
  /// In en, this message translates to:
  /// **'NOTAM messages displayed on the map and in NOTAM details.'**
  String get dataSourcesNotamsDescription;

  /// No description provided for @dataSourcesSlovakiaTitle.
  ///
  /// In en, this message translates to:
  /// **'LPS SR · Slovakia'**
  String get dataSourcesSlovakiaTitle;

  /// No description provided for @dataSourcesSlovakiaDescription.
  ///
  /// In en, this message translates to:
  /// **'Public GIS service providing current airspace reservations and activity in Slovakia.'**
  String get dataSourcesSlovakiaDescription;

  /// No description provided for @dataSourcesCzechiaTitle.
  ///
  /// In en, this message translates to:
  /// **'ŘLP ČR / AMC ČR · Czechia'**
  String get dataSourcesCzechiaTitle;

  /// No description provided for @dataSourcesCzechiaDescription.
  ///
  /// In en, this message translates to:
  /// **'Published airspace use plans (AUP) and updates (UUP) for airspace activity in Czechia.'**
  String get dataSourcesCzechiaDescription;

  /// No description provided for @dataSourcesForecastDescription.
  ///
  /// In en, this message translates to:
  /// **'Forecasts from the DWD ICON EU Native model, delivered by Open-Meteo. Stork interpolates forecast values for the planned arrival time and altitude and uses the wind to adjust route timing.'**
  String get dataSourcesForecastDescription;

  /// No description provided for @dataSourcesRadarDescription.
  ///
  /// In en, this message translates to:
  /// **'Precipitation radar imagery displayed as a map layer.'**
  String get dataSourcesRadarDescription;

  /// No description provided for @dataSourcesOgnDescription.
  ///
  /// In en, this message translates to:
  /// **'Live aircraft positions received through the Open Glider Network APRS feed.'**
  String get dataSourcesOgnDescription;

  /// No description provided for @dataSourcesDdbDescription.
  ///
  /// In en, this message translates to:
  /// **'Aircraft identification and registration details associated with OGN traffic targets.'**
  String get dataSourcesDdbDescription;

  /// No description provided for @dataSourcesPureTrackDescription.
  ///
  /// In en, this message translates to:
  /// **'An additional live aircraft position feed, available when PureTrack is enabled and connected.'**
  String get dataSourcesPureTrackDescription;

  /// No description provided for @dataSourcesGdl90Title.
  ///
  /// In en, this message translates to:
  /// **'Local receiver · GDL90'**
  String get dataSourcesGdl90Title;

  /// No description provided for @dataSourcesGdl90Description.
  ///
  /// In en, this message translates to:
  /// **'Traffic received from connected GDL90-compatible devices such as Stratux or SkyEcho 2. The original traffic source depends on the receiver.'**
  String get dataSourcesGdl90Description;

  /// No description provided for @dataSourcesPhotonDescription.
  ///
  /// In en, this message translates to:
  /// **'City and municipality search using the Photon service hosted by Komoot. Airport search uses the aeronautical catalog.'**
  String get dataSourcesPhotonDescription;

  /// No description provided for @dataSourcesIpDescription.
  ///
  /// In en, this message translates to:
  /// **'Approximate location based on the IP address when GPS location cannot be obtained.'**
  String get dataSourcesIpDescription;

  /// No description provided for @dataSourcesDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'GPS, sensors and onboard instruments'**
  String get dataSourcesDevicesTitle;

  /// No description provided for @dataSourcesDevicesDescription.
  ///
  /// In en, this message translates to:
  /// **'Own position and sensor readings from the device, plus flight and engine telemetry from onboard instruments connected through DroneCAN/Cannelloni, depending on the available equipment.'**
  String get dataSourcesDevicesDescription;

  /// No description provided for @dataSourcesOsmTitle.
  ///
  /// In en, this message translates to:
  /// **'OpenStreetMap'**
  String get dataSourcesOsmTitle;

  /// No description provided for @dataSourcesProtomapsTitle.
  ///
  /// In en, this message translates to:
  /// **'Protomaps'**
  String get dataSourcesProtomapsTitle;

  /// No description provided for @dataSourcesOpenAipTitle.
  ///
  /// In en, this message translates to:
  /// **'openAIP'**
  String get dataSourcesOpenAipTitle;

  /// No description provided for @dataSourcesMapterhornTitle.
  ///
  /// In en, this message translates to:
  /// **'Mapterhorn'**
  String get dataSourcesMapterhornTitle;

  /// No description provided for @dataSourcesNotamsTitle.
  ///
  /// In en, this message translates to:
  /// **'notams.online'**
  String get dataSourcesNotamsTitle;

  /// No description provided for @dataSourcesForecastTitle.
  ///
  /// In en, this message translates to:
  /// **'Open-Meteo · DWD ICON EU'**
  String get dataSourcesForecastTitle;

  /// No description provided for @dataSourcesRadarTitle.
  ///
  /// In en, this message translates to:
  /// **'RainViewer'**
  String get dataSourcesRadarTitle;

  /// No description provided for @dataSourcesOgnTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Glider Network · OGN'**
  String get dataSourcesOgnTitle;

  /// No description provided for @dataSourcesDdbTitle.
  ///
  /// In en, this message translates to:
  /// **'OGN Device Database · DDB'**
  String get dataSourcesDdbTitle;

  /// No description provided for @dataSourcesPureTrackTitle.
  ///
  /// In en, this message translates to:
  /// **'PureTrack'**
  String get dataSourcesPureTrackTitle;

  /// No description provided for @dataSourcesPhotonTitle.
  ///
  /// In en, this message translates to:
  /// **'Photon · Komoot'**
  String get dataSourcesPhotonTitle;

  /// No description provided for @dataSourcesIpTitle.
  ///
  /// In en, this message translates to:
  /// **'ipapi.co'**
  String get dataSourcesIpTitle;

  /// No description provided for @startupPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing your map'**
  String get startupPreparing;

  /// No description provided for @startupDescription.
  ///
  /// In en, this message translates to:
  /// **'Loading your settings and local map data.'**
  String get startupDescription;

  /// No description provided for @startupFooter.
  ///
  /// In en, this message translates to:
  /// **'The map will open when preparation is complete.'**
  String get startupFooter;

  /// No description provided for @startupFailed.
  ///
  /// In en, this message translates to:
  /// **'Preparation failed'**
  String get startupFailed;

  /// No description provided for @startupFailedDescription.
  ///
  /// In en, this message translates to:
  /// **'Your settings are preserved. Please try again.'**
  String get startupFailedDescription;

  /// No description provided for @startupRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get startupRetry;

  /// No description provided for @dronecanTitle.
  ///
  /// In en, this message translates to:
  /// **'DroneCAN'**
  String get dronecanTitle;

  /// No description provided for @dronecanTabGraphs.
  ///
  /// In en, this message translates to:
  /// **'Graphs'**
  String get dronecanTabGraphs;

  /// No description provided for @dronecanTabMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get dronecanTabMessages;

  /// No description provided for @dronecanTabGenerator.
  ///
  /// In en, this message translates to:
  /// **'Generator'**
  String get dronecanTabGenerator;

  /// No description provided for @dronecanOpenTools.
  ///
  /// In en, this message translates to:
  /// **'Open DroneCAN tools'**
  String get dronecanOpenTools;

  /// No description provided for @dronecanGeneratorType.
  ///
  /// In en, this message translates to:
  /// **'Message type'**
  String get dronecanGeneratorType;

  /// No description provided for @dronecanGeneratorRpm.
  ///
  /// In en, this message translates to:
  /// **'Engine RPM'**
  String get dronecanGeneratorRpm;

  /// No description provided for @dronecanGeneratorAirspeed.
  ///
  /// In en, this message translates to:
  /// **'Indicated airspeed'**
  String get dronecanGeneratorAirspeed;

  /// No description provided for @dronecanGeneratorFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel tank status'**
  String get dronecanGeneratorFuel;

  /// No description provided for @dronecanGeneratorCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom message (hex)'**
  String get dronecanGeneratorCustom;

  /// No description provided for @dronecanGeneratorHint.
  ///
  /// In en, this message translates to:
  /// **'Broadcast test data to the connected CAN bus. Receiving instruments may display these values. Use only on the ground.'**
  String get dronecanGeneratorHint;

  /// No description provided for @dronecanGeneratorWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Stork node ID allocation'**
  String get dronecanGeneratorWaiting;

  /// No description provided for @dronecanThisDeviceNodeId.
  ///
  /// In en, this message translates to:
  /// **'This device node ID'**
  String get dronecanThisDeviceNodeId;

  /// No description provided for @dronecanGeneratorGateway.
  ///
  /// In en, this message translates to:
  /// **'Gateway'**
  String get dronecanGeneratorGateway;

  /// No description provided for @dronecanGeneratorSendOnce.
  ///
  /// In en, this message translates to:
  /// **'Send once'**
  String get dronecanGeneratorSendOnce;

  /// No description provided for @dronecanGeneratorStart.
  ///
  /// In en, this message translates to:
  /// **'Start repeating'**
  String get dronecanGeneratorStart;

  /// No description provided for @dronecanGeneratorStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get dronecanGeneratorStop;

  /// No description provided for @dronecanGeneratorApply.
  ///
  /// In en, this message translates to:
  /// **'Apply values'**
  String get dronecanGeneratorApply;

  /// No description provided for @dronecanGeneratorPending.
  ///
  /// In en, this message translates to:
  /// **'Edited values have not been applied. Repeating the previous values.'**
  String get dronecanGeneratorPending;

  /// No description provided for @dronecanGeneratorInterval.
  ///
  /// In en, this message translates to:
  /// **'Interval (ms)'**
  String get dronecanGeneratorInterval;

  /// No description provided for @dronecanGeneratorIntervalHint.
  ///
  /// In en, this message translates to:
  /// **'100–60,000 ms'**
  String get dronecanGeneratorIntervalHint;

  /// No description provided for @dronecanGeneratorActive.
  ///
  /// In en, this message translates to:
  /// **'Test messages active'**
  String get dronecanGeneratorActive;

  /// No description provided for @dronecanGeneratorOpen.
  ///
  /// In en, this message translates to:
  /// **'Open generator'**
  String get dronecanGeneratorOpen;

  /// No description provided for @dronecanGeneratorSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get dronecanGeneratorSent;

  /// No description provided for @dronecanGeneratorLastSent.
  ///
  /// In en, this message translates to:
  /// **'Last sent'**
  String get dronecanGeneratorLastSent;

  /// No description provided for @dronecanGeneratorStopped.
  ///
  /// In en, this message translates to:
  /// **'Repeating stopped.'**
  String get dronecanGeneratorStopped;

  /// No description provided for @dronecanGeneratorDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Repeating stopped because the connection changed or was lost. Start it again manually after reconnecting.'**
  String get dronecanGeneratorDisconnected;

  /// No description provided for @dronecanGeneratorBackground.
  ///
  /// In en, this message translates to:
  /// **'Repeating stopped because the app went into the background.'**
  String get dronecanGeneratorBackground;

  /// No description provided for @dronecanGeneratorFailed.
  ///
  /// In en, this message translates to:
  /// **'The message could not be sent. Check the connection and try again.'**
  String get dronecanGeneratorFailed;

  /// No description provided for @dronecanGeneratorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid value within the stated range.'**
  String get dronecanGeneratorInvalid;

  /// No description provided for @dronecanGeneratorHexInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter hexadecimal bytes in pairs, up to 1,023 bytes.'**
  String get dronecanGeneratorHexInvalid;

  /// No description provided for @dronecanGeneratorSignatureInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 1–16 hexadecimal digits.'**
  String get dronecanGeneratorSignatureInvalid;

  /// No description provided for @dronecanGeneratorTechnical.
  ///
  /// In en, this message translates to:
  /// **'Technical details'**
  String get dronecanGeneratorTechnical;

  /// No description provided for @dronecanGeneratorPayload.
  ///
  /// In en, this message translates to:
  /// **'Payload (hex)'**
  String get dronecanGeneratorPayload;

  /// No description provided for @dronecanGeneratorSignature.
  ///
  /// In en, this message translates to:
  /// **'Data type signature (hex)'**
  String get dronecanGeneratorSignature;

  /// No description provided for @dronecanGeneratorMessageId.
  ///
  /// In en, this message translates to:
  /// **'Data type ID'**
  String get dronecanGeneratorMessageId;

  /// No description provided for @dronecanGeneratorRawHint.
  ///
  /// In en, this message translates to:
  /// **'Encoded DroneCAN broadcast payload only, without CAN headers, transfer CRC or tail bytes. The signature must match the DSDL definition.'**
  String get dronecanGeneratorRawHint;

  /// No description provided for @dronecanGeneratorLoad.
  ///
  /// In en, this message translates to:
  /// **'Engine load (%)'**
  String get dronecanGeneratorLoad;

  /// No description provided for @dronecanGeneratorThrottle.
  ///
  /// In en, this message translates to:
  /// **'Throttle position (%)'**
  String get dronecanGeneratorThrottle;

  /// No description provided for @dronecanGeneratorEcu.
  ///
  /// In en, this message translates to:
  /// **'ECU index'**
  String get dronecanGeneratorEcu;

  /// No description provided for @dronecanGeneratorEngineState.
  ///
  /// In en, this message translates to:
  /// **'Engine state'**
  String get dronecanGeneratorEngineState;

  /// No description provided for @dronecanGeneratorEngineStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get dronecanGeneratorEngineStopped;

  /// No description provided for @dronecanGeneratorEngineStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting'**
  String get dronecanGeneratorEngineStarting;

  /// No description provided for @dronecanGeneratorEngineRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get dronecanGeneratorEngineRunning;

  /// No description provided for @dronecanGeneratorEngineFault.
  ///
  /// In en, this message translates to:
  /// **'Fault'**
  String get dronecanGeneratorEngineFault;

  /// No description provided for @dronecanGeneratorSpeed.
  ///
  /// In en, this message translates to:
  /// **'Indicated airspeed (m/s)'**
  String get dronecanGeneratorSpeed;

  /// No description provided for @dronecanGeneratorVariance.
  ///
  /// In en, this message translates to:
  /// **'Airspeed variance ((m/s)²)'**
  String get dronecanGeneratorVariance;

  /// No description provided for @dronecanGeneratorFuelPercent.
  ///
  /// In en, this message translates to:
  /// **'Fuel remaining (%)'**
  String get dronecanGeneratorFuelPercent;

  /// No description provided for @dronecanGeneratorFuelVolume.
  ///
  /// In en, this message translates to:
  /// **'Fuel volume (cm³)'**
  String get dronecanGeneratorFuelVolume;

  /// No description provided for @dronecanGeneratorFuelRate.
  ///
  /// In en, this message translates to:
  /// **'Fuel consumption (cm³/min)'**
  String get dronecanGeneratorFuelRate;

  /// No description provided for @dronecanGeneratorFuelTemperature.
  ///
  /// In en, this message translates to:
  /// **'Fuel temperature (K)'**
  String get dronecanGeneratorFuelTemperature;

  /// No description provided for @dronecanGeneratorTankId.
  ///
  /// In en, this message translates to:
  /// **'Fuel tank ID'**
  String get dronecanGeneratorTankId;

  /// No description provided for @dronecanGeneratorRpmValue.
  ///
  /// In en, this message translates to:
  /// **'Engine speed (rpm)'**
  String get dronecanGeneratorRpmValue;

  /// No description provided for @dronecanGeneratorMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'{name} #{id}'**
  String dronecanGeneratorMessageLabel(String name, int id);

  /// No description provided for @dronecanGeneratorRunningMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'{name} #{id} · {interval} ms'**
  String dronecanGeneratorRunningMessageLabel(
    String name,
    int id,
    String interval,
  );

  /// No description provided for @dronecanGeneratorIntervalPreset.
  ///
  /// In en, this message translates to:
  /// **'{interval} ms'**
  String dronecanGeneratorIntervalPreset(String interval);

  /// No description provided for @dronecanGeneratorTypeIdentity.
  ///
  /// In en, this message translates to:
  /// **'{typeName} · ID {typeId}'**
  String dronecanGeneratorTypeIdentity(String typeName, int typeId);

  /// No description provided for @dronecanGeneratorSingleBanner.
  ///
  /// In en, this message translates to:
  /// **'Test messages active · {name} #{id} · {interval} ms'**
  String dronecanGeneratorSingleBanner(String name, int id, String interval);

  /// No description provided for @dronecanGeneratorMultipleBanner.
  ///
  /// In en, this message translates to:
  /// **'Test messages active: {count}'**
  String dronecanGeneratorMultipleBanner(int count);

  /// No description provided for @dronecanGeneratorBannerWithNotice.
  ///
  /// In en, this message translates to:
  /// **'{activity} · {notice}'**
  String dronecanGeneratorBannerWithNotice(String activity, String notice);

  /// No description provided for @dronecanGeneratorAddMessage.
  ///
  /// In en, this message translates to:
  /// **'Add message'**
  String get dronecanGeneratorAddMessage;

  /// No description provided for @dronecanGeneratorRemoveMessage.
  ///
  /// In en, this message translates to:
  /// **'Remove message'**
  String get dronecanGeneratorRemoveMessage;

  /// No description provided for @dronecanGeneratorStopAll.
  ///
  /// In en, this message translates to:
  /// **'Stop all'**
  String get dronecanGeneratorStopAll;

  /// No description provided for @dronecanTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get dronecanTabOverview;

  /// No description provided for @dronecanOverviewIp.
  ///
  /// In en, this message translates to:
  /// **'Gateway IP address'**
  String get dronecanOverviewIp;

  /// No description provided for @dronecanOverviewPort.
  ///
  /// In en, this message translates to:
  /// **'Gateway UDP port'**
  String get dronecanOverviewPort;

  /// No description provided for @dronecanOverviewLocalPort.
  ///
  /// In en, this message translates to:
  /// **'Local UDP port'**
  String get dronecanOverviewLocalPort;

  /// No description provided for @dronecanOverviewTraffic.
  ///
  /// In en, this message translates to:
  /// **'Connection traffic'**
  String get dronecanOverviewTraffic;

  /// No description provided for @dronecanOverviewSentPackets.
  ///
  /// In en, this message translates to:
  /// **'Packets sent'**
  String get dronecanOverviewSentPackets;

  /// No description provided for @dronecanOverviewReceivedPackets.
  ///
  /// In en, this message translates to:
  /// **'Packets received'**
  String get dronecanOverviewReceivedPackets;

  /// No description provided for @dronecanOverviewInvalidPackets.
  ///
  /// In en, this message translates to:
  /// **'Invalid received packets'**
  String get dronecanOverviewInvalidPackets;

  /// No description provided for @dronecanOverviewSendErrors.
  ///
  /// In en, this message translates to:
  /// **'Send errors'**
  String get dronecanOverviewSendErrors;

  /// No description provided for @dronecanOverviewSocketErrors.
  ///
  /// In en, this message translates to:
  /// **'Socket errors'**
  String get dronecanOverviewSocketErrors;

  /// No description provided for @dronecanOverviewSentBytes.
  ///
  /// In en, this message translates to:
  /// **'Data sent'**
  String get dronecanOverviewSentBytes;

  /// No description provided for @dronecanOverviewReceivedBytes.
  ///
  /// In en, this message translates to:
  /// **'Data received'**
  String get dronecanOverviewReceivedBytes;

  /// Traffic byte total and rate. Numeric values are already formatted for the locale; unit is B, kB or MB, with 1024 bytes per kilobyte.
  ///
  /// In en, this message translates to:
  /// **'{total} {unit} · {rate} KB/s'**
  String dronecanOverviewDataRate(String total, String unit, String rate);

  /// No description provided for @dronecanOverviewLastReceived.
  ///
  /// In en, this message translates to:
  /// **'Last packet received'**
  String get dronecanOverviewLastReceived;

  /// No description provided for @dronecanOverviewSince.
  ///
  /// In en, this message translates to:
  /// **'Counting since'**
  String get dronecanOverviewSince;

  /// No description provided for @dronecanOverviewTrafficHint.
  ///
  /// In en, this message translates to:
  /// **'Local Cannelloni UDP traffic since gateway selection, including telemetry and test messages. Invalid packets are included in received packets. Counters survive reconnects and reset when the selected gateway changes.'**
  String get dronecanOverviewTrafficHint;

  /// No description provided for @dronecanOverviewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Connection overview is unavailable.'**
  String get dronecanOverviewUnavailable;

  /// No description provided for @dronecanGeneratorCht.
  ///
  /// In en, this message translates to:
  /// **'CHT temperatures'**
  String get dronecanGeneratorCht;

  /// No description provided for @dronecanGeneratorCylinderCount.
  ///
  /// In en, this message translates to:
  /// **'Number of cylinders'**
  String get dronecanGeneratorCylinderCount;

  /// No description provided for @dronecanGeneratorChtHint.
  ///
  /// In en, this message translates to:
  /// **'CHT is entered in °C and sent in Kelvin. This engine status message also includes RPM and engine state; other sensor readings are sent as unavailable.'**
  String get dronecanGeneratorChtHint;

  /// No description provided for @dronecanGeneratorChtCylinder.
  ///
  /// In en, this message translates to:
  /// **'CHT cylinder {cylinder} (°C)'**
  String dronecanGeneratorChtCylinder(int cylinder);

  /// No description provided for @dronecanGeneratorEngineStatus.
  ///
  /// In en, this message translates to:
  /// **'Engine status (1120)'**
  String get dronecanGeneratorEngineStatus;

  /// No description provided for @dronecanGeneratorEngineStatusHint.
  ///
  /// In en, this message translates to:
  /// **'All engine Status fields are editable. Temperatures are entered in °C and sent in Kelvin. Leave a sensor reading empty for unavailable (NaN).'**
  String get dronecanGeneratorEngineStatusHint;

  /// No description provided for @dronecanGeneratorEngine.
  ///
  /// In en, this message translates to:
  /// **'Engine'**
  String get dronecanGeneratorEngine;

  /// No description provided for @dronecanGeneratorEngineSensors.
  ///
  /// In en, this message translates to:
  /// **'Engine sensors'**
  String get dronecanGeneratorEngineSensors;

  /// No description provided for @dronecanGeneratorCylinder.
  ///
  /// In en, this message translates to:
  /// **'Cylinder {cylinder}'**
  String dronecanGeneratorCylinder(int cylinder);

  /// No description provided for @dronecanGeneratorUnavailableHint.
  ///
  /// In en, this message translates to:
  /// **'Empty = unavailable (NaN)'**
  String get dronecanGeneratorUnavailableHint;

  /// No description provided for @dronecanGeneratorFlags.
  ///
  /// In en, this message translates to:
  /// **'Flags (bitmask)'**
  String get dronecanGeneratorFlags;

  /// No description provided for @dronecanGeneratorSparkPlug.
  ///
  /// In en, this message translates to:
  /// **'Spark plug usage'**
  String get dronecanGeneratorSparkPlug;

  /// No description provided for @dronecanGeneratorSparkDwell.
  ///
  /// In en, this message translates to:
  /// **'Spark dwell time (ms)'**
  String get dronecanGeneratorSparkDwell;

  /// No description provided for @dronecanGeneratorAtmosphericPressure.
  ///
  /// In en, this message translates to:
  /// **'Atmospheric pressure (kPa)'**
  String get dronecanGeneratorAtmosphericPressure;

  /// No description provided for @dronecanGeneratorManifoldPressure.
  ///
  /// In en, this message translates to:
  /// **'Intake manifold pressure (kPa)'**
  String get dronecanGeneratorManifoldPressure;

  /// No description provided for @dronecanGeneratorManifoldTemperature.
  ///
  /// In en, this message translates to:
  /// **'Intake manifold temperature (°C)'**
  String get dronecanGeneratorManifoldTemperature;

  /// No description provided for @dronecanGeneratorCoolantTemperature.
  ///
  /// In en, this message translates to:
  /// **'Coolant temperature (°C)'**
  String get dronecanGeneratorCoolantTemperature;

  /// No description provided for @dronecanGeneratorOilPressure.
  ///
  /// In en, this message translates to:
  /// **'Oil pressure (kPa)'**
  String get dronecanGeneratorOilPressure;

  /// No description provided for @dronecanGeneratorOilTemperature.
  ///
  /// In en, this message translates to:
  /// **'Oil temperature (°C)'**
  String get dronecanGeneratorOilTemperature;

  /// No description provided for @dronecanGeneratorFuelPressure.
  ///
  /// In en, this message translates to:
  /// **'Fuel pressure (kPa)'**
  String get dronecanGeneratorFuelPressure;

  /// No description provided for @dronecanGeneratorConsumedFuel.
  ///
  /// In en, this message translates to:
  /// **'Consumed fuel volume (cm³)'**
  String get dronecanGeneratorConsumedFuel;

  /// No description provided for @dronecanGeneratorChtValue.
  ///
  /// In en, this message translates to:
  /// **'CHT (°C)'**
  String get dronecanGeneratorChtValue;

  /// No description provided for @dronecanGeneratorEgtValue.
  ///
  /// In en, this message translates to:
  /// **'EGT (°C)'**
  String get dronecanGeneratorEgtValue;

  /// No description provided for @dronecanGeneratorIgnitionTiming.
  ///
  /// In en, this message translates to:
  /// **'Ignition timing (°)'**
  String get dronecanGeneratorIgnitionTiming;

  /// No description provided for @dronecanGeneratorInjectionTime.
  ///
  /// In en, this message translates to:
  /// **'Injection time (ms)'**
  String get dronecanGeneratorInjectionTime;

  /// No description provided for @dronecanGeneratorLambda.
  ///
  /// In en, this message translates to:
  /// **'Lambda coefficient'**
  String get dronecanGeneratorLambda;

  /// No description provided for @dronecanGraphEngineStatus.
  ///
  /// In en, this message translates to:
  /// **'Engine status'**
  String get dronecanGraphEngineStatus;

  /// No description provided for @dronecanGraphParameter.
  ///
  /// In en, this message translates to:
  /// **'Parameter'**
  String get dronecanGraphParameter;

  /// No description provided for @dronecanGraphAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to graph'**
  String get dronecanGraphAdd;

  /// No description provided for @dronecanGraphWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for supported DroneCAN messages. Connect a gateway in Settings.'**
  String get dronecanGraphWaiting;

  /// No description provided for @dronecanGraphUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Graph data is unavailable. Check the connection in Overview.'**
  String get dronecanGraphUnavailable;

  /// No description provided for @dronecanGraphPause.
  ///
  /// In en, this message translates to:
  /// **'Pause view'**
  String get dronecanGraphPause;

  /// No description provided for @dronecanGraphLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get dronecanGraphLive;

  /// No description provided for @dronecanGraphZoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get dronecanGraphZoomIn;

  /// No description provided for @dronecanGraphZoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get dronecanGraphZoomOut;

  /// No description provided for @dronecanGraphReset.
  ///
  /// In en, this message translates to:
  /// **'Reset view'**
  String get dronecanGraphReset;

  /// No description provided for @dronecanGraphTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get dronecanGraphTime;

  /// No description provided for @dronecanGraphEmpty.
  ///
  /// In en, this message translates to:
  /// **'Choose a received message and parameter, then add it to the graph.'**
  String get dronecanGraphEmpty;

  /// No description provided for @dronecanGraphAwaitingValues.
  ///
  /// In en, this message translates to:
  /// **'Waiting for new values…'**
  String get dronecanGraphAwaitingValues;

  /// No description provided for @dronecanGraphHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to pan, pinch or scroll to zoom. Tap a series to show its Y axis. Manual Y ranges also support vertical pan and pinch. Capture continues while paused. History: 10 min, up to 6,000 samples per series.'**
  String get dronecanGraphHint;

  /// No description provided for @dronecanGraphColor.
  ///
  /// In en, this message translates to:
  /// **'Series color'**
  String get dronecanGraphColor;

  /// No description provided for @dronecanGraphRange.
  ///
  /// In en, this message translates to:
  /// **'Y axis range'**
  String get dronecanGraphRange;

  /// No description provided for @dronecanGraphRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove series'**
  String get dronecanGraphRemove;

  /// No description provided for @dronecanGraphAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get dronecanGraphAuto;

  /// No description provided for @dronecanGraphManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get dronecanGraphManual;

  /// No description provided for @dronecanGraphMin.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get dronecanGraphMin;

  /// No description provided for @dronecanGraphMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get dronecanGraphMax;

  /// No description provided for @dronecanGraphInvalidRange.
  ///
  /// In en, this message translates to:
  /// **'Enter finite numbers with minimum less than maximum.'**
  String get dronecanGraphInvalidRange;

  /// No description provided for @dronecanGraphLimit.
  ///
  /// In en, this message translates to:
  /// **'Maximum 12 series. Remove a series to add another.'**
  String get dronecanGraphLimit;

  /// No description provided for @dronecanMessagesStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get dronecanMessagesStart;

  /// No description provided for @dronecanMessagesStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get dronecanMessagesStop;

  /// No description provided for @dronecanMessagesCount.
  ///
  /// In en, this message translates to:
  /// **'{visible} shown · {total} captured'**
  String dronecanMessagesCount(int visible, int total);

  /// No description provided for @dronecanMessagesLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest messages'**
  String get dronecanMessagesLatest;

  /// No description provided for @dronecanMessagesFilter.
  ///
  /// In en, this message translates to:
  /// **'Message ID or name'**
  String get dronecanMessagesFilter;

  /// No description provided for @dronecanMessagesFilterHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 1120 or reciprocating'**
  String get dronecanMessagesFilterHint;

  /// No description provided for @dronecanMessagesClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear message filter'**
  String get dronecanMessagesClearFilter;

  /// No description provided for @dronecanMessagesSource.
  ///
  /// In en, this message translates to:
  /// **'Source node ID'**
  String get dronecanMessagesSource;

  /// No description provided for @dronecanMessagesDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination node ID'**
  String get dronecanMessagesDestination;

  /// Destination filter hint. All is a literal case-insensitive filter token and must remain in English; its meaning may be explained in the translation.
  ///
  /// In en, this message translates to:
  /// **'0–127 / All'**
  String get dronecanMessagesDestinationHint;

  /// No description provided for @dronecanMessagesBroadcastDestination.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get dronecanMessagesBroadcastDestination;

  /// No description provided for @dronecanMessagesInvalidNode.
  ///
  /// In en, this message translates to:
  /// **'Enter 0–127'**
  String get dronecanMessagesInvalidNode;

  /// No description provided for @dronecanMessagesInvalidDestination.
  ///
  /// In en, this message translates to:
  /// **'Enter 0–127 or All'**
  String get dronecanMessagesInvalidDestination;

  /// No description provided for @dronecanMessagesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Message capture is unavailable. Check the connection in Overview.'**
  String get dronecanMessagesUnavailable;

  /// No description provided for @dronecanMessagesDiscarded.
  ///
  /// In en, this message translates to:
  /// **'{count} oldest messages removed. History limit: 2,000 messages / 2 MiB of payloads.'**
  String dronecanMessagesDiscarded(int count);

  /// No description provided for @dronecanMessagesPaused.
  ///
  /// In en, this message translates to:
  /// **'Capture stopped. Start clears the list and begins a new capture.'**
  String get dronecanMessagesPaused;

  /// No description provided for @dronecanMessagesWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for received DroneCAN messages…'**
  String get dronecanMessagesWaiting;

  /// No description provided for @dronecanMessagesNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No messages match these filters.'**
  String get dronecanMessagesNoMatch;

  /// No description provided for @dronecanMessagesTime.
  ///
  /// In en, this message translates to:
  /// **'Received at'**
  String get dronecanMessagesTime;

  /// No description provided for @dronecanMessagesSourceColumn.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get dronecanMessagesSourceColumn;

  /// No description provided for @dronecanMessagesDestinationColumn.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get dronecanMessagesDestinationColumn;

  /// No description provided for @dronecanMessagesId.
  ///
  /// In en, this message translates to:
  /// **'Message ID'**
  String get dronecanMessagesId;

  /// No description provided for @dronecanMessagesName.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get dronecanMessagesName;

  /// No description provided for @dronecanMessagesKind.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get dronecanMessagesKind;

  /// No description provided for @dronecanMessagesUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown message type'**
  String get dronecanMessagesUnknown;

  /// No description provided for @dronecanMessagesBroadcast.
  ///
  /// In en, this message translates to:
  /// **'Broadcast'**
  String get dronecanMessagesBroadcast;

  /// No description provided for @dronecanMessagesRequest.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get dronecanMessagesRequest;

  /// No description provided for @dronecanMessagesResponse.
  ///
  /// In en, this message translates to:
  /// **'Response'**
  String get dronecanMessagesResponse;

  /// No description provided for @dronecanMessagesDetails.
  ///
  /// In en, this message translates to:
  /// **'Message details'**
  String get dronecanMessagesDetails;

  /// No description provided for @dronecanMessagesNoFields.
  ///
  /// In en, this message translates to:
  /// **'This request has no payload fields.'**
  String get dronecanMessagesNoFields;

  /// No description provided for @dronecanMessagesUnknownDetails.
  ///
  /// In en, this message translates to:
  /// **'No decoder is available for this type. The original payload is shown below.'**
  String get dronecanMessagesUnknownDetails;

  /// No description provided for @dronecanMessagesInvalidPayload.
  ///
  /// In en, this message translates to:
  /// **'The payload could not be decoded or failed its CRC check. The original bytes remain available.'**
  String get dronecanMessagesInvalidPayload;

  /// No description provided for @dronecanMessagesCanFd.
  ///
  /// In en, this message translates to:
  /// **'CAN-FD payload captured. Structured decoding currently supports classic CAN layouts.'**
  String get dronecanMessagesCanFd;

  /// No description provided for @dronecanMessagesSingleFrame.
  ///
  /// In en, this message translates to:
  /// **'Single frame (no transfer CRC)'**
  String get dronecanMessagesSingleFrame;

  /// No description provided for @dronecanMessagesCrcVerified.
  ///
  /// In en, this message translates to:
  /// **'Transfer CRC verified'**
  String get dronecanMessagesCrcVerified;

  /// No description provided for @dronecanMessagesCrcUnknown.
  ///
  /// In en, this message translates to:
  /// **'Transfer CRC not verified (unknown type signature)'**
  String get dronecanMessagesCrcUnknown;

  /// No description provided for @dronecanMessagesCrcInvalid.
  ///
  /// In en, this message translates to:
  /// **'Transfer CRC mismatch'**
  String get dronecanMessagesCrcInvalid;

  /// No description provided for @dronecanMessagesPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get dronecanMessagesPriority;

  /// No description provided for @dronecanMessagesSize.
  ///
  /// In en, this message translates to:
  /// **'Payload size'**
  String get dronecanMessagesSize;

  /// No description provided for @dronecanMessagesIntegrity.
  ///
  /// In en, this message translates to:
  /// **'Integrity'**
  String get dronecanMessagesIntegrity;

  /// No description provided for @dronecanMessagesFields.
  ///
  /// In en, this message translates to:
  /// **'Decoded fields'**
  String get dronecanMessagesFields;

  /// No description provided for @dronecanMessagesRaw.
  ///
  /// In en, this message translates to:
  /// **'Raw payload (hex)'**
  String get dronecanMessagesRaw;

  /// No description provided for @dronecanMessagesUnavailableValue.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get dronecanMessagesUnavailableValue;

  /// No description provided for @dronecanMessagesFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get dronecanMessagesFilters;

  /// No description provided for @dronecanMessagesTransferDetails.
  ///
  /// In en, this message translates to:
  /// **'Transfer details'**
  String get dronecanMessagesTransferDetails;

  /// No description provided for @filesTitle.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get filesTitle;

  /// No description provided for @filesPath.
  ///
  /// In en, this message translates to:
  /// **'Device path'**
  String get filesPath;

  /// No description provided for @filesOpen.
  ///
  /// In en, this message translates to:
  /// **'Open path'**
  String get filesOpen;

  /// No description provided for @filesRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get filesRefresh;

  /// No description provided for @filesNew.
  ///
  /// In en, this message translates to:
  /// **'New file'**
  String get filesNew;

  /// No description provided for @filesImport.
  ///
  /// In en, this message translates to:
  /// **'Import local file'**
  String get filesImport;

  /// No description provided for @filesExport.
  ///
  /// In en, this message translates to:
  /// **'Export local copy'**
  String get filesExport;

  /// No description provided for @filesUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload to device'**
  String get filesUpload;

  /// No description provided for @filesSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to device'**
  String get filesSaved;

  /// No description provided for @filesModified.
  ///
  /// In en, this message translates to:
  /// **'Local changes'**
  String get filesModified;

  /// No description provided for @filesReady.
  ///
  /// In en, this message translates to:
  /// **'No local changes'**
  String get filesReady;

  /// No description provided for @filesPartial.
  ///
  /// In en, this message translates to:
  /// **'Upload incomplete. Local changes are preserved; retry will upload the complete file.'**
  String get filesPartial;

  /// No description provided for @filesCancelled.
  ///
  /// In en, this message translates to:
  /// **'Transfer cancelled'**
  String get filesCancelled;

  /// No description provided for @filesDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard local changes?'**
  String get filesDiscard;

  /// No description provided for @filesDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'This file has changes that have not been saved to the device.'**
  String get filesDiscardBody;

  /// No description provided for @filesDiscardAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get filesDiscardAction;

  /// No description provided for @filesDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry from the device? Deleting a directory also deletes all its contents.'**
  String get filesDeleteBody;

  /// No description provided for @filesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No entries. You can also open a known file path directly.'**
  String get filesEmpty;

  /// No description provided for @filesSelect.
  ///
  /// In en, this message translates to:
  /// **'Select a file to edit'**
  String get filesSelect;

  /// No description provided for @filesText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get filesText;

  /// No description provided for @filesHex.
  ///
  /// In en, this message translates to:
  /// **'Hex'**
  String get filesHex;

  /// No description provided for @filesNpy.
  ///
  /// In en, this message translates to:
  /// **'NPY table'**
  String get filesNpy;

  /// No description provided for @filesRedo.
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get filesRedo;

  /// No description provided for @filesInvalidText.
  ///
  /// In en, this message translates to:
  /// **'Not valid UTF-8. Use the hex editor.'**
  String get filesInvalidText;

  /// No description provided for @filesWrap.
  ///
  /// In en, this message translates to:
  /// **'Wrap lines'**
  String get filesWrap;

  /// No description provided for @filesFind.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get filesFind;

  /// No description provided for @filesReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace with'**
  String get filesReplace;

  /// No description provided for @filesReplaceAll.
  ///
  /// In en, this message translates to:
  /// **'Replace all'**
  String get filesReplaceAll;

  /// No description provided for @filesNext.
  ///
  /// In en, this message translates to:
  /// **'Next match'**
  String get filesNext;

  /// No description provided for @filesOffset.
  ///
  /// In en, this message translates to:
  /// **'Byte offset'**
  String get filesOffset;

  /// No description provided for @filesValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get filesValue;

  /// No description provided for @filesInsert.
  ///
  /// In en, this message translates to:
  /// **'Insert hex bytes'**
  String get filesInsert;

  /// No description provided for @filesHexValue.
  ///
  /// In en, this message translates to:
  /// **'Hex bytes (e.g. 01 FF 2A)'**
  String get filesHexValue;

  /// No description provided for @filesInvalidHex.
  ///
  /// In en, this message translates to:
  /// **'Enter complete hexadecimal bytes.'**
  String get filesInvalidHex;

  /// No description provided for @filesInvalidOffset.
  ///
  /// In en, this message translates to:
  /// **'Offset is outside the file.'**
  String get filesInvalidOffset;

  /// No description provided for @filesGo.
  ///
  /// In en, this message translates to:
  /// **'Go to offset'**
  String get filesGo;

  /// No description provided for @filesRows.
  ///
  /// In en, this message translates to:
  /// **'Row offset'**
  String get filesRows;

  /// No description provided for @filesColumns.
  ///
  /// In en, this message translates to:
  /// **'Column offset'**
  String get filesColumns;

  /// No description provided for @filesAxis.
  ///
  /// In en, this message translates to:
  /// **'Axis'**
  String get filesAxis;

  /// No description provided for @filesRowAxis.
  ///
  /// In en, this message translates to:
  /// **'Rows axis'**
  String get filesRowAxis;

  /// No description provided for @filesColumnAxis.
  ///
  /// In en, this message translates to:
  /// **'Columns axis'**
  String get filesColumnAxis;

  /// No description provided for @filesPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste table'**
  String get filesPaste;

  /// No description provided for @filesPasteHint.
  ///
  /// In en, this message translates to:
  /// **'Tab-separated columns, one row per line'**
  String get filesPasteHint;

  /// No description provided for @filesCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy table'**
  String get filesCopy;

  /// No description provided for @filesUploadConflict.
  ///
  /// In en, this message translates to:
  /// **'The device file changed or its contents could not be verified. Your edits are still here. Reopen the file to reload it, or upload again to replace the entire file.'**
  String get filesUploadConflict;

  /// No description provided for @filesClipboardLimit.
  ///
  /// In en, this message translates to:
  /// **'This table is too large to copy. Save it as a CSV file instead?'**
  String get filesClipboardLimit;

  /// No description provided for @filesExportTable.
  ///
  /// In en, this message translates to:
  /// **'Export table'**
  String get filesExportTable;

  /// No description provided for @filesCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get filesCopied;

  /// No description provided for @filesOutOfBounds.
  ///
  /// In en, this message translates to:
  /// **'Table exceeds array dimensions.'**
  String get filesOutOfBounds;

  /// No description provided for @filesLimit.
  ///
  /// In en, this message translates to:
  /// **'Editor limit is 32 KiB.'**
  String get filesLimit;

  /// No description provided for @filesReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read-only'**
  String get filesReadOnly;

  /// No description provided for @filesOverwrite.
  ///
  /// In en, this message translates to:
  /// **'A file exists at this path. Replace it?'**
  String get filesOverwrite;

  /// No description provided for @filesMayOverwrite.
  ///
  /// In en, this message translates to:
  /// **'The device could not confirm whether this path exists. Replace any existing file at this path?'**
  String get filesMayOverwrite;

  /// No description provided for @filesBinarySize.
  ///
  /// In en, this message translates to:
  /// **'bytes'**
  String get filesBinarySize;

  /// No description provided for @filesNewNpy.
  ///
  /// In en, this message translates to:
  /// **'New NPY file'**
  String get filesNewNpy;

  /// No description provided for @filesNpyType.
  ///
  /// In en, this message translates to:
  /// **'Data type'**
  String get filesNpyType;

  /// No description provided for @filesNpyCreateHint.
  ///
  /// In en, this message translates to:
  /// **'Creates an empty table with no data rows. Blank names become column_1, column_2, etc. Fill the empty inputs in the editor and choose Add row.'**
  String get filesNpyCreateHint;

  /// No description provided for @filesNpyExtension.
  ///
  /// In en, this message translates to:
  /// **'NPY file names must end with .npy.'**
  String get filesNpyExtension;

  /// No description provided for @filesAddRow.
  ///
  /// In en, this message translates to:
  /// **'Add row'**
  String get filesAddRow;

  /// No description provided for @filesInvalidCells.
  ///
  /// In en, this message translates to:
  /// **'Correct the highlighted cells before uploading.'**
  String get filesInvalidCells;

  /// No description provided for @filesCell.
  ///
  /// In en, this message translates to:
  /// **'Cell'**
  String get filesCell;

  /// No description provided for @filesDeleteRow.
  ///
  /// In en, this message translates to:
  /// **'Delete row'**
  String get filesDeleteRow;

  /// No description provided for @filesTxtExtension.
  ///
  /// In en, this message translates to:
  /// **'TXT file names must end with .txt.'**
  String get filesTxtExtension;

  /// No description provided for @filesNpyColumns.
  ///
  /// In en, this message translates to:
  /// **'Number of columns'**
  String get filesNpyColumns;

  /// No description provided for @filesNpyColumnsHint.
  ///
  /// In en, this message translates to:
  /// **'Choose 1–256 columns, then set a name and type for each.'**
  String get filesNpyColumnsHint;

  /// No description provided for @filesNpyInvalidColumns.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number of columns from 1 to 256.'**
  String get filesNpyInvalidColumns;

  /// No description provided for @filesNpyColumnName.
  ///
  /// In en, this message translates to:
  /// **'Column name'**
  String get filesNpyColumnName;

  /// No description provided for @filesNpyColumnNamesInvalid.
  ///
  /// In en, this message translates to:
  /// **'Column names must be unique and cannot contain NUL.'**
  String get filesNpyColumnNamesInvalid;

  /// No description provided for @filesNpyDraftHint.
  ///
  /// In en, this message translates to:
  /// **'Fill every column in the blank input row, then choose Add row.'**
  String get filesNpyDraftHint;

  /// No description provided for @filesValueRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a value.'**
  String get filesValueRequired;

  /// No description provided for @filesRowCount.
  ///
  /// In en, this message translates to:
  /// **'rows'**
  String get filesRowCount;

  /// No description provided for @filesColumnCount.
  ///
  /// In en, this message translates to:
  /// **'columns'**
  String get filesColumnCount;

  /// No description provided for @filesInvalidPath.
  ///
  /// In en, this message translates to:
  /// **'Invalid device path (maximum 200 UTF-8 bytes).'**
  String get filesInvalidPath;

  /// No description provided for @filesErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'File or directory not found.'**
  String get filesErrorNotFound;

  /// No description provided for @filesErrorIo.
  ///
  /// In en, this message translates to:
  /// **'Device could not read or write the file.'**
  String get filesErrorIo;

  /// No description provided for @filesErrorAccess.
  ///
  /// In en, this message translates to:
  /// **'Access denied by the device.'**
  String get filesErrorAccess;

  /// No description provided for @filesErrorDirectory.
  ///
  /// In en, this message translates to:
  /// **'The selected path is a directory.'**
  String get filesErrorDirectory;

  /// No description provided for @filesErrorTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file exceeds the device limit.'**
  String get filesErrorTooLarge;

  /// No description provided for @filesErrorStorageFull.
  ///
  /// In en, this message translates to:
  /// **'Device storage is full.'**
  String get filesErrorStorageFull;

  /// No description provided for @filesErrorUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The device does not support this operation.'**
  String get filesErrorUnsupported;

  /// No description provided for @filesErrorDevice.
  ///
  /// In en, this message translates to:
  /// **'Device file error ({code}).'**
  String filesErrorDevice(int code);

  /// No description provided for @filesErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The device did not respond within 10 seconds.'**
  String get filesErrorTimeout;

  /// No description provided for @filesErrorDirectoryLimit.
  ///
  /// In en, this message translates to:
  /// **'The directory contains too many entries.'**
  String get filesErrorDirectoryLimit;

  /// No description provided for @filesErrorLocal.
  ///
  /// In en, this message translates to:
  /// **'Could not read or save the local file.'**
  String get filesErrorLocal;

  /// No description provided for @filesErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'The file operation failed. Check the connection and try again.'**
  String get filesErrorFailed;

  /// No description provided for @filesInvalidFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid or unsupported file format.'**
  String get filesInvalidFormat;

  /// No description provided for @filesInvalidBoolean.
  ///
  /// In en, this message translates to:
  /// **'Expected true, false, 0 or 1.'**
  String get filesInvalidBoolean;

  /// No description provided for @filesFloat32Overflow.
  ///
  /// In en, this message translates to:
  /// **'Value exceeds float32 range.'**
  String get filesFloat32Overflow;

  /// No description provided for @filesIntegerRange.
  ///
  /// In en, this message translates to:
  /// **'Value must be between {min} and {max}.'**
  String filesIntegerRange(String min, String max);

  /// No description provided for @filesChooseColumn.
  ///
  /// In en, this message translates to:
  /// **'Choose a column to edit a record value.'**
  String get filesChooseColumn;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'sk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'sk':
      return AppLocalizationsSk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
