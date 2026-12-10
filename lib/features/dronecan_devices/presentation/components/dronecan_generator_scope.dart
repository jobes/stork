import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/models/dronecan_generator.dart';
import '../providers/dronecan_generator_provider.dart';
import 'dronecan_generator_content.dart';

/// Lives above the Navigator so Stop stays accessible over node dialogs and
/// while viewing the map. Route changes never own the sending session.
class DroneCanGeneratorScope extends ConsumerWidget {
  const DroneCanGeneratorScope({
    super.key,
    required this.child,
    required this.onOpen,
  });

  final Widget child;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final banner = ref.watch(
      droneCanGeneratorProvider.select((state) {
        final active = state.messages
            .where((message) => message.running)
            .toList();
        final single = active.length == 1 ? active.single : null;
        return (
          reason: state.notice,
          count: active.length,
          single: single == null
              ? null
              : (
                  id: single.id,
                  template: single.template,
                  interval: single.interval,
                ),
        );
      }),
    );
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.watch(droneCanGeneratorProvider.notifier);
    final reason = banner.reason;
    final running = banner.count > 0;
    final notice = reason != null && reason != DroneCanGeneratorStopReason.user;
    final visible = running || notice;
    final colors = Theme.of(context).colorScheme;
    final single = banner.single;
    final activeText = single != null
        ? l10n.dronecanGeneratorSingleBanner(
            droneCanTemplateLabel(l10n, single.template),
            single.id,
            single.interval,
          )
        : l10n.dronecanGeneratorMultipleBanner(banner.count);
    final noticeText = switch (reason) {
      DroneCanGeneratorStopReason.background =>
        l10n.dronecanGeneratorBackground,
      DroneCanGeneratorStopReason.disconnected =>
        l10n.dronecanGeneratorDisconnected,
      _ => l10n.dronecanGeneratorFailed,
    };
    final message = running && notice
        ? l10n.dronecanGeneratorBannerWithNotice(activeText, noticeText)
        : running
        ? activeText
        : noticeText;

    return Column(
      children: [
        if (visible)
          Material(
            key: const ValueKey('dronecan-generator-banner'),
            color: notice ? colors.errorContainer : colors.secondaryContainer,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final status = Semantics(
                      liveRegion: true,
                      child: Text(
                        message,
                        style: TextStyle(
                          color: notice
                              ? colors.onErrorContainer
                              : colors.onSecondaryContainer,
                        ),
                      ),
                    );
                    final actions = Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        TextButton(
                          onPressed: onOpen,
                          child: Text(l10n.dronecanGeneratorOpen),
                        ),
                        if (running)
                          FilledButton.icon(
                            onPressed: controller.stopAll,
                            icon: const Icon(Icons.stop),
                            label: Text(l10n.dronecanGeneratorStopAll),
                          ),
                        if (notice)
                          IconButton(
                            onPressed: controller.dismissNotice,
                            tooltip: l10n.close,
                            icon: const Icon(Icons.close),
                          ),
                      ],
                    );
                    if (constraints.maxWidth < 650) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [status, actions],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: status),
                        const SizedBox(width: 12),
                        actions,
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: visible,
            child: child,
          ),
        ),
      ],
    );
  }
}
