import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('showMaterialExpressiveModalBottomSheet', () {
    testWidgets('opens modal bottom sheet', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => showMaterialExpressiveModalBottomSheet<void>(
                  context: context,
                  title: 'Sheet',
                  itemsBuilder: (_) => const [Text('Sheet Item')],
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('Sheet Item'), findsOneWidget);
    });
  });
}
