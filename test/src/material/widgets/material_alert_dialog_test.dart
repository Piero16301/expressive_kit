import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveAlertDialog', () {
    testWidgets('renders title, content, and confirms', (tester) async {
      bool confirmed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveAlertDialog(
              dialog: ExpressiveAlertDialog(
                title: 'Confirm',
                content: 'Proceed?',
                onConfirm: () => confirmed = true,
              ),
            ),
          ),
        ),
      );
      expect(find.text('Confirm'), findsOneWidget);
      await tester.tap(find.byType(MaterialExpressiveButton).first);
      await tester.tap(find.byType(MaterialExpressiveButton).last);
      expect(confirmed, isTrue);
    });
  });
}
