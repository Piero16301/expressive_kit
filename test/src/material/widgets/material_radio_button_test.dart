import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveRadioButton', () {
    testWidgets('hover, press, cancel, and disabled subtitle', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                MaterialExpressiveRadioButton<int>(
                  radio: ExpressiveRadioButton<int>(
                    value: 1,
                    groupValue: 1,
                    label: 'Selected',
                    subtitle: 'Sub',
                    onChanged: (_) {},
                  ),
                ),
                MaterialExpressiveRadioButton<int>(
                  radio: ExpressiveRadioButton<int>(
                    value: 2,
                    groupValue: 1,
                    label: 'Unselected',
                    onChanged: (_) {},
                  ),
                ),
                const MaterialExpressiveRadioButton<int>(
                  radio: ExpressiveRadioButton<int>(
                    value: 3,
                    groupValue: 1,
                    label: 'Disabled',
                    subtitle: 'Disabled sub',
                    onChanged: null,
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      final selCenter = tester.getCenter(find.text('Selected'));
      final unselCenter = tester.getCenter(find.text('Unselected'));

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(selCenter);
      await tester.pump();
      await mouse.moveTo(unselCenter);
      await tester.pump();
      await mouse.moveTo(Offset.zero);
      await tester.pump();

      final g1 = await tester.startGesture(selCenter);
      await tester.pump();
      await g1.cancel();
      await tester.pump();

      final g2 = await tester.startGesture(unselCenter);
      await tester.pump();
      await g2.cancel();
      await tester.pump();
    });
  });
}
