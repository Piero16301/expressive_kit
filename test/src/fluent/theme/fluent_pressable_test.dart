import 'dart:ui';

import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('FluentPressable', () {
    testWidgets('handles hover, press, cancel, longPress, and disabling', (
      tester,
    ) async {
      var enabled = true;
      var tapped = false;
      var longPressed = false;
      late StateSetter setStateFn;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                setStateFn = setState;
                return FluentPressable(
                  enabled: enabled,
                  onTap: () => tapped = true,
                  onLongPress: () => longPressed = true,
                  builder: (context, isHovered, {required isPressed}) =>
                      Container(
                        width: 120,
                        height: 40,
                        color: isPressed
                            ? Colors.red
                            : isHovered
                            ? Colors.blue
                            : Colors.grey,
                        child: const Text('Target'),
                      ),
                );
              },
            ),
          ),
        ),
      );

      final center = tester.getCenter(find.text('Target'));
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      await mouse.moveTo(center);
      await tester.pump();

      // Disable while hovered triggers didUpdateWidget reset
      setStateFn(() => enabled = false);
      await tester.pump();

      setStateFn(() => enabled = true);
      await tester.pump();
      await mouse.moveTo(Offset.zero);
      await tester.pump();
      await mouse.removePointer();

      final touch = await tester.startGesture(center);
      await tester.pump();
      await touch.cancel();
      await tester.pump();

      await tester.tap(find.text('Target'));
      expect(tapped, isTrue);

      await tester.longPress(find.text('Target'));
      expect(longPressed, isTrue);
    });
  });
}
