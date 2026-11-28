import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveLoadingIndicator', () {
    testWidgets('renders linear and circular progress indicators', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                MaterialExpressiveLinearProgressIndicator(value: 0.5),
                MaterialExpressiveCircularProgressIndicator(value: 0.5),
              ],
            ),
          ),
        ),
      );
      expect(
        find.byType(MaterialExpressiveLinearProgressIndicator),
        findsOneWidget,
      );
      expect(
        find.byType(MaterialExpressiveCircularProgressIndicator),
        findsOneWidget,
      );
    });
  });
}
