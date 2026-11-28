import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveSwitch', () {
    testWidgets('disabled and tap cancel', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                MaterialExpressiveSwitch(value: false, onChanged: (_) {}),
                const MaterialExpressiveSwitch(value: false, onChanged: null),
              ],
            ),
          ),
        ),
      );

      final g = await tester.startGesture(
        tester.getCenter(find.byType(MaterialExpressiveSwitch).first),
      );
      await tester.pump();
      await g.cancel();
      await tester.pump();
    });
  });
}
