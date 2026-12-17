import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../settings/presentation/providers/settings_provider.dart';
import 'draggable_widget.dart';

class MapWidgetWrapper extends ConsumerWidget {
  final String widgetId;
  final Widget child;
  final Rect? slot;
  final Alignment alignment;
  final double defaultTop;
  final double defaultLeft;
  final Iterable<Rect> Function()? dragObstacles;

  const MapWidgetWrapper({
    super.key,
    required this.widgetId,
    required this.child,
    this.slot,
    this.alignment = Alignment.topLeft,
    this.defaultTop = 50.0,
    this.defaultLeft = 16.0,
    this.dragObstacles,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // We only select the fields we care about to avoid unnecessary rebuilds
    final isDraggable = ref.watch(
      appSettingsProvider.select((s) => s.value?.areWidgetsDraggable ?? false),
    );
    final position = ref.watch(
      appSettingsProvider.select((s) => s.value?.widgetPositions[widgetId]),
    );

    final bounds = slot;
    return DraggableWidget(
      defaultSlot: position == null ? bounds : null,
      alignment: alignment,
      initialTop: position?.top ?? defaultTop,
      initialLeft: position?.left ?? defaultLeft,
      isDraggable: isDraggable,
      dragObstacles: dragObstacles,
      onDragEnd: (top, left) {
        ref
            .read(appSettingsProvider.notifier)
            .updateWidgetPosition(widgetId, top, left);
      },
      child: bounds == null
          ? child
          : ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: bounds.width,
                maxHeight: bounds.height,
              ),
              child: FittedBox(fit: BoxFit.scaleDown, child: child),
            ),
    );
  }
}
