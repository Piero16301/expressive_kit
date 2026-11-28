import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveSearchBar', () {
    testWidgets('renders search bar', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: MaterialExpressiveSearchBar(hintText: 'Search')),
        ),
      );
      expect(find.text('Search'), findsOneWidget);
    });
  });
}
