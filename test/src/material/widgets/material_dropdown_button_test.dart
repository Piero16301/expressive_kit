import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveDropdownButton', () {
    testWidgets('renders label and selected value', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveDropdownButton<String>(
              dropdown: ExpressiveDropdownButton<String>(
                label: 'Region',
                value: 'us',
                items: const [ExpressiveDropdownItem(value: 'us', label: 'US')],
                onChanged: (_) {},
              ),
            ),
          ),
        ),
      );
      expect(find.text('Region'), findsOneWidget);
      expect(find.text('US'), findsOneWidget);
    });
  });
}
