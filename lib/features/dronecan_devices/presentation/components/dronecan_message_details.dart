import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/models/dronecan_transfer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/models/dronecan_message_log.dart';

String droneCanKindLabel(DroneCanTransferKind kind, AppLocalizations l10n) =>
    switch (kind) {
      DroneCanTransferKind.broadcast => l10n.dronecanMessagesBroadcast,
      DroneCanTransferKind.request => l10n.dronecanMessagesRequest,
      DroneCanTransferKind.response => l10n.dronecanMessagesResponse,
    };

class DroneCanMessageDetailsDialog extends StatelessWidget {
  const DroneCanMessageDetailsDialog({
    super.key,
    required this.entry,
    required this.details,
  });
  final DroneCanLogEntry entry;
  final DroneCanMessageDetails details;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!, t = entry.transfer;
    final status = switch (details.status) {
      DroneCanDecodeStatus.decoded =>
        details.fields.isEmpty ? l10n.dronecanMessagesNoFields : null,
      DroneCanDecodeStatus.unknown => l10n.dronecanMessagesUnknownDetails,
      DroneCanDecodeStatus.invalid => l10n.dronecanMessagesInvalidPayload,
      DroneCanDecodeStatus.canFd => l10n.dronecanMessagesCanFd,
    };
    final integrity = switch (t.integrity) {
      DroneCanTransferIntegrity.singleFrame => l10n.dronecanMessagesSingleFrame,
      DroneCanTransferIntegrity.verified => l10n.dronecanMessagesCrcVerified,
      DroneCanTransferIntegrity.unverified => l10n.dronecanMessagesCrcUnknown,
      DroneCanTransferIntegrity.invalid => l10n.dronecanMessagesCrcInvalid,
    };
    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 840,
          maxHeight: MediaQuery.sizeOf(context).height - 32,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 8, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.dronecanMessagesDetails,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.close,
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                key: const ValueKey('message-details-scroll'),
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SelectableText(
                      entry.name ?? l10n.dronecanMessagesUnknown,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          '${l10n.dronecanMessagesId}: ${t.dataTypeId} · ${t.sourceNodeId}',
                        ),
                        const Icon(Icons.arrow_forward, size: 16),
                        Text(
                          '${t.destinationNodeId ?? 'All'} · ${droneCanKindLabel(t.kind, l10n)}',
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    SelectableText(
                      DateFormat(
                        'yyyy-MM-dd HH:mm:ss.SSS',
                        l10n.localeName,
                      ).format(t.receivedAt),
                    ),
                    ExpansionTile(
                      tilePadding: EdgeInsets.zero,
                      title: Text(l10n.dronecanMessagesTransferDetails),
                      children: [
                        _Field(
                          DroneCanMessageField(
                            l10n.dronecanMessagesId,
                            t.dataTypeId,
                          ),
                        ),
                        _Field(
                          DroneCanMessageField(
                            l10n.dronecanMessagesKind,
                            droneCanKindLabel(t.kind, l10n),
                          ),
                        ),
                        _Field(
                          DroneCanMessageField(
                            l10n.dronecanMessagesTime,
                            DateFormat(
                              'yyyy-MM-dd HH:mm:ss.SSS',
                              l10n.localeName,
                            ).format(t.receivedAt),
                          ),
                        ),
                        _Field(
                          DroneCanMessageField(
                            l10n.dronecanMessagesSource,
                            t.sourceNodeId,
                          ),
                        ),
                        _Field(
                          DroneCanMessageField(
                            l10n.dronecanMessagesDestination,
                            t.destinationNodeId ?? 'All',
                          ),
                        ),
                        _Field(
                          DroneCanMessageField('Transfer ID', t.transferId),
                        ),
                        _Field(
                          DroneCanMessageField(
                            l10n.dronecanMessagesPriority,
                            t.priority,
                          ),
                        ),
                        _Field(
                          DroneCanMessageField(
                            l10n.dronecanMessagesSize,
                            t.payload.length,
                            unit: 'B',
                          ),
                        ),
                        _Field(
                          DroneCanMessageField(
                            l10n.dronecanMessagesIntegrity,
                            integrity,
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      l10n.dronecanMessagesFields,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    if (status != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(status),
                      ),
                    for (final field in details.fields) _Field(field),
                    const SizedBox(height: 12),
                    ExpansionTile(
                      tilePadding: EdgeInsets.zero,
                      title: Text(l10n.dronecanMessagesRaw),
                      initiallyExpanded:
                          details.status != DroneCanDecodeStatus.decoded,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: SelectableText(
                            _hexDump(t.payload),
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith(fontFamily: 'monospace'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field(this.field);
  final DroneCanMessageField field;
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (field.children.isNotEmpty) {
      final cylinder = RegExp(r'^cylinders\[(\d+)\]$').firstMatch(field.name);
      final title = cylinder == null
          ? field.name
          : '${l10n.dronecanGeneratorCylinder(int.parse(cylinder.group(1)!) + 1)} · ${field.name}';
      return Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 8),
              for (final child in field.children) _Field(child),
            ],
          ),
        ),
      );
    }
    final raw = field.value;
    final value = raw == null || raw is num && !raw.isFinite
        ? l10n.dronecanMessagesUnavailableValue
        : raw is double
        ? NumberFormat(
            raw != 0 && raw.abs() < 1e-8 ? '0.#######E0' : '0.########',
            l10n.localeName,
          ).format(raw)
        : raw.toString();
    final label = Text(
      field.name,
      style: Theme.of(context).textTheme.bodySmall,
    );
    final text = SelectableText(
      '$value${field.unit.isEmpty ? '' : ' ${field.unit}'}',
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: LayoutBuilder(
        builder: (context, c) => c.maxWidth < 500
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [label, text],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: c.maxWidth * .45, child: label),
                  Expanded(child: text),
                ],
              ),
      ),
    );
  }
}

String _hexDump(List<int> payload) {
  if (payload.isEmpty) return '0 B';
  final lines = <String>[];
  for (var i = 0; i < payload.length; i += 16) {
    final chunk = payload.skip(i).take(16);
    lines.add(
      '${i.toRadixString(16).padLeft(4, '0')}  ${chunk.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ')}',
    );
  }
  return lines.join('\n');
}
