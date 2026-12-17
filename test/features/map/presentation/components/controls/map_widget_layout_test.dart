import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stork/features/map/presentation/components/controls/draggable_widget.dart';
import 'package:stork/features/map/presentation/components/controls/map_controls.dart';
import 'package:stork/features/map/presentation/components/controls/map_widget_layout.dart';

void main() {
  test('default slots clear controls and safe areas in both orientations', () {
    const padding = EdgeInsets.fromLTRB(24, 28, 12, 20);
    for (final device in const [
      Size(320, 568),
      Size(412, 892),
      Size(800, 1280),
    ]) {
      for (final size in [device, device.flipped]) {
        for (final scale in [0.5, 1.0, 1.5, 3.0]) {
          final buttons = MapControls.fitButtonScale(
            scale,
            safeWidth: size.width - padding.horizontal,
            isEditing: false,
          );
          final layout = MapWidgetLayout(
            size: size,
            padding: padding,
            scale: scale,
            buttonScale: buttons,
          );
          final slots = [
            layout.speed,
            layout.altitude,
            layout.vario,
            layout.flightTime,
            layout.clock,
          ];
          for (final slot in slots) {
            expect(slot.isEmpty, isFalse);
            expect(
              slot.top,
              greaterThanOrEqualTo(
                padding.top + 16 + 48 * buttons.clamp(1.0, 3.0),
              ),
            );
            expect(
              slot.bottom,
              lessThanOrEqualTo(size.height - padding.bottom),
            );
            expect(slot.left, greaterThanOrEqualTo(padding.left));
            expect(slot.right, lessThanOrEqualTo(size.width - padding.right));
            expect(slots.where(slot.overlaps), [slot]);
          }
        }
      }
    }
  });

  testWidgets('drag starts from the actual right edge position', (
    tester,
  ) async {
    Offset? saved;
    await tester.pumpWidget(
      MaterialApp(
        home: Stack(
          children: [
            DraggableWidget(
              initialLeft: 16,
              initialTop: 50,
              isDraggable: true,
              defaultSlot: const Rect.fromLTWH(584, 80, 200, 66),
              alignment: Alignment.topRight,
              onDragEnd: (top, left) => saved = Offset(left, top),
              child: const ColoredBox(
                color: Colors.blue,
                child: SizedBox(width: 100, height: 50),
              ),
            ),
          ],
        ),
      ),
    );
    final card = find.byType(ColoredBox).last;
    expect(tester.getTopLeft(card), const Offset(684, 80));
    final gesture = await tester.startGesture(tester.getCenter(card));
    await gesture.moveBy(const Offset(-30, 0));
    await tester.pump();
    await gesture.moveBy(const Offset(-40, 20));
    await tester.pump();
    final moved = tester.getTopLeft(card);
    expect(moved, const Offset(614, 100));
    await gesture.up();
    expect(saved, moved);
  });
}
