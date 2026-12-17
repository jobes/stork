import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../settings/presentation/providers/settings_provider.dart';
import 'draggable_widget.dart';

class MapWidgetWrapper extends ConsumerStatefulWidget {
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
  ConsumerState<MapWidgetWrapper> createState() => _MapWidgetWrapperState();
}

class _MapWidgetWrapperState extends ConsumerState<MapWidgetWrapper> {
  Offset? _releasedPosition;

  Future<void> _savePosition(double top, double left) async {
    final released = Offset(left, top);
    setState(() => _releasedPosition = released);
    try {
      await ref
          .read(appSettingsProvider.notifier)
          .updateWidgetPosition(widget.widgetId, top, left);
    } finally {
      if (mounted && identical(_releasedPosition, released)) {
        setState(() => _releasedPosition = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // We only select the fields we care about to avoid unnecessary rebuilds
    final isDraggable = ref.watch(
      appSettingsProvider.select((s) => s.value?.areWidgetsDraggable ?? false),
    );
    final positionProvider = appSettingsProvider.select(
      (s) => s.value?.widgetPositions[widget.widgetId],
    );
    final position = ref.watch(positionProvider);
    ref.listen(positionProvider, (_, published) {
      final released = _releasedPosition;
      if (released != null &&
          published?.left == released.dx &&
          published?.top == released.dy) {
        setState(() => _releasedPosition = null);
      }
    });

    final bounds = widget.slot;
    final released = _releasedPosition;
    return DraggableWidget(
      defaultSlot: released == null && position == null ? bounds : null,
      alignment: widget.alignment,
      initialTop: released?.dy ?? position?.top ?? widget.defaultTop,
      initialLeft: released?.dx ?? position?.left ?? widget.defaultLeft,
      isDraggable: isDraggable,
      dragObstacles: widget.dragObstacles,
      onDragEnd: _savePosition,
      child: bounds == null
          ? widget.child
          : ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: bounds.width,
                maxHeight: bounds.height,
              ),
              child: FittedBox(fit: BoxFit.scaleDown, child: widget.child),
            ),
    );
  }
}
