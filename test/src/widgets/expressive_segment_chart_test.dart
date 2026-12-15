import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_segment_chart.dart';
import 'package:expressive_kit/src/material/widgets/material_segment_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('ExpressiveSegmentChart', () {
    const points = [
      ExpressiveChartPoint(
        label: 'Food',
        value: 300,
        formattedValue: '300.00',
        color: Colors.red,
      ),
      ExpressiveChartPoint(
        label: 'Transport',
        value: 100,
        formattedValue: '100.00',
        color: Colors.blue,
      ),
    ];

    testWidgets('dispatches to Material by default and Fluent when requested', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ExpressiveSegmentChart(
              points: points,
              designSystem: ExpressiveDesignSystem.material,
            ),
          ),
        ),
      );
      expect(find.byType(MaterialExpressiveSegmentChart), findsOneWidget);
      expect(find.byType(FluentSegmentChart), findsNothing);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ExpressiveSegmentChart(
              points: points,
              designSystem: ExpressiveDesignSystem.fluent,
            ),
          ),
        ),
      );
      expect(find.byType(FluentSegmentChart), findsOneWidget);
      expect(find.byType(MaterialExpressiveSegmentChart), findsNothing);
    });

    testWidgets('renders localized empty state when points are empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('es'),
          localizationsDelegates:
              ExpressiveLocalizations.localizationsDelegates,
          supportedLocales: ExpressiveLocalizations.supportedLocales,
          home: Scaffold(body: ExpressiveSegmentChart(points: [])),
        ),
      );

      expect(find.text('No hay datos disponibles'), findsOneWidget);
    });

    testWidgets(
      'renders total, chips, selection callback, and action callback',
      (tester) async {
        ExpressiveChartSelection? lastSelection;
        (ExpressiveChartPoint, int)? lastAction;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: ExpressiveSegmentChart(
                points: points,
                totalLabel: 'Total',
                actionLabel: 'Details',
                valueFormatter: (value) => value.toStringAsFixed(2),
                onSelectionChanged: (selection) => lastSelection = selection,
                onActionPressed: (point, index) => lastAction = (point, index),
              ),
            ),
          ),
        );

        expect(find.text('Total'), findsOneWidget);
        expect(find.text('400.00'), findsOneWidget);
        expect(find.text('Food'), findsOneWidget);
        expect(find.text('75%'), findsOneWidget);
        expect(find.text('25%'), findsOneWidget);

        await tester.tap(find.text('25%'));
        await tester.pump();
        expect(lastSelection?.index, 1);
        expect(lastSelection?.label, 'Transport');

        await tester.tap(find.text('Details'));
        await tester.pump();
        expect(lastAction?.$1.label, 'Food');
        expect(lastAction?.$2, 0);
      },
    );

    testWidgets('renders expanded list with itemIconBuilder', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              height: 400,
              child: ExpressiveSegmentChart(
                points: points,
                isExpanded: true,
                itemIconBuilder: (context, point, index, isSelected) =>
                    Icon(index == 0 ? Icons.fastfood : Icons.directions_bus),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(LinearProgressIndicator), findsNWidgets(2));
      expect(find.byIcon(Icons.fastfood), findsOneWidget);
      expect(find.byIcon(Icons.directions_bus), findsOneWidget);
    });

    testWidgets('hugs content in expanded mode without blank bottom space', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ListView(
              children: const [
                ExpressiveSegmentChart(points: points, isExpanded: true),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(LinearProgressIndicator), findsNWidgets(2));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(
              height: 600,
              child: Align(
                alignment: Alignment.topCenter,
                child: ExpressiveSegmentChart(points: points, isExpanded: true),
              ),
            ),
          ),
        ),
      );
      final cardHeight = tester.getSize(find.byType(Card)).height;
      expect(cardHeight, lessThan(400));
    });

    testWidgets('handles long formatted totals on narrow screens without '
        'overflow', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 320,
              child: ExpressiveSegmentChart(
                points: const [
                  ExpressiveChartPoint(label: 'Food', value: 420),
                  ExpressiveChartPoint(label: 'Transport', value: 580),
                ],
                unit: 'USD',
                valueFormatter: (v) => '${v.toStringAsFixed(1)} pts',
                onActionPressed: (_, _) {},
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('1000.0 pts USD'), findsOneWidget);
    });

    testWidgets('aligns right header column flush to the right on wide '
        'desktop screens', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 900,
              child: ExpressiveSegmentChart(
                points: points,
                onActionPressed: (_, _) {},
              ),
            ),
          ),
        ),
      );

      final barRight = tester.getBottomRight(find.byType(ClipRRect).first).dx;
      final buttonRight = tester.getBottomRight(find.byType(FilledButton)).dx;
      expect(buttonRight, closeTo(barRight, 1));
    });

    testWidgets('handles zero totals, bar segment tap, and expanded item tap', (
      tester,
    ) async {
      ExpressiveChartSelection? lastSelection;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ExpressiveSegmentChart(
              points: const [
                ExpressiveChartPoint(label: 'Zero A', value: 0),
                ExpressiveChartPoint(label: 'Zero B', value: 0),
              ],
              isExpanded: true,
              onSelectionChanged: (s) => lastSelection = s,
            ),
          ),
        ),
      );

      // Tap expanded item
      await tester.tap(find.text('Zero B'));
      await tester.pump();
      expect(lastSelection?.index, 1);

      // Tap directly on a segment in the proportional bar
      final barSegments = find.descendant(
        of: find.byType(ClipRRect).first,
        matching: find.byType(GestureDetector),
      );
      await tester.tap(barSegments.first);
      await tester.pump();
      expect(lastSelection?.index, 0);
    });
  });
}
