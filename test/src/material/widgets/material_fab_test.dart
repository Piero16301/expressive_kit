import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveFab & MaterialExpressiveExtendedFab', () {
    testWidgets('renders FAB and Extended FAB', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                MaterialExpressiveFab(
                  icon: const Icon(Icons.add),
                  onPressed: () {},
                ),
                MaterialExpressiveExtendedFab(
                  label: 'Create',
                  icon: const Icon(Icons.add),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(MaterialExpressiveFab), findsOneWidget);
      expect(find.text('Create'), findsOneWidget);
    });
  });
}
