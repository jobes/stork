import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/models/dronecan_message_log.dart';
import '../components/dronecan_message_details.dart';
import '../providers/dronecan_messages_provider.dart';

class DroneCanMessagesPage extends ConsumerStatefulWidget {
  const DroneCanMessagesPage({super.key});
  @override
  ConsumerState<DroneCanMessagesPage> createState() =>
      _DroneCanMessagesPageState();
}

class _DroneCanMessagesPageState extends ConsumerState<DroneCanMessagesPage> {
  final _scroll = ScrollController();
  final _horizontalScroll = ScrollController();
  late final TextEditingController _message, _source, _destination;
  bool _following = true, _scheduled = false;
  List<int> _visibleSequences = [];
  bool? _filtersExpanded;
  double get _textScale =>
      math.max(1.0, MediaQuery.textScalerOf(context).scale(14) / 14);
  double get _rowHeight => 64.0 * _textScale;
  static const _widths = [120.0, 80.0, 96.0, 76.0, 360.0, 112.0];

  @override
  void initState() {
    super.initState();
    final f = ref.read(droneCanMessagesProvider.notifier).log.filter;
    _message = TextEditingController(text: f.message);
    _source = TextEditingController(text: f.source);
    _destination = TextEditingController(text: f.destination);
    _scroll.addListener(() {
      if (!_scroll.hasClients) return;
      final following = _scroll.position.extentAfter < 24;
      if (following != _following) setState(() => _following = following);
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    _horizontalScroll.dispose();
    _message.dispose();
    _source.dispose();
    _destination.dispose();
    super.dispose();
  }

  void _filter() {
    ref
        .read(droneCanMessagesProvider.notifier)
        .filter(
          DroneCanMessageFilter(
            message: _message.text,
            source: _source.text,
            destination: _destination.text,
          ),
        );
    _visibleSequences = [];
    _following = true;
  }

  void _follow() {
    setState(() => _following = true);
    if (_scroll.hasClients) _scroll.jumpTo(_scroll.position.maxScrollExtent);
  }

  void _position(List<DroneCanLogEntry> rows) {
    final ids = rows.map((e) => e.sequence).toList(growable: false);
    if (_scheduled ||
        (ids.length == _visibleSequences.length &&
            (ids.isEmpty ||
                ids.first == _visibleSequences.first &&
                    ids.last == _visibleSequences.last))) {
      return;
    }
    final previous = _visibleSequences;
    final rowHeight = _rowHeight;
    int? anchor;
    var withinRow = 0.0;
    if (previous.isNotEmpty && _scroll.hasClients) {
      final index = (_scroll.offset / rowHeight).floor().clamp(
        0,
        previous.length - 1,
      );
      anchor = previous[index];
      withinRow = _scroll.offset - index * rowHeight;
    }
    _visibleSequences = ids;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (!mounted || !_scroll.hasClients) return;
      if (_following) {
        _scroll.jumpTo(_scroll.position.maxScrollExtent);
      } else if (anchor != null && ids.isNotEmpty) {
        final index = ids.indexOf(anchor);
        _scroll.jumpTo(
          (index < 0 ? 0.0 : index * rowHeight + withinRow).clamp(
            0.0,
            _scroll.position.maxScrollExtent,
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(droneCanMessagesProvider);
    final controller = ref.read(droneCanMessagesProvider.notifier);
    final log = controller.log, l10n = AppLocalizations.of(context)!;
    final rows = log.visible;
    final filtersExpanded =
        _filtersExpanded ?? MediaQuery.sizeOf(context).height > 500;
    _position(rows);
    final time = DateFormat('HH:mm:ss.SSS', l10n.localeName);
    return LayoutBuilder(
      builder: (context, pageConstraints) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: pageConstraints.maxHeight * .65,
            ),
            child: SingleChildScrollView(
              key: const ValueKey('messages-controls-scroll'),
              primary: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        FilledButton.icon(
                          onPressed: () {
                            if (log.paused) {
                              _visibleSequences = [];
                              _following = true;
                            }
                            controller.toggle();
                          },
                          icon: Icon(
                            log.paused ? Icons.play_arrow : Icons.pause,
                          ),
                          label: Text(
                            log.paused
                                ? l10n.dronecanMessagesStart
                                : l10n.dronecanMessagesStop,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: () => setState(
                            () => _filtersExpanded = !filtersExpanded,
                          ),
                          icon: const Icon(Icons.filter_list),
                          label: Text(l10n.dronecanMessagesFilters),
                        ),
                        Text(
                          l10n.dronecanMessagesCount(
                            rows.length,
                            log.entries.length,
                          ),
                        ),
                        if (!_following)
                          TextButton.icon(
                            onPressed: _follow,
                            icon: const Icon(Icons.vertical_align_bottom),
                            label: Text(l10n.dronecanMessagesLatest),
                          ),
                      ],
                    ),
                    if (filtersExpanded) const SizedBox(height: 12),
                    if (filtersExpanded)
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final wide = constraints.maxWidth >= 680;
                          final width = wide
                              ? (constraints.maxWidth - 24) / 3
                              : (constraints.maxWidth - 12) / 2;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              SizedBox(
                                width: wide ? width : constraints.maxWidth,
                                child: TextField(
                                  key: const ValueKey(
                                    'messages-filter-message',
                                  ),
                                  controller: _message,
                                  onChanged: (_) => _filter(),
                                  decoration: InputDecoration(
                                    labelText: l10n.dronecanMessagesFilter,
                                    hintText: l10n.dronecanMessagesFilterHint,
                                    border: const OutlineInputBorder(),
                                    suffixIcon: _message.text.isEmpty
                                        ? null
                                        : IconButton(
                                            tooltip: l10n
                                                .dronecanMessagesClearFilter,
                                            onPressed: () {
                                              _message.clear();
                                              _filter();
                                            },
                                            icon: const Icon(Icons.clear),
                                          ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width,
                                child: TextField(
                                  key: const ValueKey('messages-filter-source'),
                                  controller: _source,
                                  onChanged: (_) => _filter(),
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    labelText:
                                        '${l10n.dronecanMessagesSourceColumn} ID',
                                    hintText: '0–127',
                                    border: const OutlineInputBorder(),
                                    errorText: log.filter.validSource
                                        ? null
                                        : l10n.dronecanMessagesInvalidNode,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width,
                                child: TextField(
                                  key: const ValueKey(
                                    'messages-filter-destination',
                                  ),
                                  controller: _destination,
                                  onChanged: (_) => _filter(),
                                  decoration: InputDecoration(
                                    labelText:
                                        '${l10n.dronecanMessagesDestinationColumn} ID',
                                    hintText:
                                        l10n.dronecanMessagesDestinationHint,
                                    border: const OutlineInputBorder(),
                                    errorText: log.filter.validDestination
                                        ? null
                                        : l10n.dronecanMessagesInvalidDestination,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    if (controller.failed)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(l10n.dronecanMessagesUnavailable),
                      ),
                    if (log.discarded > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          l10n.dronecanMessagesDiscarded(log.discarded),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: rows.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        log.entries.isEmpty
                            ? (log.paused
                                  ? l10n.dronecanMessagesPaused
                                  : l10n.dronecanMessagesWaiting)
                            : l10n.dronecanMessagesNoMatch,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final widths = _widths
                          .map((w) => w * _textScale)
                          .toList();
                      final naturalWidth = widths.reduce((a, b) => a + b);
                      final tableWidth = math.max(
                        constraints.maxWidth,
                        naturalWidth,
                      );
                      widths[4] += tableWidth - naturalWidth;
                      Widget cells(List<Widget> values) => Row(
                        children: [
                          for (var i = 0; i < values.length; i++)
                            SizedBox(
                              width: widths[i],
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                child: values[i],
                              ),
                            ),
                        ],
                      );
                      return Scrollbar(
                        controller: _horizontalScroll,
                        thumbVisibility: true,
                        notificationPredicate: (n) =>
                            n.metrics.axis == Axis.horizontal,
                        child: SingleChildScrollView(
                          controller: _horizontalScroll,
                          scrollDirection: Axis.horizontal,
                          child: SizedBox(
                            width: tableWidth,
                            child: Column(
                              children: [
                                if (constraints.maxHeight >= 80 * _textScale)
                                  Container(
                                    height: 48 * _textScale,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .surfaceContainerHighest,
                                    child: DefaultTextStyle(
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge!,
                                      child: cells([
                                        Text(l10n.dronecanMessagesTime),
                                        Text(l10n.dronecanMessagesSourceColumn),
                                        Text(
                                          l10n.dronecanMessagesDestinationColumn,
                                        ),
                                        const Text('ID'),
                                        Text(l10n.dronecanMessagesName),
                                        Text(l10n.dronecanMessagesKind),
                                      ]),
                                    ),
                                  ),
                                Expanded(
                                  child: Scrollbar(
                                    controller: _scroll,
                                    child: ListView.builder(
                                      controller: _scroll,
                                      itemExtent: _rowHeight,
                                      itemCount: rows.length,
                                      itemBuilder: (context, index) {
                                        final entry = rows[index],
                                            t = entry.transfer;
                                        return Material(
                                          key: ValueKey(
                                            'message-${entry.sequence}',
                                          ),
                                          color: index.isEven
                                              ? Theme.of(context)
                                                    .colorScheme
                                                    .surface
                                              : Theme.of(context)
                                                    .colorScheme
                                                    .surfaceContainerLow,
                                          child: InkWell(
                                            onTap: () =>
                                                showDroneCanMessageDetailsDialog(
                                                  context,
                                                  entry: entry,
                                                  details: controller.decode(
                                                    entry,
                                                  ),
                                                ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border(
                                                  bottom: BorderSide(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .outlineVariant,
                                                  ),
                                                ),
                                              ),
                                              child: cells([
                                                Text(
                                                  time.format(t.receivedAt),
                                                  style: const TextStyle(
                                                    fontFeatures: [
                                                      FontFeature.tabularFigures(),
                                                    ],
                                                  ),
                                                ),
                                                Text('${t.sourceNodeId}'),
                                                Text(
                                                  t.destinationNodeId
                                                          ?.toString() ??
                                                      l10n.dronecanMessagesBroadcastDestination,
                                                ),
                                                Text('${t.dataTypeId}'),
                                                Text(
                                                  entry.name ??
                                                      l10n.dronecanMessagesUnknown,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                Text(
                                                  droneCanKindLabel(
                                                    t.kind,
                                                    l10n,
                                                  ),
                                                  maxLines: 2,
                                                ),
                                              ]),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
