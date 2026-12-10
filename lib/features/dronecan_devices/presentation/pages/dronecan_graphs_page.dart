import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/native/dronecan/ice_status.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../map/presentation/components/dialogs/base_details_dialog.dart';
import '../../domain/models/dronecan_graph.dart';
import '../components/dronecan_time_chart.dart';
import '../components/dronecan_chart_gestures.dart';
import '../providers/dronecan_graph_provider.dart';

class DroneCanGraphsPage extends ConsumerStatefulWidget {
  const DroneCanGraphsPage({super.key});
  @override
  ConsumerState<DroneCanGraphsPage> createState() => _DroneCanGraphsPageState();
}

class _DroneCanGraphsPageState extends ConsumerState<DroneCanGraphsPage> {
  String? _sourceKey, _parameterName, _axisKey;
  DateTime? _gestureEnd;
  double _gestureSeconds = 30;
  Offset _gestureFocal = Offset.zero;
  Offset _gesturePan = Offset.zero;
  DroneCanGraphRange? _gestureY;
  DroneCanGraphSeries? _gestureAxis;

  @override
  Widget build(BuildContext context) {
    ref.watch(droneCanGraphProvider);
    final controller = ref.read(droneCanGraphProvider.notifier);
    final history = controller.history;
    final viewport = controller.viewport;
    final l10n = AppLocalizations.of(context)!;
    final sources = history.sources.values.toList()
      ..sort((a, b) => a.label.compareTo(b.label));
    final source = sources.where((s) => s.key == _sourceKey).firstOrNull;
    final parameter = source?.values
        .where((p) => p.name == _parameterName)
        .firstOrNull;
    final axis =
        history.series.where((s) => s.key == _axisKey).firstOrNull ??
        history.series.firstOrNull;
    final canAdd =
        source != null &&
        parameter != null &&
        !history.contains(source, parameter) &&
        history.series.length < DroneCanGraphHistory.maxSeries;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (controller.failed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(l10n.dronecanGraphUnavailable),
                ),
              if (sources.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(l10n.dronecanGraphWaiting),
                ),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 760;
                  final width = wide
                      ? (constraints.maxWidth - 180) / 2
                      : constraints.maxWidth;
                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: width,
                        child: DropdownButtonFormField<String>(
                          key: ValueKey('source-${source?.key}'),
                          initialValue: source?.key,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: l10n.dronecanGeneratorType,
                            border: const OutlineInputBorder(),
                          ),
                          items: [
                            for (final s in sources)
                              DropdownMenuItem(
                                value: s.key,
                                child: Text(
                                  _sourceLabel(context, s),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: sources.isEmpty
                              ? null
                              : (value) => setState(() {
                                  _sourceKey = value;
                                  _parameterName = null;
                                }),
                        ),
                      ),
                      SizedBox(
                        width: width,
                        child: DropdownButtonFormField<String>(
                          key: ValueKey(
                            'parameter-${source?.key}-${parameter?.name}',
                          ),
                          initialValue: parameter?.name,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: l10n.dronecanGraphParameter,
                            border: const OutlineInputBorder(),
                          ),
                          items: [
                            for (final p
                                in source?.values ?? <DroneCanGraphValue>[])
                              DropdownMenuItem(
                                value: p.name,
                                child: Text(
                                  p.label,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                          ],
                          onChanged: source == null
                              ? null
                              : (value) =>
                                    setState(() => _parameterName = value),
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: canAdd
                            ? () {
                                controller.add(source, parameter);
                                _axisKey = '${source.key}/${parameter.name}';
                              }
                            : null,
                        icon: const Icon(Icons.add),
                        label: Text(l10n.dronecanGraphAdd),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (viewport.live)
                    TextButton.icon(
                      onPressed: controller.pause,
                      icon: const Icon(Icons.pause),
                      label: Text(l10n.dronecanGraphPause),
                    )
                  else
                    FilledButton.tonalIcon(
                      onPressed: () => _live(controller),
                      icon: const Icon(Icons.play_arrow),
                      label: Text(l10n.dronecanGraphLive),
                    ),
                  IconButton(
                    tooltip: l10n.dronecanGraphZoomIn,
                    onPressed: () => _zoom(controller, .5),
                    icon: const Icon(Icons.zoom_in),
                  ),
                  IconButton(
                    tooltip: l10n.dronecanGraphZoomOut,
                    onPressed: () => _zoom(controller, 2),
                    icon: const Icon(Icons.zoom_out),
                  ),
                  TextButton.icon(
                    onPressed: () => _live(controller),
                    icon: const Icon(Icons.restart_alt),
                    label: Text(l10n.dronecanGraphReset),
                  ),
                  Text(
                    '${viewport.seconds.toStringAsFixed(viewport.seconds < 10 ? 1 : 0)} s',
                  ),
                ],
              ),
              Card(
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 12, 12, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (axis != null)
                        Padding(
                          padding: const EdgeInsets.only(left: 12, bottom: 8),
                          child: Text(
                            '${_sourceLabel(context, axis.source)} · ${axis.parameter.label}',
                            style: TextStyle(
                              color: Color(axis.color),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final height = MediaQuery.sizeOf(context).width < 600
                              ? 280.0
                              : 360.0;
                          final plotWidth = math.max(
                            1.0,
                            constraints.maxWidth -
                                DroneCanTimeChart.left -
                                DroneCanTimeChart.right,
                          );
                          final plotHeight =
                              height -
                              DroneCanTimeChart.top -
                              DroneCanTimeChart.bottom;
                          return Listener(
                            onPointerSignal: (event) {
                              if (event is PointerScrollEvent) {
                                GestureBinding.instance.pointerSignalResolver
                                    .register(event, (_) {
                                      final focal =
                                          ((event.localPosition.dx -
                                                      DroneCanTimeChart.left) /
                                                  plotWidth)
                                              .clamp(0.0, 1.0);
                                      controller.navigate(
                                        anchorEnd: viewport.end,
                                        anchorSeconds: viewport.seconds,
                                        scale: math.exp(
                                          -event.scrollDelta.dy * .002,
                                        ),
                                        panFraction: 0,
                                        focalFraction: focal,
                                      );
                                    });
                              }
                            },
                            child: DroneCanChartGestures(
                              key: const ValueKey('dronecan-time-chart'),
                              onScaleStart: (d) {
                                _gestureEnd = viewport.end;
                                _gestureSeconds = viewport.seconds;
                                _gestureFocal = d.localFocalPoint;
                                _gesturePan = Offset.zero;
                                _gestureY = axis?.manualRange;
                                _gestureAxis = axis;
                                controller.pause();
                              },
                              onScaleUpdate: (d) {
                                final gestureEnd = _gestureEnd;
                                if (gestureEnd == null) return;
                                _gesturePan += d.focalPointDelta;
                                DroneCanGraphRange? range;
                                if (_gestureY case final y?
                                    when identical(axis, _gestureAxis)) {
                                  final span = (y.max - y.min) / d.scale;
                                  final fraction =
                                      ((_gestureFocal.dy -
                                                  DroneCanTimeChart.top) /
                                              plotHeight)
                                          .clamp(0.0, 1.0);
                                  final max =
                                      y.max +
                                      (span - (y.max - y.min)) * fraction +
                                      _gesturePan.dy / plotHeight * span;
                                  final min = max - span;
                                  if (min.isFinite &&
                                      max.isFinite &&
                                      min < max &&
                                      span.isFinite) {
                                    range = DroneCanGraphRange(min, max);
                                  }
                                }
                                controller.navigate(
                                  anchorEnd: gestureEnd,
                                  anchorSeconds: _gestureSeconds,
                                  scale: d.scale,
                                  panFraction: _gesturePan.dx / plotWidth,
                                  focalFraction:
                                      ((_gestureFocal.dx -
                                                  DroneCanTimeChart.left) /
                                              plotWidth)
                                          .clamp(0.0, 1.0),
                                  axis: axis,
                                  range: range,
                                );
                              },
                              child: SizedBox(
                                height: height,
                                child: Stack(
                                  children: [
                                    Positioned.fill(
                                      child: DroneCanTimeChart(
                                        series: history.series,
                                        axis: axis,
                                        viewport: viewport,
                                        timeLabel: l10n.dronecanGraphTime,
                                      ),
                                    ),
                                    if (history.series.isEmpty)
                                      Center(
                                        child: Padding(
                                          padding: const EdgeInsets.all(40),
                                          child: Text(
                                            l10n.dronecanGraphEmpty,
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ),
                                    if (history.series.isNotEmpty &&
                                        history.series.every(
                                          (s) => s.points.isEmpty,
                                        ))
                                      Center(
                                        child: Text(
                                          l10n.dronecanGraphAwaitingValues,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.dronecanGraphHint,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              for (final line in history.series)
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: identical(axis, line)
                          ? Color(line.color)
                          : Colors.transparent,
                    ),
                  ),
                  child: ListTile(
                    onTap: () => setState(() => _axisKey = line.key),
                    leading: IconButton(
                      tooltip: l10n.dronecanGraphColor,
                      onPressed: () => _color(controller, line),
                      icon: Icon(Icons.circle, color: Color(line.color)),
                    ),
                    title: Text(line.parameter.label),
                    subtitle: Text(
                      '${_sourceLabel(context, line.source)}\n${_rangeLabel(line, viewport, l10n)}',
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: l10n.dronecanGraphRange,
                          onPressed: () {
                            setState(() => _axisKey = line.key);
                            _range(controller, line);
                          },
                          icon: const Icon(Icons.tune),
                        ),
                        IconButton(
                          tooltip: l10n.dronecanGraphRemove,
                          onPressed: () => controller.remove(line),
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                  ),
                ),
              if (history.series.length >= DroneCanGraphHistory.maxSeries)
                Text(l10n.dronecanGraphLimit),
            ],
          ),
        ),
      ),
    );
  }

  String _sourceLabel(BuildContext context, DroneCanGraphFrame source) {
    final name = switch (source.typeId) {
      IceStatus.messageId => AppLocalizations.of(
        context,
      )!.dronecanGraphEngineStatus,
      _ => source.name,
    };
    return '$name (${source.typeId}) · Node ${source.nodeId}'
        '${source.instance.isEmpty ? '' : ' · ${source.instance}'}';
  }

  String _rangeLabel(
    DroneCanGraphSeries line,
    DroneCanGraphViewport viewport,
    AppLocalizations l10n,
  ) {
    final range = line.range(viewport.start, viewport.end);
    return 'Y: ${formatGraphNumber(range.min, span: range.max - range.min)} … ${formatGraphNumber(range.max, span: range.max - range.min)} ${line.parameter.unit} · ${line.manualRange == null ? l10n.dronecanGraphAuto : l10n.dronecanGraphManual}';
  }

  void _live(DroneCanGraph controller) {
    _gestureEnd = null;
    _gestureY = null;
    _gestureAxis = null;
    controller.live();
  }

  void _zoom(DroneCanGraph controller, double factor) {
    final v = controller.viewport;
    controller.navigate(
      anchorEnd: v.end,
      anchorSeconds: v.seconds,
      scale: 1 / factor,
      panFraction: 0,
    );
  }

  Future<void> _color(
    DroneCanGraph controller,
    DroneCanGraphSeries line,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final color = await showDialog<int>(
      context: context,
      builder: (context) => BaseDetailsDialog(
        title: Text(l10n.dronecanGraphColor),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < DroneCanGraphHistory.colors.length; i++)
              IconButton.filledTonal(
                tooltip: '${l10n.dronecanGraphColor} ${i + 1}',
                onPressed: () =>
                    Navigator.pop(context, DroneCanGraphHistory.colors[i]),
                icon: Icon(
                  Icons.circle,
                  color: Color(DroneCanGraphHistory.colors[i]),
                  size: 32,
                ),
              ),
          ],
        ),
      ),
    );
    if (color != null && mounted) {
      controller.setColor(line, color);
    }
  }

  Future<void> _range(
    DroneCanGraph controller,
    DroneCanGraphSeries line,
  ) async {
    final result = await showDialog<({bool auto, double min, double max})>(
      context: context,
      builder: (context) => _RangeDialog(
        range: line.range(controller.viewport.start, controller.viewport.end),
        auto: line.manualRange == null,
        parameter: line.parameter.label,
      ),
    );
    if (result != null && mounted) {
      controller.setRange(
        line,
        result.auto ? null : DroneCanGraphRange(result.min, result.max),
      );
    }
  }
}

class _RangeDialog extends StatefulWidget {
  const _RangeDialog({
    required this.range,
    required this.auto,
    required this.parameter,
  });
  final DroneCanGraphRange range;
  final bool auto;
  final String parameter;
  @override
  State<_RangeDialog> createState() => _RangeDialogState();
}

class _RangeDialogState extends State<_RangeDialog> {
  late final _min = TextEditingController(text: widget.range.min.toString());
  late final _max = TextEditingController(text: widget.range.max.toString());
  late bool _auto = widget.auto;
  bool _invalid = false;
  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BaseDetailsDialog(
      title: Text(l10n.dronecanGraphRange),
      showCloseButton: false,
      child: SizedBox(
        width: 360,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(widget.parameter),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.dronecanGraphAuto),
                value: _auto,
                onChanged: (v) => setState(() {
                  _auto = v;
                  _invalid = false;
                }),
              ),
              TextField(
                controller: _min,
                enabled: !_auto,
                decoration: InputDecoration(labelText: l10n.dronecanGraphMin),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _max,
                enabled: !_auto,
                decoration: InputDecoration(labelText: l10n.dronecanGraphMax),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
              ),
              if (_invalid)
                Text(
                  l10n.dronecanGraphInvalidRange,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              const SizedBox(height: 16),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(l10n.cancel),
                    ),
                    FilledButton(
                      onPressed: () {
                        double? parse(String s) =>
                            double.tryParse(s.trim().replaceAll(',', '.'));
                        final min = parse(_min.text), max = parse(_max.text);
                        if (!_auto &&
                            (min == null ||
                                max == null ||
                                !min.isFinite ||
                                !max.isFinite ||
                                min >= max ||
                                !(max - min).isFinite)) {
                          setState(() => _invalid = true);
                          return;
                        }
                        Navigator.pop(context, (
                          auto: _auto,
                          min: min ?? 0,
                          max: max ?? 1,
                        ));
                      },
                      child: Text(l10n.save),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
