# Local visual regression tests

From the project root, run the visual checks.

```sh
python3 tools/visual_tests.py check
```

Open `build/visual-tests/index.html` for a searchable, offline gallery. Click
an image to enlarge it. No login, server, Git command or upload is involved.
The runner exits nonzero on test failure and preserves the Flutter log.

## Coverage

| Device | Logical pixels / PNG pixels (DPR 1) |
| --- | --- |
| Phone portrait | 412 x 892 |
| Phone landscape | 892 x 412 |
| Tablet portrait | 800 x 1280 |
| Tablet landscape | 1280 x 800 |

The English-language scenarios cover both themes and all four sizes for the map drawer, Settings, Map, Units and limits, Traffic and alerts,
Instruments and connection, bottom scroll positions
on Map/Flight/Traffic, the map-layout reset confirmation, TelemetryCard states,
and the collision banner. Four additional phone cases cover the collision
banner at the maximum map font size in both orientations and themes. Banner tests
also check localized distances at 999 m, 1,000 m and 1,200 m. The Map widgets
section renders the actual flight, navigation, engine and radio widgets in both
themes across all four viewports. It also covers missing telemetry and enlarged
flight widgets (2× map font size) on a portrait phone. These are component
captures without the live map or the user's saved widget positions. Top/bottom
captures do not cover every intermediate scroll position of the long Flight
settings page.

Map search captures the open panel, grouped results, and empty and failed town
searches on phones and a tablet in English. The loading and error
captures simulate the space occupied by the keyboard on a landscape phone
with 19 airport matches. The tests verify that the Photon status and local
results remain visible together.

Flight forecast has **128 English-language captures**, covering both themes and
all four viewports. The sixteen scenarios show the route list with wind-adjusted
times, the navigation widget, the map point menu, route point weather, QNH/QFE,
a missing terrain reference, an unavailable forecast, the waypoint altitude
editor, the navigation weather summary and the aircraft's cruising speed and
default forecast altitude, the orange navigation warning, the map weather alert
dialog with the stale-forecast condition and its refresh action, the aircraft
weather limits and the navigation warning details with locations and thresholds,
plus independent wind units in m/s. Longer dialogs have separate top and scrolled
captures. The fixtures use a fixed route, forecast date, wind, gusts and pressure.
They exercise the actual screens and dialogs with provider overrides.

Data sources has **52 English-language captures**: all five sections and the bottom of the page in both
themes and all four viewports, plus loading and unavailable online logos on a
portrait phone in both themes. Logo requests use a synthetic PNG fixture or
controlled pending/failed responses; no provider images are downloaded. The
Settings references also include the entry to the data sources screen.

DroneCAN has **8 English-language captures** of the connection Overview and
**40 English-language captures** of the generator: idle, one repeat, two repeats
alongside a manually sent third message, complete engine Status 1120 and its
per-cylinder blocks, with the global Stop all strip where applicable, in both
themes and all four viewports.
The connection and message data are fixtures; no real messages are sent.
Separate interaction tests cover Slovak labels and enlarged text on a compact
phone, as well as stopping above an open node dialog without closing it.


File editors add **56 reference images from 32 tests**, using the real AppTheme
in both themes and all four sizes. They cover text, hex, scrolled hex, a populated
mixed-type NPY table, invalid NPY cell color without error text, an empty table
and invalid blank-row inputs. The portrait phone/tablet cases and wide landscape
layout cover the shared header, editor tabs, action bars, square full-height
cells and add-row action. The scrolled hex uses a 1 KiB in-memory file so both
small and large viewports have content to scroll. A deterministic cursor prevents
blink-phase differences in focused input captures.

These scenarios use the same in-memory file transport as the editor interaction
tests, with generated typed records and fixed text/byte fixtures. No gateway,
native CAN, external files or user settings are accessed. They are registered in
`test/visual/stork_visual_test.dart` through `dronecan_file_visuals.dart`, so the
standard check command and offline gallery include them automatically.
For a focused comparison without updating references:

```sh
flutter test --no-pub test/visual/stork_visual_test.dart --plain-name dronecan_file_
```


The fixtures replace profile, settings, discovery, gateway, authentication
and collision inputs. They never read real preferences or use GPS, network,
credentials or avionics. System text scaling is fixed at 1.0. These are rendered Flutter widgets,
not Android device screenshots; keyboards, system bars, physical rendering,
real map tiles and large-text accessibility need separate device review.

## References and differences

- References: `test/visual/goldens/*.png`.
- Fresh captures on every run: `build/visual-tests/current/*.png`.
- Failed comparisons: `test/visual/failures/*_isolatedDiff.png` and
  `*_maskedDiff.png` (plus master/test images); shown in the gallery.
- Log and SDK metadata: `build/visual-tests/test.log` and `environment.json`.

The initial reference set captures the current implementation. It is ready
for human review and does not imply that the design has been approved.
After reviewing an intentional visual change, update explicitly:

```sh
python3 tools/visual_tests.py update
python3 tools/visual_tests.py check
```

`check` never overwrites references. `update` deliberately replaces them.
A failed capture is listed as missing, not silently treated as a pass.
The runner clears only its previous generated capture/failure PNGs per run.
Use `--report-dir /absolute/path` to export a standalone HTML gallery elsewhere.
Use `--flutter /path/to/flutter` or FLUTTER_BIN to select an SDK.

## Reproducibility

References refreshed on Linux using Flutter 3.50.1 / Dart 3.14.0 and
material_ui 1.12.0, including its default 32% Material 3 modal scrim
([upstream change](https://flutter.googlesource.com/mirrors/packages/%2B/c18e1b2bef3a1dce4c4f411242dfc403a3a4b6b8)).
Use the same OS and SDK
for exact pixel comparisons; a changed renderer can require reviewed reference
updates. Roboto and Material Icons are frozen under `test/visual/fonts`, with
their licenses, so no font downloads are needed. The app-bar title explicitly
uses Roboto and the custom threshold labels inherit the theme's font; these
avoid the square fallback glyphs used by the test engine for unspecified fonts.

The tests use Flutter's built-in matchesGoldenFile and LocalFileComparator:
https://api.flutter.dev/flutter/flutter_test/matchesGoldenFile.html

They are tagged `visual`. Run just these with `flutter test test/visual`, or
exclude them from an unrelated quick suite using `flutter test --exclude-tags visual`.
No CI configuration has been changed.

DroneCAN graphs include deterministic received RPM/CHT curves, independent Y
ranges and series controls in phone/tablet portrait/landscape and both themes.

DroneCAN Messages fixtures cover the chronological receive table and filters,
message details and per-cylinder decoded fields in both themes and all device sizes.

Drawer captures freeze the clock at 16 November 2026, with the offline map
fixture downloaded on 6 November 2026. This fixes both the displayed date and
the 30-day stale-map color. Each drawer scenario uses a simulated ambient date
in 2036 and asserts the fixture's fresh-map subtitle color to catch clock leaks.
