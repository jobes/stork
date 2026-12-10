import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';

/// The plot owns drags in both directions. The surrounding page remains
/// scrollable outside the plot, including alongside the series controls.
class DroneCanChartGestures extends StatelessWidget {
  const DroneCanChartGestures({
    super.key,
    required this.onScaleStart,
    required this.onScaleUpdate,
    required this.child,
  });
  final GestureScaleStartCallback onScaleStart;
  final GestureScaleUpdateCallback onScaleUpdate;
  final Widget child;

  @override
  Widget build(BuildContext context) => RawGestureDetector(
    behavior: HitTestBehavior.opaque,
    gestures: {
      _PlotScaleRecognizer:
          GestureRecognizerFactoryWithHandlers<_PlotScaleRecognizer>(
            _PlotScaleRecognizer.new,
            (recognizer) => recognizer
              ..onStart = onScaleStart
              ..onUpdate = onScaleUpdate,
          ),
    },
    child: child,
  );
}

/// Claim the plot before the page's vertical scroll recognizer. An ordinary
/// scale recognizer loses single-finger vertical pans to the parent scrollable.
class _PlotScaleRecognizer extends ScaleGestureRecognizer {
  @override
  void addAllowedPointer(PointerDownEvent event) {
    super.addAllowedPointer(event);
    resolve(GestureDisposition.accepted);
  }

  @override
  void addAllowedPointerPanZoom(PointerPanZoomStartEvent event) {
    super.addAllowedPointerPanZoom(event);
    resolve(GestureDisposition.accepted);
  }
}
