import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:maplibre/maplibre.dart' show Geographic;
import 'package:pointer_interceptor/pointer_interceptor.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../core/services/style_provider.dart';
import '../../../../core/startup/initial_map_camera.dart';
import '../../../../core/startup/map_startup_provider.dart';
import '../../../../core/services/location_provider.dart';
import '../../../../core/widgets/location_access_disclosure.dart';

import '../../../telemetry/presentation/providers/telemetry_provider.dart';
import '../components/controls/map_drawer.dart';
import '../components/controls/map_controls.dart';
import '../components/dialogs/map_search_dialog.dart';
import '../../domain/models/map_search_result.dart';
import '../components/controls/aircraft_map.dart';
import '../components/controls/compass_bar.dart';
import '../../../telemetry/presentation/widgets/speed_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/altitude_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/flight_time_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/oil_temp_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/oil_pressure_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/cylinder_temp_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/egt_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/fuel_status_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/rpm_horizontal_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/vhf_radio_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/vario_telemetry_widget.dart';
import '../../../telemetry/presentation/widgets/collision_warning_banner.dart';
import '../components/controls/map_widget_wrapper.dart';
import '../components/controls/map_widget_layout.dart';
import '../components/controls/utc_clock_widget.dart';
import '../providers/map_camera_provider.dart';
import '../providers/map_radar.dart';
import '../../../navigation/domain/models/navigation_point.dart';
import '../../../navigation/presentation/providers/navigation_provider.dart';
import '../../../navigation/presentation/widgets/navigation_telemetry_widget.dart';
import '../components/controls/map_features_bottom_sheet.dart';
import '../../../settings/presentation/providers/settings_provider.dart';

enum _MapSearchAction { showOnMap, addToNavigation }

class MapPage extends ConsumerStatefulWidget {
  const MapPage({super.key});

  @override
  ConsumerState<MapPage> createState() => _MapPageState();
}

class _MapPageState extends ConsumerState<MapPage> with WidgetsBindingObserver {
  bool _isDrawerOpen = false;
  bool _gpsToggleInProgress = false;
  late final InitialMapCamera? _initialCamera = _prepareInitialCamera();

  InitialMapCamera? _prepareInitialCamera() {
    final prepared = ref.read(initialMapCameraProvider);
    final settings = ref.read(appSettingsProvider).value;
    if (prepared == null || settings == null) return null;
    return InitialMapCamera.fromTelemetry(
      ref.read(telemetryProvider),
      settings,
      lastKnownPosition: prepared.hasLocation ? prepared.center : null,
    );
  }

  late final _radar = ref.read(mapRadarProvider);
  Timer? _radarRefresh;
  bool _appInForeground = true;
  bool _mapIsCurrent = false;
  final _mapStackKey = GlobalKey();
  final _compassKey = GlobalKey();
  final _menuButtonKey = GlobalKey();
  final _searchButtonKey = GlobalKey();
  Geographic? _municipalityPin;
  Timer? _municipalityPinTimer;
  final _gpsButtonKey = GlobalKey();
  final _doneButtonKey = GlobalKey();
  final _alertIndicatorKey = GlobalKey();
  final _widgetKeys = <String, GlobalKey>{};

