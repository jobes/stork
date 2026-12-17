import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stork/features/map/presentation/components/controls/draggable_widget.dart';

void main() {
  for (final horizontal in [true, false]) {
    final axis = horizontal ? 'horizontal' : 'vertical';
    testWidgets('$axis drag jumps both ways only once the card fits', (
      tester,
    ) async {
      Offset at(double distance) =>
          horizontal ? Offset(distance, 100) : Offset(100, distance);
      const size = Size.square(50);
      final obstacles = [at(200) & size, at(270) & size];
      Offset? saved;
      const key = ValueKey('card');
      await tester.pumpWidget(
        MaterialApp(
          home: Stack(
            children: [
              DraggableWidget(
                initialLeft: 100,
                initialTop: 100,
                isDraggable: true,
                dragObstacles: () => obstacles,
                onDragEnd: (top, left) => saved = Offset(left, top),
                child: SizedBox.fromSize(
                  key: key,
                  size: size,
                  child: ColoredBox(color: Colors.blue),
                ),
              ),
            ],
          ),
        ),
      );
      final card = find.byKey(key);
      final gesture = await tester.startGesture(tester.getCenter(card));
      Future<void> move(int steps, double distance, double expected) async {
        for (var i = 0; i < steps; i++) {
          await gesture.moveBy(at(distance) - at(0));
          await tester.pump();
          expect(obstacles.any(tester.getRect(card).overlaps), isFalse);
        }
        expect(tester.getTopLeft(card), at(expected));
      }

      await move(3, 10, 130);
      await move(18, 10, 150);
      await move(1, 10, 320);
      await move(16, -10, 320);
      await move(1, -10, 150);
      await gesture.up();
      expect(saved, at(150));
    });
  }
}
