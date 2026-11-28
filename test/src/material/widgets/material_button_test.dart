import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveButton', () {
    testWidgets('hover, press, and pointer cancel', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: MaterialExpressiveButton(
                label: 'Hover Me',
                variant: ExpressiveButtonVariant.filled,
                size: ExpressiveButtonSize.medium,
                icon: null,
                trailingIcon: null,
                isLoading: false,
                isExpanded: false,
                backgroundColor: null,
                foregroundColor: null,
                borderRadius: null,
                onPressed: () {},
              ),
            ),
          ),
        ),
      );

      final center = tester.getCenter(find.text('Hover Me'));
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(center);
      await tester.pump();
      await mouse.moveTo(Offset.zero);
      await tester.pump();

      final touch = await tester.startGesture(center);
      await tester.pump();
      await touch.cancel();
      await tester.pump();
    });
  });
}
