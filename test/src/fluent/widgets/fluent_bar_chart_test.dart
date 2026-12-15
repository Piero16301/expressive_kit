import 'dart:ui';

import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_bar_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const samplePoints = [
    ExpressiveChartPoint(label: '10', value: 51, color: Color(0xFFE3008C)),
    ExpressiveChartPoint(label: '30', value: 14, color: Color(0xFF886CE4)),
    ExpressiveChartPoint(label: '40', value: 66, color: Color(0xFF9E3A9A)),
    ExpressiveChartPoint(label: '62', value: 16, color: Color(0xFF886CE4)),
    ExpressiveChartPoint(label: '67', value: 89, color: Color(0xFF567999)),
  ];

  group('FluentBarChart', () {
    testWidgets('renders empty state when points are empty', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: FluentBarChart(chart: ExpressiveBarChart(points: [])),
          ),
        ),
      );

      expect(find.text('No data available'), findsOneWidget);
    });

    testWidgets(
      'renders bars in light/dark and shows Fluent callout on hover',
      (tester) async {
        ExpressiveChartSelection? latestSelection;

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.light(useMaterial3: true),
            home: Scaffold(
              body: SizedBox(
                width: 480,
                child: FluentBarChart(
                  chart: ExpressiveBarChart(
                    points: samplePoints,
                    onSelectionChanged: (s) => latestSelection = s,
                  ),
                ),
              ),
            ),
          ),
        );

        final chartFinder = find.byType(FluentBarChart);
        expect(chartFinder, findsOneWidget);

        final pointer = TestPointer(1, PointerDeviceKind.mouse);
        await tester.sendEventToBinding(pointer.addPointer());
        addTearDown(pointer.removePointer);
        await tester.sendEventToBinding(
          pointer.hover(tester.getCenter(chartFinder)),
        );
        await tester.pump();

        expect(latestSelection, isNotNull);
        expect(find.text('66'), findsOneWidget);

        // Exit hover
        await tester.sendEventToBinding(pointer.hover(const Offset(-50, -50)));
        await tester.pump();
        expect(latestSelection, isNull);

        // Touch press-and-hold shows callout, release clears it
        final touch = await tester.startGesture(tester.getCenter(chartFinder));
        await tester.pump();
        expect(latestSelection, isNotNull);
        await touch.up();
        await tester.pump();
        expect(latestSelection, isNull);
      },
    );

    testWidgets(
      'covers dark mode, solid and dashed reference lines, and repaint',
      (tester) async {
        Widget buildChart({
          required List<ExpressiveChartPoint> points,
          required ExpressiveChartReferenceLine referenceLine,
          Color? barColor,
        }) {
          return MaterialApp(
            theme: ThemeData.dark(useMaterial3: true),
            home: Scaffold(
              body: SizedBox(
                width: 480,
                child: FluentBarChart(
                  chart: ExpressiveBarChart(
                    points: points,
                    barColor: barColor,
                    referenceLine: referenceLine,
                  ),
                ),
              ),
            ),
          );
        }

        await tester.pumpWidget(
          buildChart(
            points: samplePoints,
            referenceLine: const ExpressiveChartReferenceLine(value: 50),
          ),
        );

        await tester.pumpWidget(
          buildChart(
            points: const [
              ExpressiveChartPoint(label: '10', value: 30),
              ExpressiveChartPoint(label: '20', value: 70),
            ],
            barColor: Colors.blue,
            referenceLine: const ExpressiveChartReferenceLine(
              value: 60,
              isDashed: true,
            ),
          ),
        );
        await tester.pump();
        expect(find.byType(FluentBarChart), findsOneWidget);

        // Zero-width plot guard
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: SizedBox(
                width: 20,
                child: FluentBarChart(
                  chart: ExpressiveBarChart(points: samplePoints),
                ),
              ),
            ),
          ),
        );
        await tester.tapAt(tester.getCenter(find.byType(FluentBarChart)));
        await tester.pump();
      },
    );
  });
}
