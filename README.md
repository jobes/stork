# Stork

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)

**Stork** is a high-performance aeronautical navigation (EFB) application for glider and aircraft pilots, built with Flutter. It combines offline vector mapping, real-time DroneCAN telemetry over CAN-over-IP, and live aeronautical data into a single cockpit tool. Stork targets **Android** (currently the only supported platform).

## 🚀 Key Features

**Mapping & Navigation**
- **Vector Map Visualization** — seamless MapLibre-powered map with dynamic vector styles and sprites.
- **Offline Maps (PMTiles)** — offline-first mapping with PMTiles, a local HTTP tile server, and a reliable background download system with progress tracking and fault tolerance.
- **Aircraft Map Tracking** — Geolocator GPS integration with GeoIP fallbacks and map states (`init`, `waitingForGps`, `overview`, `follow`) with follow-mode snapping.
- **Course Line (Trend Vector)** — predictive course-line overlay projecting the aircraft's future trajectory.
- **System Status Indicator** — one prioritized, at-a-glance alert for GPS, telemetry link, traffic sources, network, airspace data, terrain and offline maps, with a plain-language explanation on tap.
- **Waypoint Navigation** — waypoint-based routing with dynamic ETA/ETE, reorderable legs, and auto-advance logic.

**Telemetry & Avionics**
- **DroneCAN Telemetry** — CAN-over-IP pipeline using the Cannelloni UDP protocol, mDNS service discovery, and dynamic node ID allocation (DNA), with native FFI bindings to `libcanard`.
- **VHF Radio Control & Monitoring** — DroneCAN radio protocol with an interactive control dialog, map overlay widget, and favorite frequency management.
- **Engine & Airspeed Telemetry** — ICE monitoring (RPM, fuel, oil pressure/temperature, CHT, EGT) with segmented gauges and threshold alarms, plus DroneCAN IndicatedAirspeed (IAS) decoding.
- **Variometer (VSI)** — barometric and GPS-based vertical speed estimation with linear-regression smoothing and EMA filtering.
- **Multi-Source Traffic** — live traffic aggregation from Open Glider Network (OGN), PureTrack SSE/WebSocket, and local GDL90 receivers (SafeSky/Stratux/SkyEcho 2).
- **Collision Avoidance System (CAS)** — 3D threat-volume evaluation with kinematic position prediction and thermal co-circling suppression.

**Flight Data & Aeronautical Information**
- **Black Box Flight Logging** — automated flight recording, delta-compressed SQLite persistence, background statistics, crash recovery, and GPX export.
- **Flight Duration & Distance Tracking** — automatic takeoff/landing detection and GPS-noise-filtered distance accumulation.
- **Active Airspaces (AUP/UUP)** — real-time airspace activity from Slovak LzPS and Czech ŘLP AUP portals with MapLibre highlight layers.
- **Aeronautical Metadata** — OpenAIP airport/airspace synchronization, cached in SQLite, queried on map tap.
- **Pilot & Aircraft Management** — pilot/aircraft profiles with JSON persistence, PIN security, and dashboard integration.
- **Altitude Resolution & Terrain Elevation** — Web Mercator terrain tiles with bilinear interpolation, LRU caching, and Auto-QNH calibration via a 2D Extended Kalman Filter.

