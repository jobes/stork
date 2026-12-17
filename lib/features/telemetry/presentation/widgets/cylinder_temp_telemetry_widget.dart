import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../settings/domain/models/range_thresholds.dart';
import '../../../settings/domain/models/temperature_unit.dart';
import '../../../settings/presentation/providers/settings_provider.dart';
import '../../domain/models/telemetry_instrument.dart';
import '../providers/instrument_status_provider.dart';
import '../providers/telemetry_provider.dart';
import 'telemetry_card.dart';
import 'map_telemetry_palette.dart';
import 'segmented_gauge_painter.dart';

class CylinderTempTelemetryWidget extends ConsumerWidget {
  const CylinderTempTelemetryWidget({super.key});

  static const double _horizontalPadding = 6.0;

  static double _columnWidth(int channelCount) =>
      channelCount <= 2 ? 36.0 : 28.0;

  static double _contentWidth(int channelCount) =>
      channelCount * _columnWidth(channelCount) + 12.0;

  static double naturalWidth(int channelCount, double scale) =>
      (_contentWidth(channelCount) + 2 * _horizontalPadding) * scale +
      2 * TelemetryCard.defaultBorderWidth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cylinderHeadTemperatures = ref.watch(
      telemetryProvider.select((t) => t.cylinderHeadTemperatures),
    );
    final disableAnimations = ref.watch(
      disableTelemetryAnimationsProvider.select(
        (m) => m[TelemetryField.cylinderHeadTemperature] ?? false,
      ),
    );
    final settings = ref.watch(appSettingsProvider).value;
    final l10n = AppLocalizations.of(context)!;
    final fontScale = (settings?.mapControlScale ?? 1.0).toDouble();

    final tempUnit = settings?.temperatureUnit ?? TemperatureUnit.celsius;

    // CHT thresholds loaded from settings
    final thresholds = TelemetryInstrument.cylinderTemperature.thresholds(
      settings,
    );

    final double maxVisualK = settings?.chtMaxRange ?? 433.15; // 160 °C
    final double minVisualK = thresholds.inactiveMax ?? 323.15; // 50 °C

    final isChtSupported = ref.watch(
      telemetryProvider.select((t) => t.isChtSupported),
    );

    final chts = cylinderHeadTemperatures;
    if (!isChtSupported || chts.isEmpty) {
      return const SizedBox.shrink();
    }

    final worstState = ref.watch(
      instrumentStatusProvider(TelemetryInstrument.cylinderTemperature)
          .select((status) => status.cardState),
    );

    final palette = MapTelemetryPalette.of(context);
    final isDark = palette.isDark;
    final defaultTextColor = palette.label;

    // Dynamically calculate column layout sizes
    final double colWidth = _columnWidth(chts.length) * fontScale;

    return TelemetryCard(
      state: worstState,
      disableAnimations: disableAnimations,
      padding: EdgeInsets.symmetric(
        horizontal: _horizontalPadding * fontScale,
        vertical: 8.0 * fontScale,
      ),
      child: SizedBox(
        width: _contentWidth(chts.length) * fontScale,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              l10n.cylinderHeadTemperatureShort.toUpperCase(),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.0 * fontScale,
                fontWeight: FontWeight.bold,
                color: defaultTextColor,
                letterSpacing: 0.0,
              ),
            ),
            SizedBox(height: 6 * fontScale),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(chts.length, (index) {
                final double? rawTemp = chts[index];
                final ThresholdState tempState = rawTemp != null
                    ? thresholds.evaluate(rawTemp)
                    : ThresholdState.maxError;

                final String valueStr = rawTemp != null
                    ? tempUnit.convertFromKelvin(rawTemp).toStringAsFixed(0)
                    : '---';

                final bool isAbnormal =
                    tempState != ThresholdState.operational &&
                    tempState != ThresholdState.inactive;

                return SizedBox(
                  width: colWidth,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Thermometer Gauge
                      SizedBox(
                        width: 24 * fontScale,
                        height: 80 * fontScale,
                        child: rawTemp != null
                            ? TweenAnimationBuilder<double>(
                                tween: Tween<double>(
                                  begin: rawTemp,
                                  end: rawTemp,
                                ),
                                duration: disableAnimations
                                    ? Duration.zero
                                    : const Duration(milliseconds: 300),
                                curve: Curves.easeOut,
                                builder: (context, animTemp, child) {
                                  return CustomPaint(
                                    painter: SegmentedGaugePainter(
                                      currentValue: animTemp,
                                      minValue: minVisualK,
                                      maxValue: maxVisualK,
                                      thresholds: thresholds,
                                      isDark: isDark,
                                      pointerThickness: 3.0,
                                      pointerOverflow: 6.0,
                                      tickLength: 1.5,
                                    ),
                                  );
                                },
                              )
                            : Center(
                                child: Icon(
                                  Icons.error_outline,
                                  size: 20 * fontScale,
                                  color: isDark
                                      ? Colors.redAccent.shade200
                                      : Colors.red.shade600,
                                ),
                              ),
                      ),
                      SizedBox(height: 6 * fontScale),
                      // Digital reading below the thermometer
                      SizedBox(
                        height: 20 * fontScale,
                        child: Center(
                          child: Text(
                            valueStr,
                            style: TextStyle(
                              fontSize: (isAbnormal ? 15.0 : 13.0) * fontScale,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'monospace',
                              color: rawTemp == null
                                  ? palette.label
                                  : palette.value,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
