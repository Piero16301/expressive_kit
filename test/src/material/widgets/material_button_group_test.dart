import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveButtonGroup', () {
    testWidgets('3 items middle unselected segment', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveButtonGroup<int>(
              selectedValue: 1,
              onSelected: (_) {},
              items: const [
                ExpressiveButtonGroupItem(value: 1, label: 'One'),
                ExpressiveButtonGroupItem(value: 2, label: 'Two'),
                ExpressiveButtonGroupItem(value: 3, label: 'Three'),
              ],
            ),
          ),
        ),
      );
      expect(find.text('Two'), findsOneWidget);
    });
  });
}
