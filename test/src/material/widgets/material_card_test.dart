import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveCard & MaterialExpressiveCardGroup', () {
    testWidgets('renders card and card group', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveCardGroup(
              card: ExpressiveCardGroup(
                title: 'Settings',
                children: [MaterialExpressiveCard(child: Text('Item'))],
              ),
            ),
          ),
        ),
      );
      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('Item'), findsOneWidget);
    });
  });
}
