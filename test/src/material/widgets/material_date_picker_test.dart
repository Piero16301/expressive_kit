import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveDatePickerDialog', () {
    testWidgets('yearRange dark mode', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ExpressiveTheme.dark(),
          home: Scaffold(
            body: MaterialExpressiveDatePickerDialog(
              mode: ExpressiveDatePickerMode.yearRange,
              initialStartDate: DateTime(2024),
              initialEndDate: DateTime(2026),
            ),
          ),
        ),
      );
      expect(find.text('2025'), findsOneWidget);
    });
  });
}
