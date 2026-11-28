import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveBadge', () {
    testWidgets('renders icon with default styling', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: MaterialExpressiveBadge(icon: Icon(Icons.star))),
        ),
      );
      expect(find.byType(MaterialExpressiveBadge), findsOneWidget);
    });
  });
}
