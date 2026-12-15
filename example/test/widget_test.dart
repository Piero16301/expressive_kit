import 'package:example/main.dart';
import 'package:example/pages/pages.dart';
import 'package:expressive_kit/expressive_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Expressive Kit Gallery smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ExampleApp());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Expressive Kit Gallery'), findsOneWidget);
    expect(find.text('Controls'), findsOneWidget);
    expect(find.text('Content'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
    expect(find.text('Navigation'), findsOneWidget);
    expect(find.text('Charts'), findsOneWidget);

    await tester.tap(find.text('Charts'));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(ExpressiveBarChart), findsOneWidget);

    await tester.scrollUntilVisible(
      find.byType(ExpressiveLineChart),
      300,
      scrollable: find.descendant(
        of: find.byType(ChartsPage),
        matching: find.byType(Scrollable),
      ),
    );
    expect(find.byType(ExpressiveLineChart), findsOneWidget);

    await tester.scrollUntilVisible(
      find.byType(ExpressiveSegmentChart),
      300,
      scrollable: find
          .descendant(
            of: find.byType(ChartsPage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.byType(ExpressiveSegmentChart), findsOneWidget);
  });
}
