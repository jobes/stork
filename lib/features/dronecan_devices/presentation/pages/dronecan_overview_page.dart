import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/models/dronecan_overview.dart';
import '../providers/dronecan_overview_provider.dart';

class DroneCanOverviewPage extends ConsumerWidget {
  const DroneCanOverviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return ref
        .watch(droneCanOverviewProvider)
        .when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) =>
              Center(child: Text(l10n.dronecanOverviewUnavailable)),
          data: (overview) => _Overview(overview: overview),
        );
  }
}

class _Overview extends StatelessWidget {
  const _Overview({required this.overview});
  final DroneCanOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final traffic = overview.traffic;
    final format = NumberFormat.decimalPattern(l10n.localeName);
    final date = DateFormat.yMd(l10n.localeName).add_Hms();
    final rateFormat = NumberFormat('0.0', l10n.localeName);
    String dataRate(int bytes, double bytesPerSecond) {
      var total = format.format(bytes);
      var unit = 'B';
      if (bytes >= 1024 * 1024) {
        total = NumberFormat(
          '0.00',
          l10n.localeName,
        ).format(bytes / (1024 * 1024));
        unit = 'MB';
      } else if (bytes >= 1024) {
        total = rateFormat.format(bytes / 1024);
        unit = 'kB';
      }
      return l10n.dronecanOverviewDataRate(
        total,
        unit,
        rateFormat.format(bytesPerSecond / 1024),
      );
    }

    final dash = l10n.placeholderDash;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Icon(
                            overview.connected
                                ? Icons.wifi_outlined
                                : Icons.wifi_off_outlined,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              overview.connected
                                  ? l10n.menuGatewayConnected
                                  : l10n.menuGatewayDisconnected,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      _Detail(
                        label: l10n.dronecanGeneratorGateway,
                        value: overview.gatewayName ?? dash,
                      ),
                      _Detail(
                        label: l10n.dronecanOverviewIp,
                        value: overview.gatewayIp ?? dash,
                      ),
                      _Detail(
                        label: l10n.dronecanOverviewPort,
                        value: overview.gatewayPort?.toString() ?? dash,
                      ),
                      _Detail(
                        label: l10n.dronecanOverviewLocalPort,
                        value: overview.localPort?.toString() ?? dash,
                      ),
                      _Detail(
                        label: l10n.dronecanThisDeviceNodeId,
                        value: overview.nodeId != null && overview.nodeId! > 0
                            ? '${overview.nodeId}'
                            : overview.connected
                            ? l10n.dronecanGeneratorWaiting
                            : dash,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                l10n.dronecanOverviewTraffic,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 700 ? 4 : 2;
                  final width =
                      (constraints.maxWidth - 12 * (columns - 1)) / columns;
                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      for (final (label, value, error) in [
                        (
                          l10n.dronecanOverviewSentPackets,
                          traffic.sentPackets,
                          false,
                        ),
                        (
                          l10n.dronecanOverviewReceivedPackets,
                          traffic.receivedPackets,
                          false,
                        ),
                        (
                          l10n.dronecanOverviewInvalidPackets,
                          traffic.invalidPackets,
                          true,
                        ),
                        (
                          l10n.dronecanOverviewSendErrors,
                          traffic.sendErrors,
                          true,
                        ),
                      ])
                        SizedBox(
                          width: width,
                          child: Card(
                            margin: EdgeInsets.zero,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(label),
                                  const SizedBox(height: 8),
                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: AlignmentDirectional.centerStart,
                                    child: Text(
                                      format.format(value),
                                      style: theme.textTheme.headlineMedium
                                          ?.copyWith(
                                            color: error && value > 0
                                                ? theme.colorScheme.error
                                                : null,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _Detail(
                        label: l10n.dronecanOverviewSentBytes,
                        value: dataRate(
                          traffic.sentBytes,
                          overview.sentBytesPerSecond,
                        ),
                      ),
                      _Detail(
                        label: l10n.dronecanOverviewReceivedBytes,
                        value: dataRate(
                          traffic.receivedBytes,
                          overview.receivedBytesPerSecond,
                        ),
                      ),
                      _Detail(
                        label: l10n.dronecanOverviewSocketErrors,
                        value: format.format(traffic.socketErrors),
                      ),
                      _Detail(
                        label: l10n.dronecanOverviewLastReceived,
                        value: traffic.lastReceivedAt == null
                            ? dash
                            : date.format(traffic.lastReceivedAt!.toLocal()),
                      ),
                      _Detail(
                        label: l10n.dronecanOverviewSince,
                        value: traffic.startedAt == null
                            ? dash
                            : date.format(traffic.startedAt!.toLocal()),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.dronecanOverviewTrafficHint,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: Text(label)),
        const SizedBox(width: 12),
        Expanded(flex: 3, child: SelectableText(value)),
      ],
    ),
  );
}