**UX & Platform**
- **Customizable Widgets & Layouts** — draggable/resizable overlay widgets and map telemetry overlays.
- **Multi-language Support** — English and Slovak.
- **Platform** — Android (currently the only supported target).

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev)
- **State Management**: [Riverpod](https://riverpod.dev) with code generation (`riverpod_generator`)
- **Models**: [Freezed](https://pub.dev/packages/freezed) / [json_serializable](https://pub.dev/packages/json_serializable)
- **Navigation**: [GoRouter](https://pub.dev/packages/go_router)
- **Database**: [SQLite](https://pub.dev/packages/sqlite3) (via `sqlite3`), [SharedPreferences](https://pub.dev/packages/shared_preferences)
- **Maps**: [MapLibre](https://pub.dev/packages/maplibre), [PMTiles](https://pub.dev/packages/pmtiles), [vector_tile](https://pub.dev/packages/vector_tile)
- **Networking**: [http](https://pub.dev/packages/http), [flutter_dotenv](https://pub.dev/packages/flutter_dotenv), [multicast_dns](https://pub.dev/packages/multicast_dns)
- **Native**: FFI bindings to [libcanard](https://github.com/DroneCAN/libcanard) (DroneCAN), [ffi](https://pub.dev/packages/ffi)
- **Device**: [geolocator](https://pub.dev/packages/geolocator), [sensors_plus](https://pub.dev/packages/sensors_plus), [wakelock_plus](https://pub.dev/packages/wakelock_plus), [package_info_plus](https://pub.dev/packages/package_info_plus), [url_launcher](https://pub.dev/packages/url_launcher), [share_plus](https://pub.dev/packages/share_plus)
- **Testing**: [mocktail](https://pub.dev/packages/mocktail), [fake_async](https://pub.dev/packages/fake_async)

## 📚 Technical Documentation

Detailed technical documentation covering the system architecture, mathematical equations, and key features can be found in the [documentation](documentation/README.md) directory. Topics include the [telemetry & network architecture](documentation/architecture/telemetry-architecture.md), [altitude resolution & terrain](documentation/architecture/altitude-resolution-and-terrain.md), [local data storage](documentation/architecture/local-data-storage.md), and feature deep-dives (navigation, traffic, CAS, vario, VHF radio, black-box logging, and more).

## ⚙️ Getting Started

### Prerequisites

Active development targets are **Android and Linux**. Web is out of scope:
we do not compile, test or maintain the web target.

- Flutter SDK 3.47 or newer (Dart 3.13 or newer)
- Android Studio / VS Code with Flutter extensions
- A C toolchain (for the native `libcanard` FFI bindings)

### Environment Setup

1.  **Environment Variables**: Create a `.env` file in the root directory (you can use `.env.example` as a template):
    ```bash
    cp .env.example .env
    ```
2.  **API Keys**: Set your keys in the `.env` file. `OPENAIP_API_KEY` is required for aeronautical data and map styles; `PURETRACK_KEY` enables the PureTrack traffic feed.
    ```env
    OPENAIP_API_KEY=your_key_here
    PURETRACK_KEY=your_puretrack_key_here
    ```

### Native Dependencies

This project uses `libcanard` as a Git submodule for parsing DroneCAN CAN frames via the Cannelloni bridge. When cloning the repository for the first time, you must initialize the submodules:
```bash
git submodule update --init --recursive
```

### Installation & Running

1.  **Fetch dependencies**:
    ```bash
    flutter pub get
    ```
2.  **Generate code** (for Riverpod, Freezed, and other generators):
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```
3.  **Run the application**:
    ```bash
    flutter run
    ```

UI code imports `package:material_ui/material_ui.dart` and
`package:cupertino_ui/cupertino_ui.dart` instead of Flutter's deprecated UI
libraries. Use `appLocalizationsDelegates` from `lib/l10n/localizations.dart`
when configuring an application. The SDK localization generator still emits a
legacy delegate list; `l10n.yaml` suppresses its deprecation diagnostics only in
generated files, while the application uses the migrated delegates.

### Android release

Release builds require `android/key.properties` and the referenced private
keystore. They never fall back to debug signing. See
[Android release and signing](documentation/android-release.md) for setup,
backup, APK verification, and future Google Play signing compatibility.

```bash
flutter build apk --release
```

### Linux release

Install a C/C++ development toolchain (including Clang), CMake, Ninja,
pkg-config, GTK 3 development headers and libepoxy development headers before
building. On Debian/Ubuntu the packages include `build-essential`, `clang`,
`cmake`, `ninja-build`, `pkg-config`, `libgtk-3-dev`, and **`libepoxy-dev`**.
Sentry's native transport also requires the libcurl development package
(`libcurl4-openssl-dev` on Debian/Ubuntu).

Build the desktop bundle:

```bash
flutter build linux --release
```

Launch `stork` from the bundle path printed by Flutter when the build completes.
Use that path for the target architecture (for example, `x64` or `arm64`).

Both window icon variants are embedded in the executable and switch with the
application's light/dark theme, including system theme changes when following
the system theme. GTK 3 exposes this window icon on X11/XWayland; native Wayland
uses the installed desktop entry's static icon. For an application-menu entry
and the dock icon on Wayland, install the bundled desktop entry and icon. From
the complete bundle directory at its permanent location, run:

```bash
mkdir -p "$HOME/.local/bin" "$HOME/.local/share/applications" \
  "$HOME/.local/share/icons/hicolor/512x512/apps"
ln -sfn "$PWD/stork" "$HOME/.local/bin/stork"
install -m 644 share/applications/com.inskycore.stork.desktop \
  "$HOME/.local/share/applications/"
install -m 644 share/icons/hicolor/512x512/apps/com.inskycore.stork.png \
  "$HOME/.local/share/icons/hicolor/512x512/apps/"
```

Ensure `$HOME/.local/bin` is in your desktop session's `PATH`. If you move the
bundle, update the symlink. A desktop session restart may be needed to refresh
the application menu and icon cache.

At runtime, Linux requires a **Vulkan 1.1-capable driver** for the bundled
MapLibre renderer to display the map. Install the Vulkan driver appropriate for
the machine's GPU; a working Flutter window alone does not establish map support.

Keep the complete `bundle` directory when copying the application; its `lib`
and `data` directories are required. Sensor availability is determined at runtime
on every platform. Missing or disconnected accelerometers/magnetometers use the
viewport orientation fallback and no compass heading; available data takes over
without restarting the application. Connections retry after 5 seconds, and
10 seconds of silence also triggers recovery. Attached USB devices still need a
driver/backend that exposes their data through a supported application source;
the operating system name is never used to decide whether a sensor is present.

On NVIDIA Linux desktops, Flutter 3.50.0 can shift and clip the entire application
surface by half the window dimensions. Flutter 3.50.1 includes the fix for
[Flutter #195885](https://github.com/flutter/flutter/issues/195885), as listed in
its [changelog](https://github.com/flutter/flutter/blob/3.50.1/CHANGELOG.md).
Changing map zoom or the Flutter widget layout does not fix that engine defect.

The Linux release was verified on KDE Wayland with an NVIDIA RTX 4060 using
Flutter 3.50.1 (2026-11-20): the loading screen cleared and the map, controls,
airspaces, airports and traffic filled the window with the default renderers.
Runtime sensor tests cover native channel setup, absence, connection, removal,
silent failure and reconnection, including fresh heading samples after a dropout.

## 📂 Project Structure

The project follows **Clean Architecture with Riverpod**, strictly three layers per feature: `data` → `domain` → `presentation`.

```text
lib/
├── core/                    # Shared infrastructure (router, theme, services, native, providers)
│   ├── native/              # FFI bindings to libcanard (DroneCAN)
│   ├── router/              # GoRouter configuration
│   ├── services/            # Cannelloni, mDNS, DNA, location, terrain, tile download, styles
│   ├── theme/               # Light/dark Material themes
│   └── utils/               # Geo, aviation math, time, number formatting
└── features/
    ├── map/                 # Map rendering, aircraft tracking, aeronautical metadata, AUP
    ├── telemetry/           # DroneCAN telemetry, vario, engine, airspeed, black box, traffic, VHF radio
    ├── navigation/          # Waypoint routing and navigation state
    ├── offline_maps/        # PMTiles offline region management and downloads
    └── settings/            # User preferences, pilot & aircraft profiles
```

- `src/native/`: Native C sources and the `libcanard` submodule.
- `assets/`: Vector styles, sprites, GeoJSON, fonts, and aircraft type icons.
- `documentation/`: Architecture and feature documentation.

## 📄 License

Stork is licensed under the **GNU General Public License v3.0 only (GPL-3.0-only)**.

You can redistribute it and/or modify it under the terms of version 3 of the GNU General Public License as published by the Free Software Foundation. **No later license versions apply** — the project is explicitly licensed under GPL v3 only (SPDX: `GPL-3.0-only`).

This program is distributed in the hope that it will be useful, but **WITHOUT ANY WARRANTY**; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the [LICENSE](LICENSE) file for the full license text.

> **Note:** The `src/native/libcanard` submodule is a third-party dependency and remains under its own license (MIT).
