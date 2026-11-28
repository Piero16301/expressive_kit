import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveListTile', () {
    testWidgets('renders list tile', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveListTile(title: Text('Tile Title')),
          ),
        ),
      );
      expect(find.text('Tile Title'), findsOneWidget);
    });
  });
}
