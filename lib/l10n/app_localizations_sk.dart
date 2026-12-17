// Generated legacy delegate list is unused; see localizations.dart.
// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get settingsDisplayPreferences => 'Vzhľad a jazyk';

  @override
  String get settingsTheme => 'Téma';

  @override
  String get settingsLanguage => 'Jazyk';

  @override
  String get settingsFollowSystem => 'Podľa systému';

  @override
  String get settingsLightTheme => 'Svetlá';

  @override
  String get settingsDarkTheme => 'Tmavá';

  @override
  String get settingsEnglish => 'Angličtina';

  @override
  String get settingsSlovak => 'Slovenčina';

  @override
  String get settingsPreferenceSaveFailed => 'Predvoľbu sa nepodarilo uložiť.';

  @override
  String get appTitle => 'Stork nav';

  @override
  String get mapLoadingError => 'Chyba pri načítavaní štýlu mapy';

  @override
  String get menu => 'Menu';

  @override
  String get offlineMaps => 'Offline mapy';

  @override
  String get aircraft => 'Lietadlo';

  @override
  String get pilot => 'Pilot';

  @override
  String get unknownAircraft => 'Neznáme lietadlo';

  @override
  String get anonymousPilot => 'Anonymný pilot';

  @override
  String unknownPilotWithId(String id) {
    return 'Neznámy pilot ($id)';
  }

  @override
  String unknownAircraftWithId(String id) {
    return 'Neznáme lietadlo ($id)';
  }

  @override
  String get filterAllPilots => 'Všetci piloti';

  @override
  String get filterAllAircraft => 'Všetky lietadlá';

  @override
  String get editSettings => 'Nastavenia';

  @override
  String get pilotTotalHours => 'Nálet (pilot)';

  @override
  String get aircraftTotalHours => 'Nálet (lietadlo)';

  @override
  String get airportDetails => 'Detaili letiska';

  @override
  String get downloadMaps => 'Stiahnuť mapy';

  @override
  String get updateMaps => 'Aktualizovať mapy';

  @override
  String lastUpdate(String date) {
    return 'Posledná aktualizácia: $date';
  }

  @override
  String get addArea => 'Pridať oblasť';

  @override
  String get deleteArea => 'Vymazať oblasť';

  @override
  String get deleteAll => 'Vymazať všetko';

  @override
  String areaCount(int count) {
    return 'Počet oblastí na stiahnutie: $count';
  }

  @override
  String get noAreasSelected => 'Žiadne oblasti na stiahnutie';

  @override
  String get selectOfflineArea => 'Vybrať oblasť';

  @override
  String get drawOfflineAreaHint =>
      'Ťahom po mape vyznačte oblasť na stiahnutie.';

  @override
  String get offlineMapsReady => 'Pripravené na použitie offline';

  @override
  String get offlineMapsDownloadRequired => 'Vybrané oblasti treba stiahnuť';

  @override
  String get deleteConfirmationTitle => 'Vymazať všetko';

  @override
  String get deleteConfirmationContent =>
      'Naozaj chcete vymazať všetky oblasti a stiahnuté mapy? Táto akcia je nevratná a odstráni aj všetky dáta z pamäte.';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get delete => 'Vymazať';

  @override
  String tileProgress(int downloaded, int total, String size) {
    return '$downloaded / $total dlaždíc ($size)';
  }

  @override
  String get downloadingMetadata => 'Sťahovanie metadát štátov...';

  @override
  String metadataProgress(int current, int total) {
    return '$current / $total súborov';
  }

  @override
  String lastUpdateDetail(
    String size,
    String world,
    String openaip,
    String terrain,
    String metadata,
  ) {
    return '($size - Svet: $world, openAIP: $openaip, Terén: $terrain, Metadáta: $metadata)';
  }

  @override
  String get cancelDownload => 'Zrušiť sťahovanie';

  @override
  String get downloadError =>
      'Chyba pri sťahovaní máp. Skontrolujte prosím internetové pripojenie.';

  @override
  String get settings => 'Nastavenia';

  @override
  String get mapFontSize => 'Veľkosť písma na mape';

  @override
  String get mapControlSize => 'Veľkosť ovládacích prvkov';

  @override
  String get mapDefaultZoom => 'Predvolený zoom mapy';

  @override
  String get mapOverviewZoom => 'Zoom prehľadu mapy';

  @override
  String get mapFollowZoom => 'Zoom sledovania mapy';

  @override
  String get mapFollowPitch => 'Náklon mapy pri sledovaní (°)';

  @override
  String get mapFollowPitchHint =>
      'Väčší náklon zlepší výhľad dopredu, ale vyžaduje vyšší výkon a mapa môže sekať.';

  @override
  String get resetSettings => 'Resetovať nastavenia';

  @override
  String get gpsEnable => 'Zapnúť GPS';

  @override
  String get gpsWaiting => 'Čakám na GPS...';

  @override
  String get gpsFollow => 'Sledovať polohu';

  @override
  String get gpsStopFollow => 'Prestať sledovať polohu';

  @override
  String get cannelloniGateway => 'Cannelloni brána';

  @override
  String get autoSelectDevice => 'Automaticky vybrať zariadenie';

  @override
  String get selectedDevice => 'Vybrané zariadenie';

  @override
  String get noneSelected => 'Žiadne';

  @override
  String get flightSettings => 'Nastavenia letu';

  @override
  String get inactiveThreshold => 'Neaktívne (Pod minimom)';

  @override
  String get minErrorThreshold => 'Kriticky nízka hodnota';

  @override
  String get minWarningThreshold => 'Nebezpečne nízka hodnota';

  @override
  String get maxWarningThreshold => 'Nebezpečne vysoká hodnota';

  @override
  String get maxErrorThreshold => 'Kriticky vysoká hodnota';

  @override
  String get editThresholdValues => 'Presné nastavenie';

  @override
  String get thresholdValueInvalid => 'Zadajte platné číslo.';

  @override
  String get thresholdValueOutOfRange => 'Hodnota je mimo rozsahu posuvníka.';

  @override
  String get thresholdValuesOrder =>
      'Zadajte hodnotu aspoň takú vysokú ako predchádzajúci prah.';

  @override
  String get mapSettings => 'Nastavenia mapy';

  @override
  String get operationalThreshold => 'Prevádzková hodnota (V norme)';

  @override
  String get flightSpeed => 'Rýchlosť letu';

  @override
  String get flightSpeedMaxRange => 'Maximálny rozsah slidera';

  @override
  String get moveWidgets => 'Presúvať widgety';

  @override
  String get resetWidgetLayout => 'Obnoviť polohu widgetov';

  @override
  String get speedUnitKmH => 'km/h';

  @override
  String gsSpeedLabel(String value, String unit) {
    return 'GS $value $unit';
  }

  @override
  String get gpsOnly => 'IBA GPS';

  @override
  String get noGps => 'BEZ GPS';

  @override
  String get speedUnitSettings => 'Jednotka rýchlosti';

  @override
  String get windSpeedUnitSettings => 'Jednotka rýchlosti vetra';

  @override
  String get speedUnitMs => 'm/s';

  @override
  String get speedUnitMph => 'mph';

  @override
  String get speedUnitKnots => 'uzly';

  @override
  String get speedUnitKnotsAbbreviation => 'kt';

  @override
  String get courseLineSettings => 'Smerová čiara letu';

  @override
  String get courseLineSegmentsCount => 'Počet segmentov';

  @override
  String get courseLineSegmentDuration => 'Dĺžka segmentu (sekundy)';

  @override
  String get durationSuffix => ' s';

  @override
  String get speedDetailsTitle => 'Detaily rýchlosti';

  @override
  String get iasAvailable => 'IAS dostupná';

  @override
  String get gpsSpeedAvailable => 'GPS rýchlosť dostupná';

  @override
  String get gpsAccuracy => 'Presnosť GPS';

  @override
  String get horizontalAccuracy => 'Horizontálna presnosť';

  @override
  String get verticalAccuracy => 'Vertikálna presnosť';

  @override
  String get satelliteCount => 'Počet satelitov';

  @override
  String get gpsAltitude => 'GPS nadmorská výška';

  @override
  String get valueYes => 'Áno';

  @override
  String get valueNo => 'Nie';

  @override
  String get valueNotAvailable => 'Nedostupné';

  @override
  String get iasShortTitle => 'IAS';

  @override
  String get gsShortTitle => 'GS';

  @override
  String get indicatedAirSpeedShort => 'Indikovaná vzdušná rýchlosť (IAS)';

  @override
  String get groundSpeedShort => 'Rýchlosť voči zemi (GS)';

  @override
  String get speedSource => 'Zdroj rýchlosti';

  @override
  String get activeThreshold => 'Aktívny limit rýchlosti';

  @override
  String get gpsSourceInternal => 'Interné GPS (Telefón)';

  @override
  String get gpsSourceDroneCan => 'DroneCAN (Prijímač)';

  @override
  String get gpsNotificationTitle => 'GPS Služba Stork';

  @override
  String get gpsNotificationText => 'Sledovanie polohy na pozadí';

  @override
  String get locationAccess => 'Prístup k polohe';

  @override
  String get backgroundLocation => 'Poloha na pozadí';

  @override
  String get backgroundLocationAllowAllTheTime => 'Povoliť vždy';

  @override
  String get privacyPolicyTitle => 'Zásady ochrany súkromia';

  @override
  String get privacyPolicyBody =>
      'STORK získava a používa presnú polohu zariadenia na navigáciu a záznam letu v Black Boxe aj na pozadí, keď zamknete displej alebo prepnete do inej aplikácie. Prístup k polohe môžete obmedziť alebo odobrať v nastaveniach Androidu. Môže to prerušiť navigáciu a záznam.\n\nSTORK ukladá trasy letov, profily pilotov a lietadiel, trasy a nastavenia v zariadení. Jednotlivé lety môžete odstrániť v záznamoch letov. Všetky miestne údaje aplikácie odstránite vymazaním jej úložiska v nastaveniach Androidu. Exportované súbory GPX a zdieľané kópie zostanú mimo aplikácie. Odstráňte ich samostatne.\n\nPri pripojení získajú poskytovatelia online služieb vašu IP adresu. Ak GPS nie je dostupné, STORK môže pomocou ipapi.co odhadnúť polohu podľa IP adresy. Letová predpoveď odosiela súradnice službe Open-Meteo. Služby leteckej prevádzky môžu dostať údaje o požadovanej oblasti. Ak pripojíte PureTrack, služba spracuje vaše prihlásenie a požiadavky na údaje o prevádzke.\n\nAk zapnete zdieľanie aktuálnej polohy, STORK odosiela identifikátor lietadla a polohu do siete Open Glider Network (OGN). Iní môžu váš let sledovať a zaznamenať. Prenos cez OGN môže byť nešifrovaný. Ďalšie odosielanie zastavíte vypnutím zdieľania v nastaveniach lietadla.\n\nVymazaním miestnych údajov neodstránite kópie u príjemcov ani poskytovateľov. Platia pre ne ich vlastné pravidlá ochrany a uchovávania údajov. O vymazanie požiadajte priamo ich.\n\nS otázkami o súkromí kontaktujte správcu projektu STORK cez profil https://github.com/jobes. Osobné údaje ani trasy letov nezverejňujte vo verejných hláseniach chýb.';

  @override
  String get locationAccessDisclosure =>
      'STORK získava a používa údaje o polohe zariadenia na navigáciu a záznam letu v Black Boxe aj na pozadí, keď zamknete displej alebo prepnete do inej aplikácie. Black Box ukladá trasy letov v tomto zariadení. Môžete ich exportovať a zdieľať ako súbory GPX. Ak máte zapnutú letovú predpoveď, STORK odosiela súradnice odvodené z polohy službe Open-Meteo, aby získal predpoveď. Ak zapnete zdieľanie aktuálnej polohy, STORK odošle vašu polohu a identifikátor lietadla do siete OGN.';

  @override
  String get locationAccessForegroundInstructions =>
      'Polohu môžete povoliť počas používania STORK. Ak chcete neskôr zmeniť prístup k polohe na pozadí, otvorte Záznamy letov a vyberte Poloha na pozadí.';

  @override
  String locationAccessBackgroundInstructions(String option) {
    return 'V nastaveniach Androidu otvorte Povolenia, potom Poloha a vyberte „$option“. STORK môžete používať aj s polohou povolenou len počas používania aplikácie.';
  }

  @override
  String get locationAccessContinue => 'Pokračovať';

  @override
  String get locationAccessOpenSettings => 'Otvoriť nastavenia Androidu';

  @override
  String get locationAccessSettingsUnavailable =>
      'Nastavenia Androidu sa nepodarilo otvoriť. Povolenia polohy nájdete v nastaveniach Androidu v informáciách o aplikácii STORK.';

  @override
  String get altitude => 'Výška';

  @override
  String get altitudeSourceBaro => 'BARO (DroneCAN)';

  @override
  String get altitudeSourceGpsReceiver => 'GPS (DroneCAN)';

  @override
  String get altitudeSourceGpsPhone => 'GPS (Mobil)';

  @override
  String get altitudeSourceNone => 'Nedostupné';

  @override
  String get altitudeUnitMeters => 'm';

  @override
  String get altitudeUnitSettings => 'Jednotka výšky';

  @override
  String get altitudeUnitMetersMsl => 'm n.m.';

  @override
  String get altitudeUnitFeetMsl => 'ft n.m.';

  @override
  String get altitudeUnitMetersGnd => 'm GND';

  @override
  String get altitudeUnitFeetGnd => 'ft GND';

  @override
  String get heightUnitSettings => 'Jednotka výšky nad zemou (GND)';

  @override
  String get altitudeDetailsTitle => 'Detaily výšky';

  @override
  String get altitudeSource => 'Zdroj výšky';

  @override
  String get autoQnhLabel => 'Automatický výpočet QNH';

  @override
  String get currentQnhLabel => 'Aktuálne QNH';

  @override
  String get autoQnhHelpTooltip =>
      'QNH sa automaticky nastaví pri štarte na zemi a počas letu sa bude upravovať z GPS, nakoľko atmosférický tlak sa mení vplyvom počasia.';

  @override
  String get qnhSetting => 'Nastavenie QNH';

  @override
  String get invalidQnhNumber => 'Neplatné číslo';

  @override
  String qnhOutOfRange(String min, String max) {
    return 'Mimo rozsah ($min - $max)';
  }

  @override
  String get terrainElevation => 'Nadmorská výška terénu';

  @override
  String get terrainUnderPosition => 'Terén pod polohou';

  @override
  String get airport => 'Letisko';

  @override
  String get tune => 'NALADIŤ';

  @override
  String get mainRunway => 'Hlavná dráha';

  @override
  String get airportLoadingDetails => 'Načítavam detaily...';

  @override
  String get airportFailedToLoad => 'Nepodarilo sa načítať detaily letiska.';

  @override
  String airportNameLabel(String name) {
    return 'Názov: $name';
  }

  @override
  String airportIcao(String icao) {
    return 'ICAO: $icao';
  }

  @override
  String get airportElevation => 'Nadmorská výška';

  @override
  String get airportFrequencies => 'Frekvencie';

  @override
  String get airportRunways => 'Dráhy';

  @override
  String get airportPpr => 'PPR';

  @override
  String get airportPrivate => 'Súkromné';

  @override
  String get airportSkydiveActivity => 'Parašutizmus';

  @override
  String get airportWinchOnly => 'Navijak';

  @override
  String airportRunwayDimension(String length, String width, String unit) {
    return '${length}x$width $unit';
  }

  @override
  String get airportSurface => 'Povrch';

  @override
  String get airportTypeLabel => 'Typ';

  @override
  String get airportViewOnOpenAip => 'Zobraziť na openAIP';

  @override
  String get airportTypeAirport => 'Letisko';

  @override
  String get airportTypeGliderSite => 'Bezmotorové letisko';

  @override
  String get airportTypeAirfieldCivil => 'Civilné letisko';

  @override
  String get airportTypeInternationalAirport => 'Medzinárodné letisko';

  @override
  String get airportTypeHeliportMilitary => 'Vojenský heliport';

  @override
  String get airportTypeMilitaryAerodrome => 'Vojenské letisko';

  @override
  String get airportTypeUltralightFlyingSite => 'Plocha pre ultralighty';

  @override
  String get airportTypeHeliportCivil => 'Civilný heliport';

  @override
  String get airportTypeAerodromeClosed => 'Zatvorené letisko';

  @override
  String get airportTypeIfr => 'IFR letisko';

  @override
  String get airportTypeAirfieldWater => 'Vodné letisko';

  @override
  String get airportTypeLandingStrip => 'Pristávacia dráha';

  @override
  String get airportTypeAgriculturalLandingStrip => 'Poľnohospodárska plocha';

  @override
  String get airportTypeAltiport => 'Altiport';

  @override
  String airportTypeUnknown(String type) {
    return 'Neznámy typ ($type)';
  }

  @override
  String get frequencyTypeApproach => 'Priblíženie';

  @override
  String get frequencyTypeApron => 'Apron';

  @override
  String get frequencyTypeArrival => 'Prílet';

  @override
  String get frequencyTypeCenter => 'Center';

  @override
  String get frequencyTypeCtaf => 'CTAF';

  @override
  String get frequencyTypeDelivery => 'Delivery';

  @override
  String get frequencyTypeDeparture => 'Odlet';

  @override
  String get frequencyTypeFis => 'FIS';

  @override
  String get frequencyTypeGliding => 'Plachtenie';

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
  String get frequencyTypeTower => 'Veža';

  @override
  String get frequencyTypeAtis => 'ATIS';

  @override
  String get frequencyTypeRadio => 'Rádio';

  @override
  String get frequencyTypeOther => 'Iné';

  @override
  String get frequencyTypeAirmet => 'AIRMET';

  @override
  String get frequencyTypeAwos => 'AWOS';

  @override
  String get frequencyTypeLights => 'Svetlá';

  @override
  String get frequencyTypeVolmet => 'VOLMET';

  @override
  String frequencyTypeUnknown(String type) {
    return 'Neznáma ($type)';
  }

  @override
  String get surfaceAsphalt => 'Asfalt';

  @override
  String get surfaceConcrete => 'Betón';

  @override
  String get surfaceGrass => 'Tráva';

  @override
  String get surfaceSand => 'Piesok';

  @override
  String get surfaceWater => 'Voda';

  @override
  String get surfaceBituminousTar => 'Bitúmen';

  @override
  String get surfaceBrick => 'Tehla';

  @override
  String get surfaceMacadam => 'Makadam';

  @override
  String get surfaceStone => 'Kameň';

  @override
  String get surfaceCoral => 'Korál';

  @override
  String get surfaceClay => 'Hlina';

  @override
  String get surfaceLaterite => 'Laterit';

  @override
  String get surfaceGravel => 'Štrk';

  @override
  String get surfaceEarth => 'Hlina/Zem';

  @override
  String get surfaceIce => 'Ľad';

  @override
  String get surfaceSnow => 'Sneh';

  @override
  String get surfaceProtectiveLaminate => 'Ochranný laminát';

  @override
  String get surfaceMetal => 'Kov';

  @override
  String get surfaceLandingMat => 'Pristávacia rohož';

  @override
  String get surfaceUnknown => 'Neznámy';

  @override
  String get surfaceWood => 'Drevo';

  @override
  String surfaceUnknownType(String type) {
    return 'Neznámy ($type)';
  }

  @override
  String get airspace => 'Letecký priestor';

  @override
  String get airspacesTitle => 'Letecké priestory';

  @override
  String get airspaceClass => 'Trieda';

  @override
  String get airspaceType => 'Typ';

  @override
  String get airspaceLimits => 'Limity';

  @override
  String get airspaceLimitLower => 'Dolná hranica';

  @override
  String get airspaceLimitUpper => 'Horná hranica';

  @override
  String get airspaceActivity => 'Aktivita';

  @override
  String get airspaceFrequencies => 'Frekvencie';

  @override
  String get airspaceViewOnOpenAip => 'Zobraziť na openAIP';

  @override
  String get airspacesLoadingDetails =>
      'Načítavam detaily leteckých priestorov...';

  @override
  String get airspacesFailedToLoad =>
      'Nepodarilo sa načítať detaily leteckých priestorov.';

  @override
  String get airspacesAtLocation => 'Letecké priestory na tomto mieste';

  @override
  String get airspaceFlagByNotam => 'CEZ NOTAM';

  @override
  String get airspaceFlagOnRequest => 'NA VYŽIADANIE';

  @override
  String get airspaceFlagOnDemand => 'NA POŽIADANIE';

  @override
  String get airspaceClassA => 'Trieda A';

  @override
  String get airspaceClassB => 'Trieda B';

  @override
  String get airspaceClassC => 'Trieda C';

  @override
  String get airspaceClassD => 'Trieda D';

  @override
  String get airspaceClassE => 'Trieda E';

  @override
  String get airspaceClassF => 'Trieda F';

  @override
  String get airspaceClassG => 'Trieda G';

  @override
  String get airspaceClassUnclassified => 'Nezaradené / SUA';

  @override
  String get airspaceClassUnknown => 'Neznáma trieda';

  @override
  String get airspaceTypeOther => 'Iný';

  @override
  String get airspaceTypeRestricted => 'Obmedzený priestor (Restricted)';

  @override
  String get airspaceTypeDanger => 'Nebezpečný priestor (Danger)';

  @override
  String get airspaceTypeProhibited => 'Zakázaný priestor (Prohibited)';

  @override
  String get airspaceTypeCtr => 'Riadený okrsok (CTR)';

  @override
  String get airspaceTypeTmz => 'Zóna s povinným odpovedačom (TMZ)';

  @override
  String get airspaceTypeRmz => 'Zóna s povinným rádiovým spojením (RMZ)';

  @override
  String get airspaceTypeTma => 'Koncová riadená oblasť (TMA)';

  @override
  String get airspaceTypeTra => 'Dočasne vyhradený priestor (TRA)';

  @override
  String get airspaceTypeTsa => 'Dočasne vyčlenený priestor (TSA)';

  @override
  String get airspaceTypeFir => 'Letová informačná oblasť (FIR)';

  @override
  String get airspaceTypeUir => 'Horná informačná oblasť (UIR)';

  @override
  String get airspaceTypeAdiz => 'Identifikačná zóna PVO (ADIZ)';

  @override
  String get airspaceTypeAtz => 'Letisková prevádzková zóna (ATZ)';

  @override
  String get airspaceTypeMatz => 'Vojenská letisková prevádzková zóna (MATZ)';

  @override
  String get airspaceTypeAirway => 'Letová cesta';

  @override
  String get airspaceTypeMtr => 'Vojenská výcviková trať (MTR)';

  @override
  String get airspaceTypeAlert => 'Výstražný priestor (Alert)';

  @override
  String get airspaceTypeWarning => 'Upozorňujúci priestor (Warning)';

  @override
  String get airspaceTypeProtected => 'Chránený priestor';

  @override
  String get airspaceTypeHtz => 'Vrtuľníková prevádzková zóna (HTZ)';

  @override
  String get airspaceTypeGliding => 'Plachtársky sektor';

  @override
  String get airspaceTypeTrp => 'Transpondérový sektor (TRP)';

  @override
  String get airspaceTypeTiz => 'Zóna s informáciami o letovej prevádzke (TIZ)';

  @override
  String get airspaceTypeTia =>
      'Oblasť s informáciami o letovej prevádzke (TIA)';

  @override
  String get airspaceTypeMta => 'Vojenský výcvikový priestor (MTA)';

  @override
  String get airspaceTypeCta => 'Riadená oblasť (CTA)';

  @override
  String get airspaceTypeAcc => 'Sektor ACC';

  @override
  String get airspaceTypeSport => 'Letecká športová/rekreačná aktivita';

  @override
  String get airspaceTypeLowOverflight => 'Obmedzenie letu v nízkych výškach';

  @override
  String get airspaceTypeMrt => 'Vojenská trať (MRT)';

  @override
  String get airspaceTypeTfr => 'Napájacia trať TSA/TRA (TFR)';

  @override
  String get airspaceTypeVfr => 'Sektor VFR';

  @override
  String get airspaceTypeFis => 'Sektor FIS';

  @override
  String get airspaceTypeLta => 'Dolná riadená oblasť (LTA)';

  @override
  String get airspaceTypeUta => 'Horná riadená oblasť (UTA)';

  @override
  String get airspaceTypeMctr => 'Vojenský riadený okrsok (MCTR)';

  @override
  String get airspaceTypeUnknown => 'Neznámy';

  @override
  String get airspaceActivityNone => 'Žiadna';

  @override
  String get airspaceActivityParachuting => 'Parašutizmus';

  @override
  String get airspaceActivityAerobatics => 'Akrobacia';

  @override
  String get airspaceActivityAeroclub => 'Aeroklub / Letecké práce';

  @override
  String get airspaceActivityUlm => 'Plocha pre ULM';

  @override
  String get airspaceActivityGliding => 'Bezmotorové lietanie';

  @override
  String get airspaceActivityUnknown => 'Neznáma';

  @override
  String get airspaceActivityStatusActive => 'Aktívny';

  @override
  String get airspaceActivityStatusInactive => 'Neaktívny';

  @override
  String get airspaceActivityStatusUnknown => 'Aktivita neznáma';

  @override
  String get airspaceActivityTimeWindow => 'Platnosť';

  @override
  String get flightTime => 'Čas letu';

  @override
  String get flightDetailsTitle => 'Detaily letu';

  @override
  String get flightDuration => 'Trvanie letu';

  @override
  String get flightDistance => 'Dĺžka letu';

  @override
  String get flightStartTime => 'Čas začiatku letu';

  @override
  String get navigation => 'Navigácia';

  @override
  String get navigateToPoint => 'Naviguj na bod';

  @override
  String get addPointToNavigation => 'Pridať bod do navigácie';

  @override
  String get aircraftCruiseSpeed => 'Cestovná rýchlosť';

  @override
  String get groundSpeed => 'Rýchlosť voči zemi';

  @override
  String get navigationRequiresLocation => 'Najprv potrebujem aktuálnu polohu.';

  @override
  String get noNavigationPoints =>
      'Žiadne body navigácie. Pridajte body kliknutím na mapu.';

  @override
  String get leg => 'Úsek';

  @override
  String get total => 'Celkovo';

  @override
  String get navigationActive => 'Aktívna';

  @override
  String get navigationStopped => 'Zastavená';

  @override
  String get startNavigation => 'Spustiť';

  @override
  String get stopNavigation => 'Zastaviť';

  @override
  String get clearNavigation => 'Zrušiť navigáciu';

  @override
  String get clearNavigationConfirm =>
      'Naozaj chcete zrušiť navigáciu a vymazať celú trasu?';

  @override
  String get navigationDetailsTitle => 'Detaily navigácie';

  @override
  String get weatherInWindy => 'Počasie vo Windy';

  @override
  String get nearestPoint => 'Najbližší bod';

  @override
  String get destinationPoint => 'Cieľ';

  @override
  String get waypointsList => 'Zoznam bodov';

  @override
  String get placeholderDash => '---';

  @override
  String get minutesAbbrev => 'min';

  @override
  String get etaLabel => 'ETA';

  @override
  String get undo => 'Späť';

  @override
  String get navigationEmptyTitle => 'Trasa zatiaľ nie je';

  @override
  String get navigationEmptyStepMap => 'Otvorte mapu šípkou späť.';

  @override
  String get navigationEmptyStepTap =>
      'Kliknite na letisko, mesto alebo obľúbené miesto.';

  @override
  String get navigationEmptyStepAdd => 'Zvoľte „Pridať bod do navigácie“.';

  @override
  String get navigationEmptyTip => 'Body môžete neskôr preusporiadať.';

  @override
  String get navigationAddFromFavourites => 'Pridať z obľúbených';

  @override
  String get navigationWaitingForLocation => 'Čaká sa na GPS fix…';

  @override
  String get navigationWaitingForLocationHint =>
      'Navigácia sa spustí automaticky, keď bude známa vaša poloha. Ak je to potrebné, povoľte prístup k polohe v systémovom nastavení.';

  @override
  String get navigationNextWaypoint => 'ĎALŠÍ';

  @override
  String get navigationDestination => 'CIEĽ';

  @override
  String get navigationWaypointDetails => 'Detaily bodu';

  @override
  String get navigationRemoveWaypoint => 'Odstrániť bod';

  @override
  String get navigationWaypointActions => 'Akcie bodu';

  @override
  String get navigationRouteActions => 'Akcie trasy';

  @override
  String navigationWaypointRemoved(String name) {
    return 'Bod $name bol odstránený.';
  }

  @override
  String get navigationWaypointRemovalFailed =>
      'Bod sa nepodarilo odstrániť. Skúste to znova.';

  @override
  String routeWeatherWarnings(int count) {
    return 'Upozornenia na počasie na trase ($count)';
  }

  @override
  String get routeWeatherDestinationWind => 'Vietor v cieli';

  @override
  String get departureTimeTitle => 'Čas odletu';

  @override
  String get departureToday => 'Dnes';

  @override
  String get departureNowPreset => 'Teraz';

  @override
  String get departureIn30Min => '+30 min';

  @override
  String get departureIn1Hour => '+1 h';

  @override
  String departureForecastEta(String eta) {
    return 'ETA v cieli: $eta';
  }

  @override
  String get departureOutOfRange =>
      'Vyberte čas v nasledujúcich štyroch dňoch.';

  @override
  String get departureLocalUtcHint =>
      'Odlet je v miestnom čase. Časy trasy sa zobrazujú v UTC.';

  @override
  String get departureSet => 'Nastaviť odlet';

  @override
  String get departureInvalidTime => 'Zadajte čas v tvare HH:mm.';

  @override
  String get departureShiftEarlier => 'Skôr';

  @override
  String get departureShiftLater => 'Neskôr';

  @override
  String get altitudeDefaultOption => 'Predvolená';

  @override
  String get altitudeCustomOption => 'Vlastná';

  @override
  String altitudeAircraftDefault(String value) {
    return 'Predvolená v lietadle $value ft';
  }

  @override
  String get altitudeSetAction => 'Nastaviť výšku';

  @override
  String altitudeChipValue(String value) {
    return '$value ft';
  }

  @override
  String altitudeDefaultChip(String value) {
    return 'Predvolená · $value ft';
  }

  @override
  String altitudeWindPreview(String value) {
    return 'Vietor v ETA: $value';
  }

  @override
  String get altitudeDecrease => 'Znížiť výšku';

  @override
  String get altitudeIncrease => 'Zvýšiť výšku';

  @override
  String get flightRecords => 'Záznamy letov';

  @override
  String get flightRecordsTitle => 'Záznamy letov';

  @override
  String get flightName => 'Názov letu';

  @override
  String get pilotId => 'ID pilota';

  @override
  String get airplaneId => 'ID lietadla';

  @override
  String get editFlight => 'Upraviť let';

  @override
  String get shareGpx => 'Zdieľať GPX';

  @override
  String get downloadGpx => 'Stiahnuť GPX';

  @override
  String get flightRecordsEmpty => 'Nenašli sa žiadne záznamy letov';

  @override
  String get flightDate => 'Dátum';

  @override
  String get startTime => 'Čas štartu';

  @override
  String get endTime => 'Čas pristátia';

  @override
  String get save => 'Uložiť';

  @override
  String get shareError => 'Nepodarilo sa zdieľať GPX súbor';

  @override
  String get shareSuccess => 'GPX súbor bol úspešne zdieľaný';

  @override
  String get maxAltitudeLabel => 'Maximálna dosiahnutá výška';

  @override
  String get totalAscentLabel => 'Nastúpaná výška';

  @override
  String get totalDescentLabel => 'Naklesaná výška';

  @override
  String get avgAltitudeLabel => 'Priemerná výška';

  @override
  String get maxSpeedLabel => 'Maximálna rýchlosť';

  @override
  String get avgSpeedLabel => 'Priemerná rýchlosť';

  @override
  String get flownDistanceLabel => 'Nalietaná vzdialenosť';

  @override
  String get maxDistanceTakeoffLabel => 'Najvzdialenejší bod od vzletu';

  @override
  String get avgRpmLabel => 'Priemerné RPM motora';

  @override
  String get failedToAddNavigationPoint => 'Nepodarilo sa pridať navigačný bod';

  @override
  String get pleaseEnterName => 'Prosím, zadajte názov';

  @override
  String get addToFavorites => 'Pridať do obľúbených';

  @override
  String get favoritesTitle => 'Obľúbené';

  @override
  String get favoritePointTitle => 'Nový obľúbený bod';

  @override
  String get favoriteIconLabel => 'Ikona';

  @override
  String get favoriteNameLabel => 'Názov';

  @override
  String get favoriteNameHint => 'napr. Domáce letisko';

  @override
  String get favoriteDescriptionLabel => 'Popis';

  @override
  String get favoriteDescriptionHint => 'Pridajte popis…';

  @override
  String get favoriteFormattingHelp =>
      'Označte text a použite panel na **tučné** a *kurzívu*, alebo zadajte značky ručne.';

  @override
  String get favoriteFormatBold => 'Tučné';

  @override
  String get favoriteFormatItalic => 'Kurzíva';

  @override
  String get favoriteSaved => 'Obľúbený bod bol uložený';

  @override
  String get favoriteFailedToSave => 'Nepodarilo sa uložiť obľúbený bod';

  @override
  String get favoriteDetailsTitle => 'Obľúbený bod';

  @override
  String get favoriteDescriptionEmpty => 'Bez popisu';

  @override
  String get favoriteEditTitle => 'Upraviť obľúbený bod';

  @override
  String get favoriteFailedToLoad => 'Nepodarilo sa načítať obľúbené body';

  @override
  String get favoritesEmptyTitle => 'Zatiaľ žiadne obľúbené body';

  @override
  String get favoritesEmptyHint => 'Tu môžete spravovať body uložené z mapy.';

  @override
  String get showOnMap => 'Zobraziť na mape';

  @override
  String get favoriteAddedToNavigation => 'Pridané do navigácie';

  @override
  String favoriteDeleteConfirm(String name) {
    return 'Odstrániť obľúbený bod \"$name\"?';
  }

  @override
  String get edit => 'Upraviť';

  @override
  String deleteFlightConfirmation(String name) {
    return 'Naozaj chcete vymazať \"$name\"?';
  }

  @override
  String get noTelemetryRecords =>
      'Pre tento let sa nenašli žiadne záznamy telemetrie.';

  @override
  String get durationHoursSuffix => 'h';

  @override
  String get durationMinutesSuffix => 'm';

  @override
  String get durationSecondsSuffix => 's';

  @override
  String get flightRecordsLoadError => 'Nepodarilo sa načítať záznamy letov';

  @override
  String get dronecanInstruments => 'DroneCAN prístroje';

  @override
  String get dronecanRefresh => 'Obnoviť informácie o uzloch';

  @override
  String get dronecanRefreshNoNodes =>
      'Nie je čo obnoviť, na zbernici nie je žiadny DroneCAN uzol';

  @override
  String dronecanRefreshSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uzlov',
      few: '$count uzly',
      one: '1 uzol',
    );
    return 'Informácie o uzloch obnovené pre $_temp0';
  }

  @override
  String dronecanRefreshPartial(int answered, int requested) {
    return 'Odpovedalo len $answered z $requested uzlov';
  }

  @override
  String get dronecanRefreshFailed =>
      'Nepodarilo sa obnoviť informácie o uzloch';

  @override
  String get dronecanInstrumentsEmpty =>
      'Nenašli sa žiadne DroneCAN zariadenia';

  @override
  String get dronecanInstrumentsDisconnected =>
      'Nie ste pripojení k DroneCAN bráne';

  @override
  String get dronecanInstrumentsLoadError =>
      'Nepodarilo sa načítať DroneCAN zariadenia';

  @override
  String get dronecanNodeId => 'ID uzla';

  @override
  String get dronecanNodeName => 'Názov';

  @override
  String get dronecanUniqueId => 'Jedinečné ID';

  @override
  String get dronecanHealth => 'Stav';

  @override
  String get dronecanMode => 'Režim';

  @override
  String get dronecanUptime => 'Doba behu';

  @override
  String get dronecanLastSeen => 'Naposledy videný';

  @override
  String get dronecanHealthOk => 'OK';

  @override
  String get dronecanHealthWarning => 'Varovanie';

  @override
  String get dronecanHealthError => 'Chyba';

  @override
  String get dronecanHealthCritical => 'Kritický';

  @override
  String get dronecanModeOperational => 'Prevádzkový';

  @override
  String get dronecanModeInitialization => 'Inicializácia';

  @override
  String get dronecanModeMaintenance => 'Údržba';

  @override
  String get dronecanModeSoftwareUpdate => 'Aktualizácia softvéru';

  @override
  String get dronecanModeOffline => 'Offline';

  @override
  String get dronecanNodeDetailsTitle => 'DroneCAN uzol';

  @override
  String get dronecanSoftwareVersion => 'Verzia softvéru';

  @override
  String get dronecanVcsCommit => 'VCS commit';

  @override
  String get dronecanImageCrc => 'CRC obrazu';

  @override
  String get dronecanHardwareVersion => 'Verzia hardvéru';

  @override
  String get dronecanCertificateOfAuthenticity => 'Certifikát autenticity';

  @override
  String get dronecanDetailsUnavailable =>
      'Podrobnosti zatiaľ nie sú dostupné.';

  @override
  String get dronecanVendorStatusCode => 'Kód stavu výrobcu';

  @override
  String get dronecanActionRestart => 'Reštart';

  @override
  String get dronecanActionTransportStats => 'Štatistiky prenosu';

  @override
  String get dronecanActionUpdateFirmware => 'Aktualizovať firmware';

  @override
  String get dronecanActionConfiguration => 'Konfigurácia';

  @override
  String get dronecanRestartConfirmTitle => 'Reštart uzla';

  @override
  String dronecanRestartConfirmMessage(String name, int id) {
    return 'Uzol \"$name\" (ID $id) sa okamžite reštartuje.';
  }

  @override
  String get dronecanRestartConfirmAction => 'Napriek tomu reštartovať';

  @override
  String get dronecanRestartRiskUnavailable =>
      'Uzol na niekoľko sekúnd prestane vysielať dáta a všetko, čo poskytuje, bude nedostupné.';

  @override
  String get dronecanRestartRiskUnsavedConfig =>
      'Neuložená konfigurácia uzla sa stratí.';

  @override
  String get dronecanRestartRiskInFlight =>
      'Nikdy nereštartujte uzol počas letu. Môžete prísť o prístroje, na ktoré sa spoliehate.';

  @override
  String get dronecanRestartRiskOffline =>
      'Ak reštart zlyhá, uzol môže zostať offline až do vypnutia a zapnutia CAN zbernice.';

  @override
  String get dronecanRestartSuccess => 'Príkaz na reštart bol prijatý';

  @override
  String get dronecanRestartRejected => 'Uzol reštart odmietol';

  @override
  String get dronecanRequestFailed =>
      'Požiadavka zlyhala. Skontrolujte DroneCAN spojenie.';

  @override
  String dronecanTransportStatsTitle(int nodeId) {
    return 'Štatistiky prenosu · $nodeId';
  }

  @override
  String get dronecanStatsAutoRefreshHint =>
      'Aktualizuje sa každú sekundu; hodnota v zátvorke je zmena od predchádzajúceho merania.';

  @override
  String get dronecanTransfersTx => 'Prenosy TX';

  @override
  String get dronecanTransfersRx => 'Prenosy RX';

  @override
  String get dronecanTransferErrors => 'Chyby prenosu';

  @override
  String get dronecanCanInterfaces => 'CAN rozhrania';

  @override
  String get dronecanFramesTx => 'Rámce TX';

  @override
  String get dronecanFramesRx => 'Rámce RX';

  @override
  String get dronecanErrors => 'Chyby';

  @override
  String get dronecanNoInterfaceStats =>
      'Uzol neposkytol štatistiky CAN rozhraní.';

  @override
  String dronecanCanInterfaceLabel(int index) {
    return 'Rozhranie $index';
  }

  @override
  String get dronecanFirmwareUpdateTitle => 'Aktualizácia firmvéru';

  @override
  String get dronecanFirmwareUpdateHint =>
      'Vyberte obraz firmvéru pre DroneCAN (.bin). Uzol si ho stiahne po CAN zbernici.';

  @override
  String get dronecanFirmwareUpdateChooseFile => 'Vybrať súbor';

  @override
  String get dronecanFirmwareUpdateChangeFile => 'Zmeniť súbor';

  @override
  String get dronecanFirmwareUpdateNoFile =>
      'Nie je vybraný žiadny súbor firmvéru';

  @override
  String get dronecanFirmwareUpdateUpload => 'Nahrať firmvér';

  @override
  String get dronecanFirmwareUpdatePreparing =>
      'Čakám, kým uzol vyžiada obraz…';

  @override
  String get dronecanFirmwareUpdateUploading => 'Nahrávam firmvér…';

  @override
  String dronecanFirmwareUpdateProgress(
    int percent,
    String transferred,
    String total,
  ) {
    return '$percent % ($transferred z $total)';
  }

  @override
  String get dronecanFirmwareUpdateCompleted =>
      'Firmvér bol nahraný. Uzol overí obraz a reštartuje sa s novou verziou.';

  @override
  String get dronecanFirmwareUpdateFailed => 'Aktualizácia firmvéru zlyhala.';

  @override
  String dronecanFirmwareUpdateRejected(int code) {
    return 'Uzol aktualizáciu odmietol (chyba $code).';
  }

  @override
  String dronecanFirmwareUpdateRejectedWithMessage(String message) {
    return 'Uzol aktualizáciu odmietol: $message';
  }

  @override
  String get dronecanFirmwareUpdateTimeout =>
      'Uzol prestal žiadať dáta firmvéru.';

  @override
  String get dronecanFirmwareUpdateEmptyFile => 'Vybraný súbor je prázdny.';

  @override
  String get dronecanFirmwareUpdateReadFailed =>
      'Vybraný súbor sa nepodarilo prečítať.';

  @override
  String get dronecanFirmwareUpdateNotSupported =>
      'Aktualizácia firmvéru nie je na tejto platforme podporovaná.';

  @override
  String get dronecanFirmwareUpdateRiskInFlight =>
      'Nikdy neaktualizujte firmvér počas letu. Uzol je počas aktualizácie nedostupný.';

  @override
  String get dronecanFirmwareUpdateRiskPower =>
      'Neprerušujte napájanie ani CAN spojenie počas nahrávania, uzol by mohol zostať bez funkčného firmvéru.';

  @override
  String get dronecanFirmwareUpdateRiskDataLoss =>
      'Pri aktualizácii firmvéru sa môžu vymazať súbory v zariadení. Pred aktualizáciou ich zálohujte.';

  @override
  String get dronecanFirmwareUpdateRiskRestart =>
      'Uzol sa reštartuje do bootloadera a následne sa vráti s novým firmvérom.';

  @override
  String get dronecanFirmwareUpdateKeepOpen =>
      'Nechajte tento dialóg otvorený, kým sa nahrávanie nedokončí.';

  @override
  String dronecanNodeIdBadge(int id) {
    return 'ID $id';
  }

  @override
  String get dronecanConfigurationTitle => 'Konfigurácia';

  @override
  String get dronecanConfigurationRefresh => 'Obnoviť';

  @override
  String get dronecanConfigurationStoreAll => 'Uložiť všetko';

  @override
  String get dronecanConfigurationEraseAll => 'Vymazať všetko';

  @override
  String get dronecanConfigurationLoading => 'Načítavam parametre…';

  @override
  String get dronecanConfigurationModifiedHint =>
      'Hodnoty odlišné od predvolenej sú zvýraznené.';

  @override
  String dronecanConfigurationParameterCount(int count) {
    return 'Parametre: $count';
  }

  @override
  String get dronecanConfigurationEmpty => 'Uzol neohlásil žiadne parametre.';

  @override
  String get dronecanConfigurationLoadFailed => 'Načítanie parametrov zlyhalo.';

  @override
  String get dronecanParameterColumnId => 'ID';

  @override
  String get dronecanParameterColumnName => 'Názov';

  @override
  String get dronecanParameterColumnType => 'Typ';

  @override
  String get dronecanParameterColumnValue => 'Hodnota';

  @override
  String get dronecanParameterEditTooltip => 'Upraviť hodnotu';

  @override
  String get dronecanParameterTypeInteger => 'Celé číslo';

  @override
  String get dronecanParameterTypeReal => 'Reálne číslo';

  @override
  String get dronecanParameterTypeBoolean => 'Boolean';

  @override
  String get dronecanParameterTypeString => 'Reťazec';

  @override
  String get dronecanParameterTypeEmpty => 'Prázdne';

  @override
  String get dronecanParameterValueTrue => 'áno';

  @override
  String get dronecanParameterValueFalse => 'nie';

  @override
  String dronecanParameterDefaultValue(String value) {
    return 'predvolené $value';
  }

  @override
  String get dronecanParameterEditTitle => 'Upraviť parameter';

  @override
  String get dronecanParameterTypeLabel => 'Typ';

  @override
  String get dronecanParameterValueLabel => 'Hodnota';

  @override
  String get dronecanParameterMinLabel => 'Min';

  @override
  String get dronecanParameterMaxLabel => 'Max';

  @override
  String get dronecanParameterDefaultLabel => 'Predvolené';

  @override
  String get dronecanParameterInvalidInteger => 'Zadajte celé číslo.';

  @override
  String get dronecanParameterInvalidNumber => 'Zadajte platné číslo.';

  @override
  String dronecanParameterOutOfRange(String min, String max) {
    return 'Hodnota musí byť medzi $min a $max.';
  }

  @override
  String dronecanParameterBelowMin(String min) {
    return 'Hodnota musí byť aspoň $min.';
  }

  @override
  String dronecanParameterAboveMax(String max) {
    return 'Hodnota musí byť najviac $max.';
  }

  @override
  String dronecanParameterStringTooLong(int max) {
    return 'Text je príliš dlhý (max $max znakov).';
  }

  @override
  String dronecanParameterSetSuccess(String name) {
    return 'Parameter $name bol aktualizovaný';
  }

  @override
  String dronecanParameterSetFailed(String name) {
    return 'Parameter $name sa nepodarilo aktualizovať';
  }

  @override
  String get dronecanConfigurationStoreSuccess =>
      'Konfigurácia bola uložená do uzla';

  @override
  String get dronecanConfigurationStoreFailed =>
      'Uloženie konfigurácie zlyhalo';

  @override
  String get dronecanConfigurationEraseConfirmTitle => 'Vymazať konfiguráciu';

  @override
  String dronecanConfigurationEraseConfirmMessage(String name, int id) {
    return 'Všetky parametre uzla \"$name\" (ID $id) sa vrátia na predvolené hodnoty. Neuložené zmeny sa stratia a uzol môže vyžadovať reštart.';
  }

  @override
  String get dronecanConfigurationEraseConfirmAction => 'Vymazať';

  @override
  String get dronecanConfigurationEraseSuccess => 'Konfigurácia bola vymazaná';

  @override
  String get dronecanConfigurationEraseFailed =>
      'Vymazanie konfigurácie zlyhalo';

  @override
  String takeoffsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vzletov',
      few: '$count vzlety',
      one: '1 vzlet',
    );
    return '$_temp0';
  }

  @override
  String get flightNotes => 'Poznámka';

  @override
  String enterPilotPin(String name) {
    return 'Zadajte PIN kód pre pilota \"$name\":';
  }

  @override
  String get pinCode => 'PIN kód';

  @override
  String get incorrectPin => 'Nesprávny PIN kód!';

  @override
  String get confirm => 'Potvrdiť';

  @override
  String get selectPilotTitle => 'Výber pilota';

  @override
  String get deletePilotTitle => 'Vymazať pilota';

  @override
  String deletePilotConfirm(String name) {
    return 'Naozaj chcete vymazať pilota \"$name\"? Táto akcia je nevratná a vymaže všetky jeho nastavenia.';
  }

  @override
  String get deletePilotPinPrompt => 'Zmazanie pilota';

  @override
  String pilotDeletedSnackbar(String name) {
    return 'Pilot \"$name\" bol vymazaný.';
  }

  @override
  String settingsUpdateFailed(String error) {
    return 'Zlyhala aktualizácia nastavení: $error';
  }

  @override
  String get addAircraftTitle => 'Pridať lietadlo';

  @override
  String get aircraftNameLabel => 'Registračná značka / Názov';

  @override
  String get aircraftNameRequired => 'Zadajte názov lietadla!';

  @override
  String get create => 'Vytvoriť';

  @override
  String get switchAircraftTitle => 'Prepnúť lietadlo';

  @override
  String get addNewAircraft => 'Pridať nové lietadlo';

  @override
  String get savedAircraftsSection => 'Uložené lietadlá';

  @override
  String get noAircraftsCreated => 'Zatiaľ nie sú vytvorené žiadne lietadlá.';

  @override
  String get deselectAircraft => 'Odhlásiť lietadlo (Neznáme)';

  @override
  String get errorPrefix => 'Chyba pri načítaní údajov';

  @override
  String get aircraftSettingsTitle => 'Nastavenia lietadla';

  @override
  String get initialFlightHoursLabel => 'Inicializačné letové hodiny';

  @override
  String get hoursExampleHint => 'Napr. 10.5';

  @override
  String get invalidFlightHours => 'Zadajte platné letové hodiny!';

  @override
  String get initialHoursSaved => 'Inicializačné letové hodiny uložené.';

  @override
  String get initialFlightsLabel => 'Inicializačný počet letov';

  @override
  String get flightsExampleHint => 'Napr. 24';

  @override
  String get invalidFlights => 'Zadajte platný počet letov!';

  @override
  String get initialFlightsSaved => 'Inicializačný počet letov uložený.';

  @override
  String get deleteAircraftButton => 'Vymazať lietadlo';

  @override
  String deleteAircraftConfirm(String name) {
    return 'Naozaj chcete vymazať lietadlo \"$name\"?';
  }

  @override
  String aircraftDeletedSnackbar(String name) {
    return 'Lietadlo \"$name\" bolo vymazané.';
  }

  @override
  String get close => 'Zatvoriť';

  @override
  String get addPilotTitle => 'Pridať pilota';

  @override
  String get pilotNameLabel => 'Meno pilota';

  @override
  String get pilotNameRequired => 'Zadajte meno pilota!';

  @override
  String get optionalPinLabel => 'Voliteľný PIN kód (len čísla)';

  @override
  String get switchPilotTitle => 'Prepnúť pilota';

  @override
  String get addNewPilot => 'Pridať nového pilota';

  @override
  String get savedProfilesSection => 'Uložené profily';

  @override
  String get noPilotsCreated => 'Zatiaľ nie sú vytvorení žiadni piloti.';

  @override
  String get protectedByPin => 'Chránený PIN';

  @override
  String get noPin => 'Bez PIN-u';

  @override
  String get profileAndAircraftPageTitle => 'Profil a lietadlo';

  @override
  String get pilotUppercase => 'PILOT';

  @override
  String get aircraftUppercase => 'LIETADLO';

  @override
  String get accessSettingsTitle => 'Prístup k nastaveniam';

  @override
  String get noPilotSelected => 'Žiadny pilot';

  @override
  String get unknown => 'Neznáme';

  @override
  String get notLoggedIn => 'Neprihlásený';

  @override
  String get localProfile => 'Lokálny';

  @override
  String hoursFlown(String hours) {
    return 'Nalietané: $hours';
  }

  @override
  String get noActivePilot => 'Žiadny aktívny pilot';

  @override
  String get noActivePilotInstructions =>
      'Pre zobrazenie letových štatistík a konfiguráciu nastavení si zvoľte aktívneho pilota zo zoznamu vyššie.';

  @override
  String get pilotFlightStats => 'Letové štatistiky pilota';

  @override
  String get aircraftFlightStats => 'Letové štatistiky lietadla';

  @override
  String get today => 'Dnes';

  @override
  String get thisWeek => 'Tento týždeň';

  @override
  String get thisMonth => 'Tento mesiac';

  @override
  String get thisYear => 'Tento rok';

  @override
  String get overall => 'Celkovo';

  @override
  String get statsCalcError => 'Chyba pri výpočte štatistík';

  @override
  String get aircraftStatsCalcError => 'Chyba pri výpočte štatistík lietadla';

  @override
  String get pilotSettingsTitle => 'Nastavenia pilota';

  @override
  String get pinSecurityLabel => 'Zabezpečenie PIN kódom';

  @override
  String get newPinHint => 'Nový PIN (prázdny pre vypnutie)';

  @override
  String get pilotPinUpdatedSnackbar => 'PIN kód pilota bol aktualizovaný.';

  @override
  String get deselectPilot => 'Odhlásiť pilota (Neznáme)';

  @override
  String hoursMinutesFormat(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get hoursMinutesFallback => '---h --m';

  @override
  String get errorLoadingSettings => 'Chyba pri načítaní nastavení';

  @override
  String get tempUnitCelsius => 'Celsius';

  @override
  String get tempUnitKelvin => 'Kelvin';

  @override
  String get tempUnitFahrenheit => 'Fahrenheit';

  @override
  String get temperatureUnitSettings => 'Jednotka teploty';

  @override
  String get pressureUnitSettings => 'Jednotka tlaku';

  @override
  String get oilTemperature => 'Teplota oleja';

  @override
  String get oilTemperatureShort => 'Tep. ol.';

  @override
  String get oilTemperatureSettings => 'Teplota oleja';

  @override
  String get oilTempMaxRange => 'Maximálny rozsah teploty oleja';

  @override
  String get oilPressure => 'Tlak oleja';

  @override
  String get oilPressureShort => 'Tlak ol.';

  @override
  String get oilPressureSettings => 'Tlak oleja';

  @override
  String get oilPressureMaxRange => 'Maximálny rozsah tlaku oleja';

  @override
  String get cylinderHeadTemperatureShort => 'CHT';

  @override
  String get chtTemperature => 'Teplota hlavy valcov (CHT)';

  @override
  String get chtTemperatureSettings => 'Teplota hlavy valcov (CHT)';

  @override
  String get chtMaxRange => 'Maximálny rozsah teploty CHT';

  @override
  String get egtTemperature => 'Teplota výfukových plynov';

  @override
  String get egtTemperatureShort => 'EGT';

  @override
  String get egtTemperatureSettings => 'Teplota výfukových plynov';

  @override
  String get egtMaxRange => 'Maximálny rozsah teploty výfukových plynov';

  @override
  String get fuelTankStatus => 'Palivo';

  @override
  String get fuelTankStatusShort => 'Palivo';

  @override
  String get fuelTankStatusSettings => 'Palivová nádrž';

  @override
  String get engineRpm => 'Otáčky motora (RPM)';

  @override
  String get engineRpmShort => 'RPM';

  @override
  String get rpmThresholds => 'Prahové hodnoty otáčok motora';

  @override
  String get rpmMaxRange => 'Maximálny rozsah posuvníka otáčok';

  @override
  String vhfRadioTitle(int instance) {
    return 'Rádio COM$instance';
  }

  @override
  String get vhfRadioActive => 'AKTÍVNA';

  @override
  String get vhfRadioStandby => 'STANDBY';

  @override
  String get vhfRadioNoName => 'Bez názvu';

  @override
  String get vhfRadioSwapTooltip => 'Prehodiť frekvencie';

  @override
  String get vhfRadioNearbyFrequencies => 'Blízke frekvencie';

  @override
  String get vhfRadioAdvancedManual => 'Rozšírené / Manuálne';

  @override
  String get vhfRadioNearbyAirports => 'Blízke letiská';

  @override
  String get vhfRadioNoAirportsNearby => 'V okolí nie sú žiadne letiská';

  @override
  String get vhfRadioFavourites => 'Obľúbené';

  @override
  String get vhfRadioManage => 'Spravovať';

  @override
  String get vhfRadioNoFavoriteFrequencies => 'Žiadne obľúbené frekvencie';

  @override
  String get vhfRadioAirspaces => 'Letecké priestory';

  @override
  String get vhfRadioNoAirspacesNearby =>
      'V okolí nie sú žiadne letecké priestory';

  @override
  String get vhfRadioInside => 'vo vnútri';

  @override
  String get vhfRadioBackToList => 'Späť na zoznam';

  @override
  String get vhfRadioActiveFreqLabel => 'Aktívna frekvencia (MHz)';

  @override
  String get vhfRadioActiveNameLabel => 'Názov aktívnej stanice';

  @override
  String get vhfRadioApply => 'Použiť';

  @override
  String get vhfRadioStandbyFreqLabel => 'Standby frekvencia (MHz)';

  @override
  String get vhfRadioStandbyNameLabel => 'Názov standby stanice';

  @override
  String get vhfRadioDualWatch => 'Dual Watch';

  @override
  String get vhfRadioHideAudio => 'Skryť audio nastavenia';

  @override
  String get vhfRadioShowAudio => 'Zobraziť audio nastavenia';

  @override
  String get vhfRadioVolume => 'Hlasitosť';

  @override
  String get vhfRadioSquelch => 'Squelch';

  @override
  String get vhfRadioVox => 'VOX citlivosť';

  @override
  String get vhfRadioIntercom => 'Hlasitosť interkomu';

  @override
  String get vhfRadioMicrophonesGain => 'Mikrofóny (zisk)';

  @override
  String vhfRadioMicrophoneN(int n) {
    return 'Mikrofón $n';
  }

  @override
  String get vhfRadioSaveChange => 'Uložiť zmenu';

  @override
  String get vhfRadioErrorActiveFreq =>
      'Aktívna frekvencia musí byť platná letecká frekvencia (118.000 – 136.995 MHz).';

  @override
  String get vhfRadioErrorStandbyFreq =>
      'Standby frekvencia musí byť platná letecká frekvencia (118.000 – 136.995 MHz).';

  @override
  String vhfRadioErrorTimeout(String action) {
    return 'DroneCAN neodpovedal na požiadavku $action (timeout 1 s).';
  }

  @override
  String vhfRadioErrorGeneric(String action, String error) {
    return 'Zlyhalo $action: $error';
  }

  @override
  String vhfRadioErrorFlip(String error) {
    return 'Prehodenie zlyhalo: $error';
  }

  @override
  String vhfRadioErrorInvalidFreq(String freq) {
    return 'Frekvencia $freq MHz nie je platná.';
  }

  @override
  String vhfRadioDronecanError(int status) {
    return 'Chyba DroneCAN požiadavky (status: $status)';
  }

  @override
  String get vhfRadioFreqOutOfBand =>
      'Frekvencia je mimo leteckého pásma (118.000 – 136.995 MHz).';

  @override
  String get manageFavoritesTitle => 'Spravovať obľúbené';

  @override
  String get manageFavoritesAddNew => 'Pridať novú frekvenciu';

  @override
  String get manageFavoritesFreqLabel => 'Frekvencia (MHz)';

  @override
  String get manageFavoritesFreqHint => '118.000';

  @override
  String get manageFavoritesNameLabel => 'Názov stanice';

  @override
  String get manageFavoritesNameHint => 'FIR Bratislava';

  @override
  String get manageFavoritesAddToList => 'Pridať do zoznamu';

  @override
  String get manageFavoritesListTitle =>
      'Zoznam obľúbených (potiahnutím zmeňte poradie)';

  @override
  String get manageFavoritesEmpty => 'Zoznam je prázdny.';

  @override
  String get manageFavoritesInvalidFreq =>
      'Neplatná letecká frekvencia (118.000 - 136.975 MHz).';

  @override
  String get manageFavoritesNameRequired => 'Názov nesmie byť prázdny.';

  @override
  String manageFavoritesLoadError(String error) {
    return 'Chyba pri načítaní obľúbených: $error';
  }

  @override
  String get radioNotConnected => 'Rádio nie je pripojené';

  @override
  String get radioSetAsActive => 'Nastaviť ako AKTÍVNU';

  @override
  String get radioSetAsStandby => 'Nastaviť ako STANDBY';

  @override
  String radioSetFreqError(String error) {
    return 'Chyba nastavenia frekvencie: $error';
  }

  @override
  String get varioTitle => 'Vario';

  @override
  String get varioDetailsTitle => 'Detaily varia';

  @override
  String get varioUnitMs => 'm/s';

  @override
  String get varioSourceBaro => 'BARO (Tlak)';

  @override
  String get varioSourceGps => 'GPS';

  @override
  String get varioSourceNone => 'N/A';

  @override
  String get varioCurrentValue => 'Vertikálna rýchlosť';

  @override
  String get varioSourceLabel => 'Zdroj';

  @override
  String get varioAirPressure => 'Tlak vzduchu';

  @override
  String get varioQnhUsed => 'Použité QNH';

  @override
  String get varioLastUpdate => 'Posledná aktualizácia';

  @override
  String get ognSettingsSection => 'Nastavenia OGN';

  @override
  String get sendLivePosition => 'Odosielať polohu live';

  @override
  String get sendLivePositionDesc =>
      'Odosielanie live sledovania polohy na OGN servery';

  @override
  String get ognDeviceIdLabel => 'Zadajte svoje OGN ID';

  @override
  String get ognDeviceIdHint => 'Napr. ICA74F';

  @override
  String get ognGuideTitle => 'Ako získať OGN ID:';

  @override
  String get ognGuideStep1 =>
      '1. Navštívte bezplatnú databázu ddb.glidernet.org.';

  @override
  String get ognGuideStep2 =>
      '2. Zaregistrujte svoje lietadlo (zvoľte typ zariadenia: OGN Tracker / Lyntia / Škola, alebo priraďte k vášmu FLARM/ICAO kódu).';

  @override
  String get ognGuideStep3 =>
      '3. Systém vám vygeneruje unikátne 6-miestne ID prístroja (napr. ICA74F), ktoré zadáte do tejto aplikácie. Od tejto chvíle vás uvidia ostatní piloti aj záchranné zložky.';

  @override
  String get trafficTitle => 'Letecká doprava';

  @override
  String get aircraftCountLabel => 'Počet lietadiel';

  @override
  String get callsignRegistrationLabel => 'Identifikácia / Imatrikulácia';

  @override
  String get absoluteAltitudeLabel => 'Absolútna výška (AMSL)';

  @override
  String get relativeAltitudeLabel => 'Relatívna výška';

  @override
  String get groundSpeedLabel => 'Rýchlosť voči zemi';

  @override
  String get verticalSpeedLabel => 'Vario / Stúpanie / Klesanie';

  @override
  String get distanceFromUsLabel => 'Vzdialenosť od našej polohy';

  @override
  String get gliderType => 'Vetroň';

  @override
  String get towPlaneType => 'Vlečné lietadlo';

  @override
  String get helicopterType => 'Vrtuľník';

  @override
  String get skydiverType => 'Parašutista';

  @override
  String get dropPlaneType => 'Výsadkové lietadlo';

  @override
  String get hangGliderType => 'Závesný klzák';

  @override
  String get paragliderType => 'Paraglajder';

  @override
  String get poweredAircraftType => 'Motorové lietadlo';

  @override
  String get jetType => 'Prúdové lietadlo';

  @override
  String get balloonType => 'Balón';

  @override
  String get airshipType => 'Vzducholoď';

  @override
  String get uavType => 'Dron';

  @override
  String get ultralightType => 'Ultralight';

  @override
  String get gaType => 'GA';

  @override
  String get otherType => 'Iné';

  @override
  String get aircraftTypeLabel => 'Typ lietadla';

  @override
  String get invalidOgnId => 'Neplatné OGN ID. Musí mať presne 6 znakov.';

  @override
  String get anonymousAircraft => 'Anonymné lietadlo';

  @override
  String get anonymousTrafficDesc =>
      'Toto lietadlo má vypnuté verejné sledovanie. Telemetrické údaje sú viditeľné z bezpečnostných dôvodov, no identifikácia je anonymná.';

  @override
  String get lastSeenLabel => 'Posledná aktivita';

  @override
  String get trafficSettings => 'Nastavenia premávky';

  @override
  String get enableHorizontalDistanceFilter =>
      'Filtrovať podľa horizontálnej vzdialenosti';

  @override
  String get trafficMaxHorizontalDistance => 'Max. horizontálna vzdialenosť';

  @override
  String get enableVerticalDistanceFilter =>
      'Filtrovať podľa vertikálnej vzdialenosti';

  @override
  String get trafficMaxVerticalDistance => 'Max. vertikálna vzdialenosť';

  @override
  String get trafficNoDataAvailable =>
      'Žiadne dáta o letovej prevádzke nie sú k dispozícii.';

  @override
  String trafficMaxHorizontalDistanceSummary(String km) {
    return '$km km';
  }

  @override
  String get enableCas => 'Anti-kolízny systém (CAS)';

  @override
  String get casEnabledDesc =>
      'Predikuje 3D trajektórie a varuje pred hroziacimi kolíziami';

  @override
  String get casLookaheadTime => 'Čas predikcie (Lookahead)';

  @override
  String get casHorizontalThreshold => 'Horizontálna výstražná vzdialenosť';

  @override
  String get casVerticalThreshold => 'Vertikálna výstražná vzdialenosť';

  @override
  String get sameAltLabel => 'ROVNAKÁ VÝŠKA';

  @override
  String aboveAltLabel(String alt) {
    return '+$alt NAD';
  }

  @override
  String belowAltLabel(String alt) {
    return '-$alt POD';
  }

  @override
  String get collisionWarningLabel => 'KOLÍZIA';

  @override
  String get collisionMinSeparation => 'Najmenší odstup';

  @override
  String get collisionTimeToClosest => 'Čas do priblíženia';

  @override
  String get collisionAltitudeDifference => 'Rozdiel výšky teraz';

  @override
  String get pureTrackTitle => 'PureTrack Účet';

  @override
  String get pureTrackDescription =>
      'Sekundárny zdroj letových telemetrických dát';

  @override
  String get pureTrackUsername => 'Meno / Email';

  @override
  String get pureTrackPassword => 'Heslo';

  @override
  String get pureTrackLogin => 'Prihlásiť sa';

  @override
  String get pureTrackLogout => 'Odhlásiť sa';

  @override
  String get pureTrackStatusConnected => 'Pripojené';

  @override
  String get pureTrackStatusDisconnected => 'Odpojené';

  @override
  String get pureTrackStatusAuthenticating => 'Prihlasujem...';

  @override
  String get pureTrackStatusTokenInvalid =>
      'Relácia vypršala (Vyžaduje sa prihlásenie)';

  @override
  String get pureTrackStatusError => 'Chyba prihlásenia';

  @override
  String get pureTrackSessionExpiredBanner =>
      'PureTrack relácia vypršala. Kliknite pre opätovné prihlásenie.';

  @override
  String get trafficSourceLabel => 'Zdroj dát';

  @override
  String get trafficSourceOgn => 'OGN';

  @override
  String get trafficSourcePureTrack => 'PureTrack';

  @override
  String get trafficSourceGdl90 => 'GDL90';

  @override
  String get gdl90SettingsTitle => 'GDL90 / SafeSky Prijímač';

  @override
  String get gdl90EnableTitle => 'Povoliť GDL90 prijímač';

  @override
  String get gdl90EnableDesc =>
      'Prijímať lokálnu letovú prevádzku cez UDP (SafeSky, Stratux, SkyEcho 2, atď.)';

  @override
  String get gdl90BindIpTitle => 'IP Adresa prijímača';

  @override
  String get gdl90PortTitle => 'UDP Port';

  @override
  String get gdl90TargetExpiryTitle => 'Čas vypršania platnosti cieľa';

  @override
  String get gdl90StatusTitle => 'Stav prijímača';

  @override
  String get gdl90StatusActive => 'Aktívny';

  @override
  String get gdl90StatusInactive => 'Neaktívny (Bez signálu)';

  @override
  String get ognEnableTitle => 'Povoliť OGN';

  @override
  String get ognEnableDesc =>
      'Prijímať a odosielať letovú prevádzku cez Open Glider Network';

  @override
  String get pureTrackEnableTitle => 'Povoliť PureTrack';

  @override
  String get pureTrackEnableDesc => 'Prijímať letovú prevádzku cez PureTrack';

  @override
  String get hideAircraft => 'Skryť';

  @override
  String get hiddenAircraftSection => 'Skryté lietadlá';

  @override
  String get noHiddenAircraft => 'Žiadne skryté lietadlá.';

  @override
  String hiddenAircraftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skrytých lietadiel',
      few: '$count skryté lietadlá',
      one: '1 skryté lietadlo',
    );
    return '$_temp0';
  }

  @override
  String get unhideAircraft => 'Zobraziť znova';

  @override
  String get clearAllHiddenAircraft => 'Vymazať všetky skryté';

  @override
  String get settingsMapAppearance => 'Vzhľad mapy';

  @override
  String get settingsMapZoom => 'Priblíženie a náklon mapy';

  @override
  String get settingsMapWeather => 'Počasie';

  @override
  String get settingsWidgetSettings => 'Nastavenie widgetov';

  @override
  String get settingsWidgetLayout => 'Rozloženie widgetov';

  @override
  String get settingsResetLayoutConfirm =>
      'Obnoviť uložené pozície widgetov v aktuálnom rozložení? Táto zmena sa nedá vrátiť.';

  @override
  String get settingsConnection => 'Pripojenie brány';

  @override
  String get settingsFlightMeasurements => 'Jednotky a merania';

  @override
  String get settingsFlightLimits => 'Letové a motorové limity';

  @override
  String get settingsTrafficFilters => 'Filtre premávky';

  @override
  String get settingsCollisionAvoidance => 'Prevencia kolízií';

  @override
  String get settingsTrafficSources => 'Zdroje údajov o premávke';

  @override
  String get radarPlay => 'Prehrať vývoj zrážok';

  @override
  String get radarPreparing => 'Načítava sa vývoj zrážok…';

  @override
  String radarPlaybackTime(String time) {
    return 'Staršia snímka · $time UTC';
  }

  @override
  String radarLatestTime(String time) {
    return 'Najnovšia snímka · $time UTC';
  }

  @override
  String get radarUnavailable => 'Radar zrážok je nedostupný';

  @override
  String get mapAlertRadarBody =>
      'Radarová vrstva je skrytá, pretože sa nepodarilo načítať aktuálne údaje o zrážkach.';

  @override
  String get radarHistoryUnavailable => 'História zrážok je nedostupná';

  @override
  String get mapAlertRadarHistoryBody =>
      'Históriu zrážok sa nepodarilo prehrať. Na mape zostáva najnovšia radarová snímka.';

  @override
  String get radarAttribution => 'Zdroj radarových dát: RainViewer';

  @override
  String get menuFlightAndMap => 'Let a mapa';

  @override
  String get menuRoute => 'Trasa';

  @override
  String get menuNoActiveRoute => 'Bez aktívnej trasy';

  @override
  String menuActiveRoute(String destination) {
    return 'Aktívna · $destination';
  }

  @override
  String get menuFavoritePlaces => 'Obľúbené miesta';

  @override
  String get menuDone => 'Hotovo';

  @override
  String get menuOfflineDownloading => 'Sťahujú sa mapy';

  @override
  String menuOfflineDownloaded(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Stiahnuté $dateString';
  }

  @override
  String get menuMap => 'Mapa';

  @override
  String get menuMapSummary =>
      'Vzhľad, priblíženie, počasie a rozloženie widgetov';

  @override
  String get menuUnitsAndLimits => 'Jednotky a limity';

  @override
  String menuUnitsSummary(String speed, String altitude) {
    return '$speed · $altitude · limity lietadla';
  }

  @override
  String get menuTrafficAndAlerts => 'Doprava a výstrahy';

  @override
  String get menuCollisionAlertsOn => 'Kolízne výstrahy zapnuté';

  @override
  String get menuCollisionAlertsOff => 'Kolízne výstrahy vypnuté';

  @override
  String get menuInstrumentsAndConnection => 'Prístroje a pripojenie';

  @override
  String get menuGatewayConnected => 'Brána pripojená';

  @override
  String get menuGatewayDisconnected => 'Brána odpojená';

  @override
  String get menuSearchingGateways => 'Vyhľadávajú sa brány…';

  @override
  String get menuFindGateways => 'Vyhľadať znova';

  @override
  String get mapAlertStatusTooltip => 'Stav systémov';

  @override
  String mapAlertSince(String time) {
    return 'Aktívne od $time';
  }

  @override
  String get mapAlertAllGoodTitle => 'Stav systémov';

  @override
  String get mapAlertAllGoodBody => 'Všetky sledované systémy fungujú správne.';

  @override
  String get mapAlertMapStyleTitle => 'Mapu sa nepodarilo načítať';

  @override
  String get mapAlertMapStyleBody =>
      'Mapu sa nepodarilo zobraziť. Skús mapu zavrieť a znova otvoriť.';

  @override
  String get mapAlertGpsPermissionTitle => 'Chýba povolenie na polohu';

  @override
  String get mapAlertGpsPermissionBody =>
      'Stork nemá povolenie používať polohu zariadenia. Povoľ prístup k polohe v nastaveniach telefónu.';

  @override
  String get mapAlertLocationServicesTitle => 'Polohové služby sú vypnuté';

  @override
  String get mapAlertLocationServicesBody =>
      'Zapni polohové služby v zariadení, aby Stork mohol zobraziť tvoju polohu.';

  @override
  String get mapAlertGpsStreamTitle => 'GPS prestalo odpovedať';

  @override
  String get mapAlertGpsStreamBody =>
      'Zariadenie prestalo posielať aktualizácie polohy. Stork sa ich pokúsi automaticky obnoviť.';

  @override
  String get mapAlertGpsLostTitle => 'GPS signál sa stratil';

  @override
  String get mapAlertGpsLostBody =>
      'Poloha lietadla na mape už nemusí byť aktuálna. Pokračuj v navigácii vizuálne a skús obnoviť GPS signál.';

  @override
  String get mapAlertGpsNoFixTitle => 'Čakám na GPS';

  @override
  String get mapAlertGpsNoFixBody =>
      'Stork zatiaľ nemá polohu z GPS. Uisti sa, že máš voľný výhľad na oblohu a že je GPS zapnutá.';

  @override
  String get mapAlertDroneCanGpsTitle => 'Používa sa záložná GPS';

  @override
  String get mapAlertDroneCanGpsBody =>
      'GPS lietadla prestala posielať údaje. Stork prešiel na GPS telefónu, ktorá môže byť menej presná.';

  @override
  String get mapAlertTelemetryLinkTitle => 'Spojenie s lietadlom sa stratilo';

  @override
  String get mapAlertTelemetryLinkBody =>
      'Stork nemá spojenie s telemetriou lietadla. Rýchlosť, výška a údaje o motore môžu byť zastarané.';

  @override
  String get mapAlertTelemetryStaleTitle => 'Telemetria sa neaktualizuje';

  @override
  String get mapAlertTelemetryStaleBody =>
      'Spojenie je nadviazané, ale neprichádzajú nové údaje. Hodnoty na obrazovke môžu byť zamrznuté.';

  @override
  String get mapAlertAltitudeUnavailableTitle => 'Výška nie je dostupná';

  @override
  String get mapAlertAltitudeUnavailableBody =>
      'Stork nemá údaj o výške. Výstrahy terénu a zrážok môžu byť obmedzené.';

  @override
  String get mapAlertTrafficOfflineTitle => 'Dopravné dáta nie sú dostupné';

  @override
  String get mapAlertTrafficOfflineBody =>
      'Stork neprijíma údaje o okolitej doprave, preto nie sú aktívne výstrahy zrážok. Skontroluj internet alebo prijímač.';

  @override
  String get mapAlertInternetTitle => 'Bez internetového pripojenia';

  @override
  String get mapAlertInternetBody =>
      'Mapové detaily a aktuálne priestory sa nemusia aktualizovať.';

  @override
  String get mapAlertAirspaceTitle => 'Dáta o priestoroch nie sú dostupné';

  @override
  String get mapAlertAirspaceBody =>
      'Aktuálnu aktivitu vzdušných priestorov sa nepodarilo stiahnuť. Zvýraznenie aktívnych priestorov môže chýbať.';

  @override
  String get mapAlertTerrainTitle => 'Terénne dáta nie sú dostupné';

  @override
  String get mapAlertTerrainBody =>
      'Stork nemá výšku terénu. Výška nad terénom a terénne výstrahy nemusia fungovať.';

  @override
  String get mapAlertOfflineMapsTitle => 'Offline mapa nie je pripravená';

  @override
  String get mapAlertOfflineMapsBody =>
      'Offline mapu sa nepodarilo stiahnuť. Bez internetu nemusí byť mapa dostupná.';

  @override
  String get mapAlertAltitudeSourceTitle => 'Zmenil sa zdroj výšky';

  @override
  String get mapAlertAltitudeSourceBody =>
      'Zdroj výšky sa zmenil. Hodnota sa môže mierne líšiť od predošlej.';

  @override
  String get mapAlertCollisionTitle => 'Výstraha pred zrážkou';

  @override
  String get mapAlertCollisionBody =>
      'Stork zistil možné nebezpečenstvo zrážky s okolitou premávkou. Podrobnosti o hrozbe sú v upozornení na mape.';

  @override
  String mapAlertEngineOverheat(String instrument) {
    return 'Prehrievanie motora · $instrument';
  }

  @override
  String mapAlertInstrumentLow(String instrument) {
    return '$instrument · Nízka hodnota';
  }

  @override
  String mapAlertInstrumentHigh(String instrument) {
    return '$instrument · Vysoká hodnota';
  }

  @override
  String mapAlertInstrumentUnavailable(String instrument) {
    return '$instrument · Bez údajov';
  }

  @override
  String get mapAlertInstrumentUnavailableBody =>
      'Prístroj momentálne nedostáva údaj.';

  @override
  String get mapAlertInstrumentLowWarningBody =>
      'Hodnota dosiahla nastavenú dolnú hranicu varovania.';

  @override
  String get mapAlertInstrumentHighWarningBody =>
      'Hodnota dosiahla nastavenú hornú hranicu varovania.';

  @override
  String get mapAlertInstrumentLowErrorBody =>
      'Hodnota je na nastavenej dolnej kritickej hranici alebo pod ňou.';

  @override
  String get mapAlertInstrumentHighErrorBody =>
      'Hodnota je na nastavenej hornej kritickej hranici alebo nad ňou.';

  @override
  String mapAlertInstrumentCylinder(int number) {
    return 'Valec $number';
  }

  @override
  String get mapAlertRadioLabel => 'Rádio';

  @override
  String get mapAlertRadioFault => 'Porucha rádia';

  @override
  String get mapAlertRadioFaultBody => 'Rádio hlási poruchu.';

  @override
  String mapAlertActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aktívnych výstrah',
      few: '$count aktívne výstrahy',
      one: '1 aktívna výstraha',
    );
    return '$_temp0';
  }

  @override
  String mapAlertMeasured(String value) {
    return 'Namerané $value';
  }

  @override
  String mapAlertCriticalLimit(String value) {
    return 'Kritický limit $value';
  }

  @override
  String mapAlertWarningLimit(String value) {
    return 'Hranica varovania $value';
  }

  @override
  String get mapAlertHistoryTitle => 'História výstrah';

  @override
  String mapAlertHistoryPeak(String value) {
    return 'Extrémna hodnota $value';
  }

  @override
  String mapAlertHistoryTiming(String start, String end, String duration) {
    return '$start – $end · Trvanie $duration';
  }

  @override
  String get mapAlertTemperatureSteady => 'Teplota stabilná za 30 s';

  @override
  String mapAlertTemperatureRising(String amount) {
    return 'Teplota stúpa · +$amount za 30 s';
  }

  @override
  String mapAlertTemperatureFalling(String amount) {
    return 'Teplota klesá · −$amount za 30 s';
  }

  @override
  String get flightNoRecordedAlerts =>
      'V tomto lete nie sú zaznamenané výstrahy.';

  @override
  String flightAlertNoRecordedEnd(String start) {
    return '$start · Koniec nezaznamenaný';
  }

  @override
  String get solarClockTitle => 'Čas a slnko';

  @override
  String get clockUtc => 'UTC';

  @override
  String get clockLocalTime => 'Miestny čas';

  @override
  String clockLocalTimeWithOffset(String offset) {
    return 'Miestny čas · UTC$offset';
  }

  @override
  String get clockCivilDawn => 'Začiatok občianskeho svitania';

  @override
  String get clockCivilDawnAbbrev => 'BMCT';

  @override
  String get clockSunrise => 'Východ slnka';

  @override
  String get clockSunset => 'Západ slnka';

  @override
  String get clockCivilDusk => 'Koniec občianskeho súmraku';

  @override
  String get clockCivilDuskAbbrev => 'EECT';

  @override
  String clockDayLength(String duration) {
    return 'Dĺžka dňa: $duration';
  }

  @override
  String get clockDayLengthUnavailable => 'nedostupná';

  @override
  String get settingsShowUtcClock => 'Zobraziť hodiny UTC';

  @override
  String get settingsSunsetWarningMinutes => 'Výstraha pred západom (min)';

  @override
  String get clockUntilDawn => 'Do začiatku občianskeho svitania';

  @override
  String get clockUntilDusk => 'Do konca občianskeho súmraku';

  @override
  String get clockUntilTomorrowDawn =>
      'Do začiatku občianskeho svitania zajtra';

  @override
  String get clockUntilTomorrowDusk => 'Do konca občianskeho súmraku zajtra';

  @override
  String clockCountdownHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get notamsTitle => 'NOTAMy';

  @override
  String get notamDetails => 'Detaily NOTAMu';

  @override
  String get notamStart => 'Začiatok platnosti';

  @override
  String get notamEnd => 'Koniec platnosti';

  @override
  String get notamFir => 'FIR';

  @override
  String get notamLimits => 'Vertikálne limity';

  @override
  String get hideNotam => 'Skryť';

  @override
  String get notamSchedule => 'Rozvrh (UTC)';

  @override
  String get notamRaw => 'Pôvodná správa ICAO';

  @override
  String get notamSource => 'Údaje z notams.online';

  @override
  String get notamMessage => 'Správa NOTAM';

  @override
  String get notamMapArea =>
      'Kruh na mape zobrazuje približnú oblasť podľa riadka Q.';

  @override
  String get notamUnavailableTitle => 'Údaje NOTAM sú nedostupné';

  @override
  String get notamUnavailableBody =>
      'Storku sa nepodarilo načítať všetky údaje NOTAM pre túto oblasť alebo trasu.';

  @override
  String get notamRefresh => 'Obnoviť NOTAM';

  @override
  String notamOldestUpdate(String date, String time) {
    return 'Najstaršia aktualizácia NOTAM $date o $time';
  }

  @override
  String notamFailedLocations(String codes) {
    return 'Sťahovanie zlyhalo pre $codes.';
  }

  @override
  String notamPartialLocations(String codes) {
    return 'Niektoré záznamy sa nepodarilo spracovať pre $codes.';
  }

  @override
  String get notamRefreshing =>
      'NOTAM sa načítavajú. Výsledky sú zatiaľ neúplné.';

  @override
  String get mapSearch => 'Hľadať na mape';

  @override
  String get mapSearchHint => 'Letisko, obľúbené miesto alebo obec';

  @override
  String get mapSearchClear => 'Vymazať vyhľadávanie';

  @override
  String get mapSearchAirports => 'Letiská';

  @override
  String get mapSearchMunicipalities => 'Obce';

  @override
  String get mapSearchLoadingLocal => 'Načítavam letiská a obľúbené miesta…';

  @override
  String get mapSearchLocalFailed =>
      'Niektoré letiská alebo obľúbené miesta sa nepodarilo načítať.';

  @override
  String get mapSearchLoadingMunicipalities => 'Hľadám obce…';

  @override
  String get mapSearchNoMunicipalities => 'Žiadne obce sa nenašli.';

  @override
  String get mapSearchMunicipalitiesFailed => 'Obce sa nepodarilo načítať.';

  @override
  String get flightWeather => 'Predpoveď letu';

  @override
  String get flightWeatherSettingsDescription =>
      'Počasie na mape, korekcia ETA podľa vetra a výstrahy.';

  @override
  String get weatherAttribution => 'Údaje o počasí od Open-Meteo.com';

  @override
  String get weatherDefaultAltitude => 'Predvolená výška pre počasie';

  @override
  String get weatherAltitudeHelp =>
      'Používa sa pri predpovedi vetra a teploty pri lietadle a v bodoch trasy s predvolenou výškou.';

  @override
  String get weatherAltitudeFt => 'ft AMSL';

  @override
  String get weatherAutomaticMode => 'Automaticky';

  @override
  String get weatherAutomaticHeight => '1 000 ft AGL';

  @override
  String get weatherAutomaticAltitude => 'Automaticky (1 000 ft AGL)';

  @override
  String get weatherInvalidAltitude => 'Zadaj celé číslo v stopách nad morom.';

  @override
  String get aircraftInvalidCruiseSpeed => 'Zadaj platnú bežnú rýchlosť letu.';

  @override
  String get weatherSaveFailed => 'Nastavenie sa nepodarilo uložiť.';

  @override
  String get weatherPointDetails => 'Detaily bodu trasy';

  @override
  String get weatherSectionAir => 'Vzduch a vietor';

  @override
  String get weatherSectionPressure => 'Tlak';

  @override
  String get weatherSampleDetails => 'Predpoveď v tomto bode';

  @override
  String get weatherRouteStart => 'Začiatok trasy';

  @override
  String get weatherPlannedAltitude => 'Výška pre počasie';

  @override
  String get weatherPlannedDeparture => 'Plánovaný odlet';

  @override
  String get weatherDepartureNow => 'Teraz';

  @override
  String get weatherForecastUnavailable =>
      'Predpoveď pre tento čas a miesto nie je dostupná.';

  @override
  String get weatherWindUnavailable => 'Vietor pre túto výšku nie je dostupný.';

  @override
  String get weatherBelowTerrain => 'Zvolená výška je pod terénom.';

  @override
  String get weatherWindAtAltitude => 'Vietor v plánovanej výške';

  @override
  String get weatherCalm => 'Bezvetrie';

  @override
  String get weatherHeadwind => 'Protivietor';

  @override
  String get weatherTailwind => 'Zadný vietor';

  @override
  String get weatherCrosswindLeft => 'Bočný vietor zľava';

  @override
  String get weatherCrosswindRight => 'Bočný vietor sprava';

  @override
  String get weatherTemperature => 'Teplota v plánovanej výške';

  @override
  String get weatherSurfaceGusts => 'Prízemné nárazy (10 m nad terénom)';

  @override
  String get weatherGustShort => 'nárazy pri zemi';

  @override
  String get weatherGustMapLabel => 'nárazy';

  @override
  String get weatherPrecipitation => 'Zrážky';

  @override
  String get weatherLowCloud => 'Nízka oblačnosť';

  @override
  String get weatherModelQnh => 'Odhad QNH';

  @override
  String get weatherModelQfe => 'Odhad QFE';

  @override
  String get weatherQfeAirport => 'Výška letiska';

  @override
  String get weatherQfeTerrain => 'Výška terénu';

  @override
  String get weatherDownloaded => 'Predpoveď stiahnutá';

  @override
  String get weatherNotRefreshed => 'Neobnovené · predpoveď z tejto relácie';

  @override
  String get weatherDisabled =>
      'Predpoveď letu je vypnutá. Zapni ju v Nastaveniach → Mapa.';

  @override
  String get navigationEtaGps => 'Postup podľa GPS';

  @override
  String get navigationEtaWind => 'Predpovedaný vietor';

  @override
  String get navigationEtaProfile => 'TAS lietadla';

  @override
  String get navigationEtaBlocked =>
      'Pri odhadovanej TAS sa podľa predpovede vetra nedá pokračovať po trase.';

  @override
  String navigationWindTimeChange(String minutes) {
    return 'Vplyv vetra na úsekoch s predpoveďou: $minutes min';
  }

  @override
  String get weatherDangerousWind => 'Nebezpečný vietor';

  @override
  String get weatherDangerousGust => 'Nebezpečné prízemné nárazy';

  @override
  String get weatherWindLimitHelp =>
      'Upozorniť pri prekročení tejto rýchlosti vetra v plánovanej výške. Prázdna hodnota vypne tento limit.';

  @override
  String get weatherGustLimitHelp =>
      'Upozorniť pri prekročení tejto rýchlosti nárazov 10 m nad terénom. Prázdna hodnota vypne tento limit.';

  @override
  String get weatherInvalidLimit =>
      'Zadaj kladnú rýchlosť alebo ponechaj limit prázdny.';

  @override
  String get weatherAlertWindTitle =>
      'Predpovedaný vietor prekračuje limit lietadla';

  @override
  String get weatherAlertGustTitle =>
      'Predpovedané nárazy prekračujú limit lietadla';

  @override
  String get weatherAlertPrecipitationTitle =>
      'Na trase sú predpovedané zrážky';

  @override
  String get weatherAlertFogTitle => 'Na trase je predpovedaná hmla';

  @override
  String get weatherAlertFreezingTitle => 'Predpovedané mrznúce zrážky';

  @override
  String get weatherAlertSnowTitle => 'Na trase je predpovedané sneženie';

  @override
  String get weatherAlertThunderstormTitle => 'Na trase sú predpovedané búrky';

  @override
  String get weatherAlertWindBody =>
      'Vietor v plánovanej výške prekračuje limit vybraného lietadla pri lietadle alebo v zostávajúcom bode trasy. Čas, výšku a vietor nájdeš v detaile bodu trasy.';

  @override
  String get weatherAlertGustBody =>
      'Predpovedané hodinové maximum nárazov 10 m nad terénom prekračuje limit vybraného lietadla. Interval predpovede nájdeš v detaile bodu trasy.';

  @override
  String get weatherAlertConditionsBody =>
      'Predpoveď pri lietadle alebo v zostávajúcom bode trasy uvádza nepriaznivé počasie v očakávanom čase preletu. Skontroluj detaily bodov trasy a letecký meteorologický brífing.';

  @override
  String get weatherAlertStaleTitle => 'Predpoveď nie je aktuálna';

  @override
  String get weatherAlertStaleBody =>
      'Predpoveď sa nepodarilo obnoviť. Zobrazené hodnoty sú z tejto relácie a môžu byť staršie ako 30 minút. Počasie je pomôcka pri plánovaní, nie bezpečnostná funkcia.';

  @override
  String get weatherRefresh => 'Obnoviť predpoveď';

  @override
  String get weatherRouteWarnings => 'Výstrahy počasia na trase';

  @override
  String get weatherRouteSampleLocation => 'Bod na trase';

  @override
  String weatherExceededWind(String value, String limit) {
    return 'Vietor $value prekračuje limit $limit';
  }

  @override
  String weatherExceededGust(String value, String limit) {
    return 'Prízemné nárazy $value prekračujú limit $limit';
  }

  @override
  String get dataSourcesTitle => 'Zdroje dát';

  @override
  String get dataSourcesSummary =>
      'Poskytovatelia máp, leteckých dát, počasia a prevádzky';

  @override
  String get dataSourcesMaps => 'Mapy a terén';

  @override
  String get dataSourcesAviation => 'Letecké informácie';

  @override
  String get dataSourcesWeather => 'Počasie';

  @override
  String get dataSourcesTraffic => 'Letecká prevádzka';

  @override
  String get dataSourcesLocation => 'Vyhľadávanie a poloha';

  @override
  String get dataSourcesWebsite => 'Web';

  @override
  String get dataSourcesLinkFailed => 'Web sa nepodarilo otvoriť.';

  @override
  String get dataSourcesOsmDescription =>
      'Geografické dáta podkladovej mapy vrátane sídiel, ciest a krajinných prvkov.';

  @override
  String get dataSourcesProtomapsDescription =>
      'Vektorové dlaždice a podklady štýlu na zobrazenie základnej mapy OpenStreetMap.';

  @override
  String get dataSourcesOpenAipDescription =>
      'Letecké mapové vrstvy a informácie o letiskách, vzdušných priestoroch, navigačných zariadeniach a rádiových frekvenciách vrátane obrázkov letísk.';

  @override
  String get dataSourcesMapterhornDescription =>
      'Výškové dáta terénu na tieňovanie reliéfu a výpočet výšky nad terénom (AGL).';

  @override
  String get dataSourcesDistributionTitle =>
      'Distribúcia dát Stork · Hugging Face';

  @override
  String get dataSourcesDistributionDescription =>
      'Hostuje balík dát openAIP a pomocné katalógy letísk a oblastí NOTAM, ktoré Stork sťahuje.';

  @override
  String get dataSourcesNotamsDescription =>
      'Správy NOTAM zobrazované na mape a v detailoch NOTAMov.';

  @override
  String get dataSourcesSlovakiaTitle => 'LPS SR · Slovensko';

  @override
  String get dataSourcesSlovakiaDescription =>
      'Verejná GIS služba poskytujúca aktuálne rezervácie a aktivitu vzdušných priestorov na Slovensku.';

  @override
  String get dataSourcesCzechiaTitle => 'ŘLP ČR / AMC ČR · Česko';

  @override
  String get dataSourcesCzechiaDescription =>
      'Publikované plány využitia vzdušného priestoru (AUP) a ich aktualizácie (UUP) pre aktivitu priestorov v Česku.';

  @override
  String get dataSourcesForecastDescription =>
      'Predpovede modelu DWD ICON EU Native poskytované cez Open-Meteo. Stork interpoluje hodnoty pre plánovaný čas príletu a výšku a používa vietor na úpravu časov na trase.';

  @override
  String get dataSourcesRadarDescription =>
      'Snímky zrážkového radaru zobrazované ako mapová vrstva.';

  @override
  String get dataSourcesOgnDescription =>
      'Živé polohy lietadiel prijímané cez APRS zo siete Open Glider Network.';

  @override
  String get dataSourcesDdbDescription =>
      'Identifikačné a registračné údaje lietadiel priradené k cieľom prevádzky OGN.';

  @override
  String get dataSourcesPureTrackDescription =>
      'Ďalší živý zdroj polôh lietadiel dostupný pri zapnutom a pripojenom PureTracku.';

  @override
  String get dataSourcesGdl90Title => 'Lokálny prijímač · GDL90';

  @override
  String get dataSourcesGdl90Description =>
      'Prevádzka prijímaná z pripojených zariadení kompatibilných s GDL90, napríklad Stratux alebo SkyEcho 2. Pôvod dát závisí od prijímača.';

  @override
  String get dataSourcesPhotonDescription =>
      'Vyhľadávanie miest a obcí cez službu Photon hostovanú Komootom. Vyhľadávanie letísk používa letecký katalóg.';

  @override
  String get dataSourcesIpDescription =>
      'Približná poloha podľa IP adresy, keď sa nepodarí získať GPS polohu.';

  @override
  String get dataSourcesDevicesTitle => 'GPS, senzory a palubné prístroje';

  @override
  String get dataSourcesDevicesDescription =>
      'Vlastná poloha a údaje zo senzorov zariadenia spolu s letovou a motorovou telemetriou z palubných prístrojov pripojených cez DroneCAN/Cannelloni podľa dostupného vybavenia.';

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
  String get startupPreparing => 'Pripravujeme mapu';

  @override
  String get startupDescription =>
      'Načítavame vaše nastavenia a lokálne mapové údaje.';

  @override
  String get startupFooter => 'Mapa sa otvorí po dokončení prípravy.';

  @override
  String get startupFailed => 'Príprava sa nepodarila';

  @override
  String get startupFailedDescription =>
      'Vaše nastavenia zostávajú zachované. Skúste to znova.';

  @override
  String get startupRetry => 'Skúsiť znova';

  @override
  String get dronecanTitle => 'DroneCAN';

  @override
  String get dronecanTabGraphs => 'Grafy';

  @override
  String get dronecanTabMessages => 'Správy';

  @override
  String get dronecanTabGenerator => 'Generátor';

  @override
  String get dronecanOpenTools => 'Otvoriť nástroje DroneCAN';

  @override
  String get dronecanGeneratorType => 'Typ správy';

  @override
  String get dronecanGeneratorRpm => 'Otáčky motora';

  @override
  String get dronecanGeneratorAirspeed => 'Indikovaná rýchlosť';

  @override
  String get dronecanGeneratorFuel => 'Stav palivovej nádrže';

  @override
  String get dronecanGeneratorCustom => 'Vlastná správa (hex)';

  @override
  String get dronecanGeneratorHint =>
      'Odosielanie testovacích dát na pripojenú CAN zbernicu. Prijímajúce prístroje môžu zobrazovať tieto hodnoty. Používajte iba na zemi.';

  @override
  String get dronecanGeneratorWaiting => 'Čaká sa na pridelenie ID uzla Storku';

  @override
  String get dronecanThisDeviceNodeId => 'Node ID tohto zariadenia';

  @override
  String get dronecanGeneratorGateway => 'Brána';

  @override
  String get dronecanGeneratorSendOnce => 'Odoslať raz';

  @override
  String get dronecanGeneratorStart => 'Spustiť opakovanie';

  @override
  String get dronecanGeneratorStop => 'Zastaviť';

  @override
  String get dronecanGeneratorApply => 'Použiť hodnoty';

  @override
  String get dronecanGeneratorPending =>
      'Upravené hodnoty ešte neboli použité. Opakovane sa odosielajú predchádzajúce hodnoty.';

  @override
  String get dronecanGeneratorInterval => 'Interval (ms)';

  @override
  String get dronecanGeneratorIntervalHint => '100 – 60 000 ms';

  @override
  String get dronecanGeneratorActive => 'Testovacie správy aktívne';

  @override
  String get dronecanGeneratorOpen => 'Otvoriť generátor';

  @override
  String get dronecanGeneratorSent => 'Odoslané';

  @override
  String get dronecanGeneratorLastSent => 'Naposledy odoslané';

  @override
  String get dronecanGeneratorStopped => 'Opakovanie zastavené.';

  @override
  String get dronecanGeneratorDisconnected =>
      'Opakovanie zastavené po zmene alebo strate pripojenia. Po pripojení ho spustite znova ručne.';

  @override
  String get dronecanGeneratorBackground =>
      'Opakovanie zastavené po prechode aplikácie do pozadia.';

  @override
  String get dronecanGeneratorFailed =>
      'Správu sa nepodarilo odoslať. Skontrolujte pripojenie a skúste to znova.';

  @override
  String get dronecanGeneratorInvalid =>
      'Zadajte platnú hodnotu v uvedenom rozsahu.';

  @override
  String get dronecanGeneratorHexInvalid =>
      'Zadajte hexadecimálne bajty v pároch, najviac 1 023 bajtov.';

  @override
  String get dronecanGeneratorSignatureInvalid =>
      'Zadajte 1 – 16 hexadecimálnych číslic.';

  @override
  String get dronecanGeneratorTechnical => 'Technické detaily';

  @override
  String get dronecanGeneratorPayload => 'Payload (hex)';

  @override
  String get dronecanGeneratorSignature => 'Signatúra dátového typu (hex)';

  @override
  String get dronecanGeneratorMessageId => 'ID dátového typu';

  @override
  String get dronecanGeneratorRawHint =>
      'Iba zakódovaný payload DroneCAN broadcast správy, bez CAN hlavičiek, CRC prenosu a koncových bajtov. Signatúra musí zodpovedať definícii DSDL.';

  @override
  String get dronecanGeneratorLoad => 'Zaťaženie motora (%)';

  @override
  String get dronecanGeneratorThrottle => 'Poloha plynu (%)';

  @override
  String get dronecanGeneratorEcu => 'Index ECU';

  @override
  String get dronecanGeneratorEngineState => 'Stav motora';

  @override
  String get dronecanGeneratorEngineStopped => 'Zastavený';

  @override
  String get dronecanGeneratorEngineStarting => 'Štartuje';

  @override
  String get dronecanGeneratorEngineRunning => 'Beží';

  @override
  String get dronecanGeneratorEngineFault => 'Porucha';

  @override
  String get dronecanGeneratorSpeed => 'Indikovaná rýchlosť (m/s)';

  @override
  String get dronecanGeneratorVariance => 'Rozptyl rýchlosti ((m/s)²)';

  @override
  String get dronecanGeneratorFuelPercent => 'Zostávajúce palivo (%)';

  @override
  String get dronecanGeneratorFuelVolume => 'Objem paliva (cm³)';

  @override
  String get dronecanGeneratorFuelRate => 'Spotreba paliva (cm³/min)';

  @override
  String get dronecanGeneratorFuelTemperature => 'Teplota paliva (K)';

  @override
  String get dronecanGeneratorTankId => 'ID palivovej nádrže';

  @override
  String get dronecanGeneratorRpmValue => 'Otáčky motora (rpm)';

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
    return 'Testovacie správy aktívne · $name #$id · $interval ms';
  }

  @override
  String dronecanGeneratorMultipleBanner(int count) {
    return 'Testovacie správy aktívne: $count';
  }

  @override
  String dronecanGeneratorBannerWithNotice(String activity, String notice) {
    return '$activity · $notice';
  }

  @override
  String get dronecanGeneratorAddMessage => 'Pridať správu';

  @override
  String get dronecanGeneratorRemoveMessage => 'Odstrániť správu';

  @override
  String get dronecanGeneratorStopAll => 'Zastaviť všetky';

  @override
  String get dronecanTabOverview => 'Prehľad';

  @override
  String get dronecanOverviewIp => 'IP adresa brány';

  @override
  String get dronecanOverviewPort => 'UDP port brány';

  @override
  String get dronecanOverviewLocalPort => 'Lokálny UDP port';

  @override
  String get dronecanOverviewTraffic => 'Prevádzka spojenia';

  @override
  String get dronecanOverviewSentPackets => 'Odoslané pakety';

  @override
  String get dronecanOverviewReceivedPackets => 'Prijaté pakety';

  @override
  String get dronecanOverviewInvalidPackets => 'Neplatné prijaté pakety';

  @override
  String get dronecanOverviewSendErrors => 'Chyby odosielania';

  @override
  String get dronecanOverviewSocketErrors => 'Chyby socketu';

  @override
  String get dronecanOverviewSentBytes => 'Odoslané dáta';

  @override
  String get dronecanOverviewReceivedBytes => 'Prijaté dáta';

  @override
  String dronecanOverviewDataRate(String total, String unit, String rate) {
    return '$total $unit · $rate KB/s';
  }

  @override
  String get dronecanOverviewLastReceived => 'Posledný prijatý paket';

  @override
  String get dronecanOverviewSince => 'Počítané od';

  @override
  String get dronecanOverviewTrafficHint =>
      'Lokálna UDP prevádzka Cannelloni od výberu brány vrátane telemetrie a testovacích správ. Neplatné pakety sú zahrnuté v prijatých paketoch. Počítadlá zostávajú zachované pri opätovnom pripojení a vynulujú sa pri zmene vybranej brány.';

  @override
  String get dronecanOverviewUnavailable => 'Prehľad spojenia nie je dostupný.';

  @override
  String get dronecanGeneratorCht => 'Teploty CHT';

  @override
  String get dronecanGeneratorCylinderCount => 'Počet valcov';

  @override
  String get dronecanGeneratorChtHint =>
      'CHT sa zadáva v °C a odosiela v Kelvinoch. Táto správa obsahuje aj otáčky a stav motora; ostatné senzorové hodnoty sa posielajú ako nedostupné.';

  @override
  String dronecanGeneratorChtCylinder(int cylinder) {
    return 'CHT valca $cylinder (°C)';
  }

  @override
  String get dronecanGeneratorEngineStatus => 'Stav motora (1120)';

  @override
  String get dronecanGeneratorEngineStatusHint =>
      'Všetky polia správy Status sú upraviteľné. Teploty sa zadávajú v °C a odosielajú v kelvinoch. Prázdna senzorová hodnota znamená nedostupné meranie (NaN).';

  @override
  String get dronecanGeneratorEngine => 'Motor';

  @override
  String get dronecanGeneratorEngineSensors => 'Senzory motora';

  @override
  String dronecanGeneratorCylinder(int cylinder) {
    return 'Valec $cylinder';
  }

  @override
  String get dronecanGeneratorUnavailableHint => 'Prázdne = nedostupné (NaN)';

  @override
  String get dronecanGeneratorFlags => 'Flags (bitová maska)';

  @override
  String get dronecanGeneratorSparkPlug => 'Použitie zapaľovacích sviečok';

  @override
  String get dronecanGeneratorSparkDwell => 'Čas nabíjania cievky (ms)';

  @override
  String get dronecanGeneratorAtmosphericPressure => 'Atmosférický tlak (kPa)';

  @override
  String get dronecanGeneratorManifoldPressure => 'Tlak v sacom potrubí (kPa)';

  @override
  String get dronecanGeneratorManifoldTemperature =>
      'Teplota v sacom potrubí (°C)';

  @override
  String get dronecanGeneratorCoolantTemperature =>
      'Teplota chladiacej kvapaliny (°C)';

  @override
  String get dronecanGeneratorOilPressure => 'Tlak oleja (kPa)';

  @override
  String get dronecanGeneratorOilTemperature => 'Teplota oleja (°C)';

  @override
  String get dronecanGeneratorFuelPressure => 'Tlak paliva (kPa)';

  @override
  String get dronecanGeneratorConsumedFuel => 'Spotrebovaný objem paliva (cm³)';

  @override
  String get dronecanGeneratorChtValue => 'CHT (°C)';

  @override
  String get dronecanGeneratorEgtValue => 'EGT (°C)';

  @override
  String get dronecanGeneratorIgnitionTiming => 'Predstih zapaľovania (°)';

  @override
  String get dronecanGeneratorInjectionTime => 'Čas vstrekovania (ms)';

  @override
  String get dronecanGeneratorLambda => 'Lambda koeficient';

  @override
  String get dronecanGraphEngineStatus => 'Stav motora';

  @override
  String get dronecanGraphParameter => 'Parameter';

  @override
  String get dronecanGraphAdd => 'Pridať do grafu';

  @override
  String get dronecanGraphWaiting =>
      'Čakám na podporované DroneCAN správy. Pripojte bránu v nastaveniach.';

  @override
  String get dronecanGraphUnavailable =>
      'Údaje pre graf nie sú dostupné. Skontrolujte pripojenie v Prehľade.';

  @override
  String get dronecanGraphPause => 'Pozastaviť pohľad';

  @override
  String get dronecanGraphLive => 'Naživo';

  @override
  String get dronecanGraphZoomIn => 'Priblížiť';

  @override
  String get dronecanGraphZoomOut => 'Oddialiť';

  @override
  String get dronecanGraphReset => 'Obnoviť pohľad';

  @override
  String get dronecanGraphTime => 'Čas';

  @override
  String get dronecanGraphEmpty =>
      'Vyberte prijatú správu a parameter a pridajte ho do grafu.';

  @override
  String get dronecanGraphAwaitingValues => 'Čakám na nové hodnoty…';

  @override
  String get dronecanGraphHint =>
      'Posúvajte ťahaním, približujte gestom alebo kolieskom. Ťuknutím na krivku v zozname vyberiete jej os Y. Ručný rozsah Y možno posúvať aj približovať gestom. Príjem pokračuje aj pri pozastavenom pohľade. História: 10 min, najviac 6 000 vzoriek na krivku.';

  @override
  String get dronecanGraphColor => 'Farba krivky';

  @override
  String get dronecanGraphRange => 'Rozsah osi Y';

  @override
  String get dronecanGraphRemove => 'Odstrániť krivku';

  @override
  String get dronecanGraphAuto => 'Automaticky';

  @override
  String get dronecanGraphManual => 'Ručne';

  @override
  String get dronecanGraphMin => 'Minimum';

  @override
  String get dronecanGraphMax => 'Maximum';

  @override
  String get dronecanGraphInvalidRange =>
      'Zadajte konečné čísla. Minimum musí byť menšie ako maximum.';

  @override
  String get dronecanGraphLimit =>
      'Najviac 12 kriviek. Ak chcete pridať ďalšiu, odstráňte niektorú existujúcu.';

  @override
  String get dronecanMessagesStart => 'Spustiť';

  @override
  String get dronecanMessagesStop => 'Zastaviť';

  @override
  String dronecanMessagesCount(int visible, int total) {
    return 'Zobrazených $visible · zaznamenaných $total';
  }

  @override
  String get dronecanMessagesLatest => 'Najnovšie správy';

  @override
  String get dronecanMessagesFilter => 'Číslo alebo názov správy';

  @override
  String get dronecanMessagesFilterHint => 'napr. 1120 alebo reciprocating';

  @override
  String get dronecanMessagesClearFilter => 'Vymazať filter správ';

  @override
  String get dronecanMessagesSource => 'Zdrojový node ID';

  @override
  String get dronecanMessagesDestination => 'Cieľový node ID';

  @override
  String get dronecanMessagesDestinationHint => '0–127 / All (všetky)';

  @override
  String get dronecanMessagesBroadcastDestination => 'Všetky';

  @override
  String get dronecanMessagesInvalidNode => 'Zadajte 0–127';

  @override
  String get dronecanMessagesInvalidDestination => 'Zadajte 0–127 alebo All';

  @override
  String get dronecanMessagesUnavailable =>
      'Záznam správ nie je dostupný. Skontrolujte pripojenie v Prehľade.';

  @override
  String dronecanMessagesDiscarded(int count) {
    return 'Odstránených $count najstarších správ. Limit histórie: 2 000 správ / 2 MiB payloadov.';
  }

  @override
  String get dronecanMessagesPaused =>
      'Záznam je zastavený. Spustením sa vymaže zoznam a začne nový záznam.';

  @override
  String get dronecanMessagesWaiting => 'Čakám na prijaté DroneCAN správy…';

  @override
  String get dronecanMessagesNoMatch => 'Žiadne správy nezodpovedajú filtrom.';

  @override
  String get dronecanMessagesTime => 'Čas prijatia';

  @override
  String get dronecanMessagesSourceColumn => 'Zdroj';

  @override
  String get dronecanMessagesDestinationColumn => 'Cieľ';

  @override
  String get dronecanMessagesId => 'Číslo správy';

  @override
  String get dronecanMessagesName => 'Správa';

  @override
  String get dronecanMessagesKind => 'Typ';

  @override
  String get dronecanMessagesUnknown => 'Neznámy typ správy';

  @override
  String get dronecanMessagesBroadcast => 'Broadcast';

  @override
  String get dronecanMessagesRequest => 'Požiadavka';

  @override
  String get dronecanMessagesResponse => 'Odpoveď';

  @override
  String get dronecanMessagesDetails => 'Podrobnosti správy';

  @override
  String get dronecanMessagesNoFields =>
      'Táto požiadavka nemá žiadne polia v payloade.';

  @override
  String get dronecanMessagesUnknownDetails =>
      'Pre tento typ nemáme dekodér. Pôvodný payload je zobrazený nižšie.';

  @override
  String get dronecanMessagesInvalidPayload =>
      'Payload sa nepodarilo rozparsovať alebo neprešiel kontrolou CRC. Pôvodné bajty sú dostupné nižšie.';

  @override
  String get dronecanMessagesCanFd =>
      'CAN-FD payload bol zaznamenaný. Rozparsovanie zatiaľ podporuje formát klasického CAN.';

  @override
  String get dronecanMessagesSingleFrame => 'Jeden rámec (bez transfer CRC)';

  @override
  String get dronecanMessagesCrcVerified => 'Transfer CRC overené';

  @override
  String get dronecanMessagesCrcUnknown =>
      'Transfer CRC neoverené (neznáma signatúra typu)';

  @override
  String get dronecanMessagesCrcInvalid => 'Transfer CRC nesúhlasí';

  @override
  String get dronecanMessagesPriority => 'Priorita';

  @override
  String get dronecanMessagesSize => 'Veľkosť payloadu';

  @override
  String get dronecanMessagesIntegrity => 'Integrita';

  @override
  String get dronecanMessagesFields => 'Rozparsované polia';

  @override
  String get dronecanMessagesRaw => 'Surový payload (hex)';

  @override
  String get dronecanMessagesUnavailableValue => 'Nedostupné';

  @override
  String get dronecanMessagesFilters => 'Filtre';

  @override
  String get dronecanMessagesTransferDetails => 'Podrobnosti prenosu';

  @override
  String get filesTitle => 'Súbory';

  @override
  String get filesPath => 'Cesta v zariadení';

  @override
  String get filesOpen => 'Otvoriť cestu';

  @override
  String get filesRefresh => 'Obnoviť';

  @override
  String get filesNew => 'Nový súbor';

  @override
  String get filesImport => 'Importovať lokálny súbor';

  @override
  String get filesExport => 'Exportovať lokálnu kópiu';

  @override
  String get filesUpload => 'Nahrať do zariadenia';

  @override
  String get filesSaved => 'Uložené v zariadení';

  @override
  String get filesModified => 'Lokálne zmeny';

  @override
  String get filesReady => 'Bez lokálnych zmien';

  @override
  String get filesPartial =>
      'Nahrávanie nebolo dokončené. Lokálne zmeny zostali zachované; ďalší pokus nahrá celý súbor.';

  @override
  String get filesCancelled => 'Prenos zrušený';

  @override
  String get filesDiscard => 'Zahodiť lokálne zmeny?';

  @override
  String get filesDiscardBody =>
      'Tento súbor obsahuje zmeny, ktoré neboli uložené do zariadenia.';

  @override
  String get filesDiscardAction => 'Zahodiť';

  @override
  String get filesDeleteBody =>
      'Odstrániť túto položku zo zariadenia? Odstránenie adresára odstráni aj celý jeho obsah.';

  @override
  String get filesEmpty =>
      'Žiadne položky. Môžete tiež priamo otvoriť známu cestu k súboru.';

  @override
  String get filesSelect => 'Vyberte súbor na úpravu';

  @override
  String get filesText => 'Text';

  @override
  String get filesHex => 'Hex';

  @override
  String get filesNpy => 'NPY tabuľka';

  @override
  String get filesRedo => 'Znova';

  @override
  String get filesInvalidText => 'Neplatné UTF-8. Použite hex editor.';

  @override
  String get filesWrap => 'Zalamovať riadky';

  @override
  String get filesFind => 'Hľadať';

  @override
  String get filesReplace => 'Nahradiť za';

  @override
  String get filesReplaceAll => 'Nahradiť všetko';

  @override
  String get filesNext => 'Ďalší výskyt';

  @override
  String get filesOffset => 'Bajtový offset';

  @override
  String get filesValue => 'Hodnota';

  @override
  String get filesInsert => 'Vložiť hex bajty';

  @override
  String get filesHexValue => 'Hex bajty (napr. 01 FF 2A)';

  @override
  String get filesInvalidHex => 'Zadajte celé hexadecimálne bajty.';

  @override
  String get filesInvalidOffset => 'Offset je mimo súboru.';

  @override
  String get filesGo => 'Prejsť na offset';

  @override
  String get filesRows => 'Začiatočný riadok';

  @override
  String get filesColumns => 'Začiatočný stĺpec';

  @override
  String get filesAxis => 'Os';

  @override
  String get filesRowAxis => 'Os riadkov';

  @override
  String get filesColumnAxis => 'Os stĺpcov';

  @override
  String get filesPaste => 'Vložiť tabuľku';

  @override
  String get filesPasteHint =>
      'Stĺpce oddelené tabulátorom, každý riadok na novom riadku';

  @override
  String get filesCopy => 'Kopírovať tabuľku';

  @override
  String get filesUploadConflict =>
      'Súbor v zariadení sa zmenil alebo sa jeho obsah nepodarilo overiť. Vaše úpravy zostali zachované. Znovu otvorte súbor, aby ste ho načítali, alebo ho nahrajte znova a nahraďte celý súbor.';

  @override
  String get filesClipboardLimit =>
      'Táto tabuľka je príliš veľká na skopírovanie. Chcete ju uložiť do súboru CSV?';

  @override
  String get filesExportTable => 'Exportovať tabuľku';

  @override
  String get filesCopied => 'Skopírované';

  @override
  String get filesOutOfBounds => 'Tabuľka presahuje rozmery poľa.';

  @override
  String get filesLimit => 'Limit editora je 32 KiB.';

  @override
  String get filesReadOnly => 'Len na čítanie';

  @override
  String get filesOverwrite => 'Na tejto ceste už existuje súbor. Nahradiť ho?';

  @override
  String get filesMayOverwrite =>
      'Zariadenie nedokázalo potvrdiť, či táto cesta existuje. Nahradiť prípadný existujúci súbor na tejto ceste?';

  @override
  String get filesBinarySize => 'bajtov';

  @override
  String get filesNewNpy => 'Nový NPY súbor';

  @override
  String get filesNpyType => 'Dátový typ';

  @override
  String get filesNpyCreateHint =>
      'Vytvorí prázdnu tabuľku bez dátových riadkov. Prázdne názvy sa doplnia ako column_1, column_2 atď. V editore vyplňte prázdne vstupy a zvoľte Pridať riadok.';

  @override
  String get filesNpyExtension => 'Názov NPY súboru musí končiť príponou .npy.';

  @override
  String get filesAddRow => 'Pridať riadok';

  @override
  String get filesInvalidCells => 'Pred nahratím opravte zvýraznené bunky.';

  @override
  String get filesCell => 'Bunka';

  @override
  String get filesDeleteRow => 'Vymazať riadok';

  @override
  String get filesTxtExtension => 'Názov TXT súboru musí končiť príponou .txt.';

  @override
  String get filesNpyColumns => 'Počet stĺpcov';

  @override
  String get filesNpyColumnsHint =>
      'Zvoľte 1–256 stĺpcov a každému nastavte názov a typ.';

  @override
  String get filesNpyInvalidColumns =>
      'Zadajte celý počet stĺpcov od 1 do 256.';

  @override
  String get filesNpyColumnName => 'Názov stĺpca';

  @override
  String get filesNpyColumnNamesInvalid =>
      'Názvy stĺpcov musia byť jedinečné a nesmú obsahovať NUL.';

  @override
  String get filesNpyDraftHint =>
      'Vyplňte všetky stĺpce prázdneho vstupného riadku a zvoľte Pridať riadok.';

  @override
  String get filesValueRequired => 'Zadajte hodnotu.';

  @override
  String get filesRowCount => 'riadkov';

  @override
  String get filesColumnCount => 'stĺpcov';

  @override
  String get filesInvalidPath =>
      'Neplatná cesta v zariadení (najviac 200 bajtov UTF-8).';

  @override
  String get filesErrorNotFound => 'Súbor alebo priečinok sa nenašiel.';

  @override
  String get filesErrorIo =>
      'Zariadenie nedokázalo prečítať alebo zapísať súbor.';

  @override
  String get filesErrorAccess => 'Zariadenie zamietlo prístup.';

  @override
  String get filesErrorDirectory => 'Vybraná cesta je priečinok.';

  @override
  String get filesErrorTooLarge => 'Súbor prekračuje limit zariadenia.';

  @override
  String get filesErrorStorageFull => 'Úložisko zariadenia je plné.';

  @override
  String get filesErrorUnsupported => 'Zariadenie túto operáciu nepodporuje.';

  @override
  String filesErrorDevice(int code) {
    return 'Chyba súboru v zariadení ($code).';
  }

  @override
  String get filesErrorTimeout => 'Zariadenie neodpovedalo do 10 sekúnd.';

  @override
  String get filesErrorDirectoryLimit =>
      'Priečinok obsahuje príliš veľa položiek.';

  @override
  String get filesErrorLocal =>
      'Lokálny súbor sa nepodarilo prečítať alebo uložiť.';

  @override
  String get filesErrorFailed =>
      'Operácia so súborom zlyhala. Skontrolujte spojenie a skúste to znova.';

  @override
  String get filesInvalidFormat =>
      'Neplatný alebo nepodporovaný formát súboru.';

  @override
  String get filesInvalidBoolean => 'Zadajte true, false, 0 alebo 1.';

  @override
  String get filesFloat32Overflow => 'Hodnota prekračuje rozsah float32.';

  @override
  String filesIntegerRange(String min, String max) {
    return 'Hodnota musí byť od $min do $max.';
  }

  @override
  String get filesChooseColumn => 'Na úpravu hodnoty záznamu vyberte stĺpec.';
}
