import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveIconButton', () {
    testWidgets('renders icon button', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveIconButton(
              icon: const Icon(Icons.star),
              onPressed: () {},
            ),
          ),
        ),
      );
      expect(find.byType(MaterialExpressiveIconButton), findsOneWidget);
    });
  });
}
