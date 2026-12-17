import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../features/map/presentation/pages/map_page.dart';
import '../../features/offline_maps/presentation/pages/offline_maps_page_web.dart'
    if (dart.library.io) '../../features/offline_maps/presentation/pages/offline_maps_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/settings/presentation/pages/privacy_page.dart';
import '../../features/settings/presentation/pages/data_sources_page.dart';
import '../../features/settings/presentation/pages/widget_settings_page.dart';
import '../../features/navigation/presentation/pages/navigation_page.dart';
import '../../features/telemetry/presentation/pages/flight_records_page.dart';
import '../../features/settings/presentation/pages/profile_page.dart';
import '../../features/favorites/presentation/pages/favorites_page.dart';
import '../../features/dronecan_devices/presentation/pages/dronecan_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  observers: [SentryNavigatorObserver()],
  routes: [
    GoRoute(path: '/', builder: (context, state) => const MapPage()),
    if (!kIsWeb)
      GoRoute(
        path: '/offline-maps',
        builder: (context, state) => const OfflineMapsPage(),
      ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsPage(),
      routes: [
        GoRoute(
          path: 'data-sources',
          builder: (context, state) => const DataSourcesPage(),
        ),
        GoRoute(
          path: 'privacy',
          builder: (context, state) => const PrivacyPage(),
        ),
        GoRoute(
          path: 'widgets',
          builder: (context, state) => const WidgetSettingsPage(),
        ),
      ],
    ),
    GoRoute(
      path: '/navigation',
      builder: (context, state) => const NavigationPage(),
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesPage(),
    ),
    GoRoute(
      path: '/flight-records',
      builder: (context, state) => const FlightRecordsPage(),
    ),
    GoRoute(
      path: '/dronecan-instruments',
      redirect: (context, state) => '/dronecan',
    ),
    GoRoute(
      path: '/dronecan',
      builder: (context, state) => DroneCanPage(
        initialSection:
            DroneCanSection.values
                .where(
                  (section) =>
                      section.name == state.uri.queryParameters['section'],
                )
                .firstOrNull ??
            DroneCanSection.overview,
      ),
    ),
    GoRoute(path: '/profile', builder: (context, state) => const ProfilePage()),
  ],
);
