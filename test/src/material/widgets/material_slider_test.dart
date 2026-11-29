import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveSlider', () {
    testWidgets('renders slider', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveSlider(
              slider: ExpressiveSlider(value: 0.5, onChanged: (_) {}),
            ),
          ),
        ),
      );
      expect(find.byType(MaterialExpressiveSlider), findsOneWidget);
    });
  });
}
