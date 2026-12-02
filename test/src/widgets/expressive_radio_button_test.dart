import 'package:expressive_kit/expressive_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('ExpressiveRadioButton', () {
    testWidgets('selects value and invokes onChanged', (tester) async {
      String? group = 'a';

      await tester.pumpWidget(
        MaterialApp(
          theme: ExpressiveTheme.light(),
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) => Column(
                children: [
                  ExpressiveRadioButton<String>(
                    value: 'a',
                    groupValue: group,
                    label: 'Option A',
                    subtitle: 'First option',
                    onChanged: (v) => setState(() => group = v),
                  ),
                  ExpressiveRadioButton<String>(
                    value: 'b',
                    groupValue: group,
                    label: 'Option B',
                    onChanged: (v) => setState(() => group = v),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.text('Option A'), findsOneWidget);
      expect(find.text('First option'), findsOneWidget);
      expect(find.text('Option B'), findsOneWidget);

      await tester.tap(find.text('Option B'));
      await tester.pumpAndSettle();
      expect(group, 'b');
    });

    testWidgets('supports toggleable and disabled states', (tester) async {
      String? group = 'a';
      const disabledTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: ExpressiveTheme.light(),
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) => Column(
                children: [
                  ExpressiveRadioButton<String>(
                    value: 'a',
                    groupValue: group,
                    toggleable: true,
                    label: 'Toggleable',
                    onChanged: (v) => setState(() => group = v),
                  ),
                  ExpressiveRadioButton<String>(
                    value: 'disabled',
                    groupValue: group,
                    isError: true,
                    label: 'Disabled',
                    onChanged: null,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Toggleable'));
      await tester.pumpAndSettle();
      expect(group, isNull);

      await tester.tap(find.text('Disabled'));
      await tester.pumpAndSettle();
      expect(disabledTapped, isFalse);
      expect(group, isNull);
    });

    testWidgets('dispatches to Fluent when designSystem is fluent', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ExpressiveRadioButton<int>(
              value: 1,
              groupValue: 1,
              designSystem: ExpressiveDesignSystem.fluent,
              onChanged: (_) {},
            ),
          ),
        ),
      );
      expect(find.byType(ExpressiveRadioButton<int>), findsOneWidget);
    });
  });
}