  Iterable<Rect> _dragObstacles(String widgetId) sync* {
    final stack = _mapStackKey.currentContext?.findRenderObject();
    if (stack is! RenderBox) return;

    for (final key in [
      _compassKey,
      _menuButtonKey,
      _searchButtonKey,
      _gpsButtonKey,
      _doneButtonKey,
      _alertIndicatorKey,
      for (final entry in _widgetKeys.entries)
        if (entry.key != widgetId) entry.value,
    ]) {
      final box = key.currentContext?.findRenderObject();
      if (box is RenderBox && box.attached && box.hasSize) {
        yield box.localToGlobal(Offset.zero, ancestor: stack) & box.size;
      }
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _radarRefresh = Timer.periodic(
      MapRadar.refreshInterval,
      (_) => _refreshRadarIfVisible(),
    );
    // Enable immersive mode on the map page
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    // Auto-trigger GPS waiting state on start
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(mapCameraProvider.notifier).autoStartGps();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _radarRefresh?.cancel();
    _municipalityPinTimer?.cancel();
    // Restore normal system UI mode when leaving the map page
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  Future<void> _toggleGps() async {
    if (_gpsToggleInProgress) return;
    _gpsToggleInProgress = true;
    try {
      final isAndroid =
          !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
      await ref
          .read(mapCameraProvider.notifier)
          .handleGpsToggle(
            confirmLocationRequest: isAndroid
                ? () async =>
                      mounted && await showLocationAccessDisclosure(context)
                : null,
          );
    } finally {
      _gpsToggleInProgress = false;
    }
  }

  Future<void> _openMapSearch() async {
    final camera = ref.read(mapCameraProvider.notifier);
    final center = camera.mapController?.camera?.center;
    final result = await showMapSearchDialog(
      context,
      latitude: center?.lat ?? 48.15,
      longitude: center?.lon ?? 17.11,
    );
    if (!mounted || result == null) return;

    final l10n = AppLocalizations.of(context)!;
    final name = result.icaoCode.isEmpty || result.icaoCode == result.name
        ? result.name
        : '${result.name} (${result.icaoCode})';
    final action = await showModalBottomSheet<_MapSearchAction>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => PointerInterceptor(
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  name,
                  style: Theme.of(sheetContext).textTheme.titleLarge,
                ),
                subtitle: result.area.isEmpty ? null : Text(result.area),
              ),
              ListTile(
                leading: const Icon(Icons.place_outlined),
                title: Text(l10n.showOnMap),
                onTap: () =>
                    Navigator.pop(sheetContext, _MapSearchAction.showOnMap),
              ),
              ListTile(
                leading: const Icon(Icons.add_location_alt_outlined),
                title: Text(l10n.addPointToNavigation),
                onTap: () => Navigator.pop(
                  sheetContext,
                  _MapSearchAction.addToNavigation,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (!mounted) return;

    switch (action) {
      case _MapSearchAction.showOnMap:
        await _showSearchResultOnMap(result);
      case _MapSearchAction.addToNavigation:
        await _addSearchResultToNavigation(result, name);
      case null:
        return;
    }
  }

  Future<void> _addSearchResultToNavigation(
    MapSearchResult result,
    String name,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(navigationProvider.notifier)
          .addPoint(
            NavigationPoint(
              latitude: result.latitude,
              longitude: result.longitude,
              name: name,
              isAirport: result.type == MapSearchResultType.airport,
              airportId: result.airportId,
              airportCountry: result.airportCountry,
            ),
          );
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.favoriteAddedToNavigation)),
      );
    } catch (error) {
      debugPrint('Failed to add search result to navigation: $error');
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.failedToAddNavigationPoint)),
      );
    }
  }

  Future<void> _showSearchResultOnMap(MapSearchResult result) async {
    _municipalityPinTimer?.cancel();
    final point = Geographic(lon: result.longitude, lat: result.latitude);
    setState(() {
      _municipalityPin = result.type == MapSearchResultType.municipality
          ? point
          : null;
    });
    if (_municipalityPin != null) {
      _municipalityPinTimer = Timer(const Duration(seconds: 20), () {
        setState(() => _municipalityPin = null);
      });
    }

    await ref
        .read(mapCameraProvider.notifier)
        .focusOnPoint(
          latitude: result.latitude,
          longitude: result.longitude,
          zoom: math.max(
            10.0,
            ref.read(appSettingsProvider).value?.mapOverviewZoom ?? 10.0,
          ),
        );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _appInForeground = state == AppLifecycleState.resumed;
    if (_appInForeground) {
      _refreshRadarIfVisible();
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      _radar.interruptPlayback();
    }
  }

  void _refreshRadarIfVisible() {
    if (mounted && _appInForeground && _mapIsCurrent) {
      unawaited(_radar.refresh());
    }
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    ref.read(compassOrientationOffsetProvider.notifier).onMetricsChanged();
  }

  void _finishEditing() {
    unawaited(
      ref.read(appSettingsProvider.notifier).updateAreWidgetsDraggable(false),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isCurrent = ModalRoute.isCurrentOf(context) ?? true;
    ref.watch(mapRadarProvider);
    if (isCurrent != _mapIsCurrent) {
      _mapIsCurrent = isCurrent;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _mapIsCurrent != isCurrent) return;
        if (isCurrent) {
          _refreshRadarIfVisible();
        } else {
          _radar.interruptPlayback();
        }
      });
    }
    final initialCamera = _initialCamera;
    final styleAsync = ref.watch(mapStyleProvider);
    final startupAttempt = ref.watch(
      mapStartupProvider.select((startup) => startup.attempt),
    );
    ref.listen(mapStyleProvider, (_, next) {
      if (next case AsyncError(:final error, :final stackTrace)) {
        debugPrint('MapPage: failed to load map style: $error\n$stackTrace');
        ref.read(mapStartupProvider.notifier).fail(startupAttempt, error);
      }
    });
    final mapViewState = ref.watch(
      telemetryProvider.select((t) => t.mapViewState),
    );
    final isOilTempSupported = ref.watch(
      telemetryProvider.select((t) => t.isOilTempSupported),
    );
    final isOilPressureSupported = ref.watch(
      telemetryProvider.select((t) => t.isOilPressureSupported),
    );
    final chtChannelCount = ref.watch(
      telemetryProvider.select(
        (t) => t.isChtSupported ? t.cylinderHeadTemperatures.length : 0,
      ),
    );
    final egtChannelCount = ref.watch(
      telemetryProvider.select(
        (t) => t.isEgtSupported ? t.exhaustGasTemperatures.length : 0,
      ),
    );
    final isFuelSupported = ref.watch(
      telemetryProvider.select((t) => t.isFuelSupported),
    );
    final isEngineRpmSupported = ref.watch(
      telemetryProvider.select((t) => t.isEngineRpmSupported),
    );
    final isRadioSupported = ref.watch(
      telemetryProvider.select((t) => t.isRadioSupported),
    );
    final l10n = AppLocalizations.of(context)!;
    final cameraController = ref.watch(mapCameraProvider.notifier);
    final navigationAsync = ref.watch(navigationProvider);
    final controlScale = ref.watch(
      appSettingsProvider.select(
        (s) => (s.value?.mapControlScale ?? 1.0).toDouble(),
      ),
    );
    final compassBarHeight = 40.0 * controlScale;
    final showUtcClock = ref.watch(
      appSettingsProvider.select((s) => s.value?.showUtcClock ?? true),
    );
    final isEditingWidgets = ref.watch(
      appSettingsProvider.select((s) => s.value?.areWidgetsDraggable ?? false),
    );

    final screenWidth = MediaQuery.sizeOf(context).width;
    final safePadding = MediaQuery.paddingOf(context);
    final buttonScale = MapControls.fitButtonScale(
      controlScale,
      safeWidth: screenWidth - safePadding.horizontal,
      isEditing: isEditingWidgets,
    );
    final controlsBottom =
        safePadding.top +
        MapControls.padding +
        MapControls.buttonExtent * math.max(1.0, buttonScale);
    final overlayTop = isEditingWidgets || controlScale > 1.0
        ? math.max(compassBarHeight, controlsBottom + MapControls.padding)
        : compassBarHeight;

    Widget instrument(
      String id,
      Rect slot,
      Widget child, [
      Alignment alignment = Alignment.topLeft,
    ]) {
      return MapWidgetWrapper(
        key: _widgetKeys.putIfAbsent(id, GlobalKey.new),
        dragObstacles: () => _dragObstacles(id),
        widgetId: id,
        slot: slot,
        alignment: alignment,
        child: child,
      );
    }

    final startX = safePadding.left + MapControls.padding;
    final rightEdge = screenWidth - safePadding.right - MapControls.padding;
    const itemGap = MapWidgetLayout.gap;
    final rowHeight = 60.0 * controlScale;
    final instruments = <({String id, double width, Widget child})>[
      if (isOilTempSupported)
        (
          id: 'oil_temp_widget',
          width: 50,
          child: const OilTempTelemetryWidget(),
        ),
      if (isOilPressureSupported)
        (
          id: 'oil_pressure_widget',
          width: 50,
          child: const OilPressureTelemetryWidget(),
        ),
      if (chtChannelCount > 0)
        (
          id: 'cylinder_temp_widget',
          width: CylinderTempTelemetryWidget.naturalWidth(
            chtChannelCount,
            controlScale,
          ),
          child: const CylinderTempTelemetryWidget(),
        ),
      if (egtChannelCount > 0)
        (
          id: 'egt_widget',
          width: EgtTelemetryWidget.naturalWidth(egtChannelCount, controlScale),
          child: const EgtTelemetryWidget(),
        ),
      if (isFuelSupported)
        (
          id: 'fuel_status_widget',
          width: 50,
          child: const FuelStatusTelemetryWidget(),
        ),
      if (isEngineRpmSupported)
        (
          id: 'rpm_widget',
          width: 150,
          child: const RpmHorizontalTelemetryWidget(),
        ),
      if (isRadioSupported)
        (
          id: 'radio_widget',
          width: 150,
          child: const VhfRadioTelemetryWidget(),
        ),
    ];

    double currentX = startX;
    int row = 0;
    final instrumentSlots = <({double left, int row, double width})>[];
    for (final item in instruments) {
      final width = math.min(item.width, math.max(0.0, rightEdge - startX));
      if (currentX > startX && currentX + width > rightEdge) {
        currentX = startX;
        row++;
      }
      instrumentSlots.add((left: currentX, row: row, width: width));
      currentX += width + itemGap;
    }
    final rowCount = instruments.isEmpty ? 0 : row + 1;
    final layout = MapWidgetLayout(
      size: MediaQuery.sizeOf(context),
      padding: safePadding,
      scale: controlScale,
      buttonScale: buttonScale,
      extraRows: showUtcClock ? rowCount : 0,
    );
    final startY = layout.vario.bottom + itemGap;
    // Keep the bottom row available for the clock and navigation.
    final availableHeight = math.max(0.0, layout.clock.top - startY);
    final rowExtent = showUtcClock && rowCount > 0
        ? math.min(rowHeight + itemGap, availableHeight / rowCount)
        : rowHeight + itemGap;
    final instrumentHeight = rowExtent - math.min(itemGap, rowExtent / 4);

    final showNavigation =
        navigationAsync.value?.isActive == true &&
        navigationAsync.value?.points.isNotEmpty == true;

    final mapScaffold = Scaffold(
      onDrawerChanged: (isOpen) {
        if (isOpen) {
          setState(() {
            _isDrawerOpen = true;
          });
        } else {
          // Delay before setting _isDrawerOpen to false
          Future.delayed(const Duration(milliseconds: 0), () {
            if (mounted) {
              setState(() {
                _isDrawerOpen = false;
              });
            }
          });
        }
      },
      drawer: MapDrawer(
        radar: _radar,
        onRadarPlayback: () => unawaited(_radar.play()),
      ),
      drawerScrimColor: Colors.black45,
      body: AbsorbPointer(
        absorbing: _isDrawerOpen,
        child: Stack(
          key: _mapStackKey,
          children: [
            styleAsync.when(
              skipLoadingOnReload: true,
              data: (style) {
                // Keep the native MapLibre platform view inside its own
                // compositing layer, as recommended by Flutter's guidance for
                // Android hybrid-composition platform views. This gives the
                // compositor a stable, cached layer for the map's texture so
                // page-level repaints (drawer transitions, dialogs, banner
                // toggles, layout changes) never re-composite the platform
                // view. Note: the overlay telemetry widgets are already
                // isolated by their own RepaintBoundary inside TelemetryCard,
                // so this is mostly defensive — the per-frame jank wins come
                // from throttling the platform-channel source updates instead.
                return RepaintBoundary(
                  child: AircraftMap(
                    key: ValueKey(startupAttempt),
                    onFirstFrameRendered: () => ref
                        .read(mapStartupProvider.notifier)
                        .frameRendered(startupAttempt),
                    onInitialViewReady: () => ref
                        .read(mapStartupProvider.notifier)
                        .ready(startupAttempt),
                    onInitialViewError: (error) => ref
                        .read(mapStartupProvider.notifier)
                        .fail(startupAttempt, error),
                    style: style,
                    initialCenter:
                        initialCamera?.center ??
                        const Geographic(lon: 17.11, lat: 48.15),
                    initialZoom: initialCamera?.zoom ?? 6,
                    initialPitch: initialCamera?.pitch ?? 0,
                    initialBearing: initialCamera?.bearing ?? 0,
                    searchPin: _municipalityPin,
                    onUserInteraction: cameraController.handleUserInteraction,
                    onCameraPresented: cameraController.handleCameraPresented,
                    onMapCreated: (controller) =>
                        cameraController.attachController(
                          controller,
                          cameraPrepared: initialCamera != null,
                          preparedCamera: initialCamera,
                        ),
                    onStyleLoaded: (style, preparedStyle) async {
                      _radar.attachStyle(style);
                      await cameraController.handleStyleLoaded(
                        style,
                        overlaysPrepared: true,
                        preparedStyle: preparedStyle,
                      );
                    },
                    onEvent: (event) {
                      _radar.onMapEvent(event);
                      if (_isDrawerOpen) return;
                      cameraController.handleMapEvent(
                        event,
                        onFeaturesTapped: (features, coordinate) {
                          if (!mounted) return;
                          showMapFeaturesBottomSheet(
                            context,
                            features,
                            coordinate,
                          );
                        },
                      );
                    },
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => Center(child: Text(l10n.mapLoadingError)),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: AbsorbPointer(key: _compassKey, child: const CompassBar()),
            ),
            instrument(
              'speed_widget',
              layout.speed,
              const SpeedTelemetryWidget(),
            ),
            instrument(
              'altitude_widget',
              layout.altitude,
              const AltitudeTelemetryWidget(),
              Alignment.topRight,
            ),
            instrument(
              'vario_widget',
              layout.vario,
              const VarioTelemetryWidget(),
            ),
            instrument(
              'flight_time_widget',
              layout.flightTime,
              const FlightTimeTelemetryWidget(),
              Alignment.topRight,
            ),
            for (final (index, item) in instruments.indexed)
              MapWidgetWrapper(
                key: _widgetKeys.putIfAbsent(item.id, GlobalKey.new),
                dragObstacles: () => _dragObstacles(item.id),
                widgetId: item.id,
                defaultLeft: instrumentSlots[index].left,
                defaultTop: startY + instrumentSlots[index].row * rowExtent,
                slot: showUtcClock
                    ? Rect.fromLTWH(
                        instrumentSlots[index].left,
                        startY + instrumentSlots[index].row * rowExtent,
                        instrumentSlots[index].width,
                        instrumentHeight,
                      )
                    : null,
                child: item.child,
              ),
            if (showUtcClock)
              instrument(
                'utc_clock_widget',
                layout.clock,
                const UtcClockWidget(),
                Alignment.bottomLeft,
              ),
            if (showNavigation)
              MapWidgetWrapper(
                key: _widgetKeys.putIfAbsent(
                  'navigation_widget',
                  GlobalKey.new,
                ),
                dragObstacles: () => _dragObstacles('navigation_widget'),
                widgetId: 'navigation_widget',
                slot: showUtcClock ? layout.navigation : null,
                alignment: Alignment.bottomLeft,
                defaultTop: startY + rowCount * rowExtent,
                defaultLeft: startX,
                child: const NavigationTelemetryWidget(),
              ),
            Builder(
              builder: (context) => MapControls(
                mapViewState: mapViewState,
                buttonScale: buttonScale,
                menuButtonKey: _menuButtonKey,
                searchButtonKey: _searchButtonKey,
                gpsButtonKey: _gpsButtonKey,
                doneButtonKey: _doneButtonKey,
                alertIndicatorKey: _alertIndicatorKey,
                onMenuPressed: () => Scaffold.of(context).openDrawer(),
                onGpsPressed: _toggleGps,
                onSearchPressed: _openMapSearch,
                onFinishEditing: isEditingWidgets ? _finishEditing : null,
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 12,
              child: IgnorePointer(
                child: SafeArea(
                  top: false,
                  child: ValueListenableBuilder(
                    valueListenable: _radar,
                    builder: (context, radar, _) {
                      final time = radar.playing;
                      if (!radar.preparing && time == null) {
                        return const SizedBox.shrink();
                      }
                      final theme = Theme.of(context);
                      return Center(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            child: Text(
                              time == null
                                  ? l10n.radarPreparing
                                  : l10n.radarPlaybackTime(
                                      DateFormat('HH:mm').format(time),
                                    ),
                              style: theme.textTheme.labelLarge,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            Positioned(
              top: overlayTop,
              left: 0,
              right: 0,
              child: const CollisionWarningBanner(),
            ),
          ],
        ),
      ),
    );

    return PopScope<void>(
      canPop: !isEditingWidgets || _isDrawerOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && isEditingWidgets && !_isDrawerOpen) {
          _finishEditing();
        }
      },
      child: mapScaffold,
    );
  }
}
