import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveFabMenu', () {
    testWidgets('renders FAB menu', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            floatingActionButton: MaterialExpressiveFabMenu(
              mainIcon: const Icon(Icons.add),
              closeIcon: const Icon(Icons.close),
              items: [
                ExpressiveFabMenuItem(
                  icon: const Icon(Icons.share),
                  label: 'Share',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(MaterialExpressiveFabMenu), findsOneWidget);
    });
  });
}
