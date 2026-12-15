import 'dart:ui';

import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/widgets/material_bar_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const samplePoints = [
    ExpressiveChartPoint(label: 'L', value: 1.1, tooltipLabel: 'Lun, 7 dic'),
    ExpressiveChartPoint(label: 'M', value: 2, tooltipLabel: 'Mar, 8 dic'),
    ExpressiveChartPoint(label: 'X', value: 2, tooltipLabel: 'Mié, 9 dic'),
    ExpressiveChartPoint(label: 'J', value: 1.27, tooltipLabel: 'Jue, 10 dic'),
    ExpressiveChartPoint(label: 'V', value: 0.64, tooltipLabel: 'Vie, 11 dic'),
    ExpressiveChartPoint(label: 'S', value: 4.49, tooltipLabel: 'Sáb, 12 dic'),
    ExpressiveChartPoint(
      label: 'D',
      value: 5.67,
      tooltipLabel: 'Dom, 13 dic',
      isHighlighted: true,
    ),
  ];

  group('MaterialExpressiveBarChart', () {
    testWidgets('renders empty state when points are empty', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveBarChart(
              chart: ExpressiveBarChart(points: []),
            ),
          ),
        ),
      );

      expect(find.text('No data available'), findsOneWidget);
    });

    testWidgets('renders bars and supports mouse hover and touch tap', (
      tester,
    ) async {
      ExpressiveChartSelection? latestSelection;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(useMaterial3: true),
          home: Scaffold(
            body: SizedBox(
              width: 360,
              child: MaterialExpressiveBarChart(
                chart: ExpressiveBarChart(
                  points: samplePoints,
                  unit: 'km',
                  referenceLine: const ExpressiveChartReferenceLine(
                    value: 8.05,
                    label: '8,05',
                  ),
                  onSelectionChanged: (s) => latestSelection = s,
                ),
              ),
            ),
          ),
        ),
      );

      final chartFinder = find.byType(MaterialExpressiveBarChart);
      expect(chartFinder, findsOneWidget);

      // Mouse hover over last bar
      final pointer = TestPointer(1, PointerDeviceKind.mouse);
      await tester.sendEventToBinding(pointer.addPointer());
      addTearDown(pointer.removePointer);
      final rightPos = tester.getCenter(chartFinder) + const Offset(100, 0);
      await tester.sendEventToBinding(pointer.hover(rightPos));
      await tester.pump();

      expect(latestSelection, isNotNull);
      expect(find.text(latestSelection!.tooltipLabel!), findsOneWidget);

      // Mouse exit clears selection
      await tester.sendEventToBinding(pointer.hover(const Offset(-50, -50)));
      await tester.pump();
      expect(latestSelection, isNull);

      // Touch press-and-hold shows selection, release clears it
      final touch = await tester.startGesture(tester.getCenter(chartFinder));
      await tester.pump();
      expect(latestSelection, isNotNull);
      await touch.up();
      await tester.pump();
      expect(latestSelection, isNull);

      // Long press drag updates selection and clears on release
      final longPress = await tester.startGesture(
        tester.getCenter(chartFinder),
      );
      await tester.pump(const Duration(milliseconds: 600));
      expect(latestSelection, isNotNull);
      await longPress.moveBy(const Offset(40, 0));
      await tester.pump();
      expect(latestSelection, isNotNull);
      await longPress.up();
      await tester.pump();
      expect(latestSelection, isNull);
    });

    testWidgets(
      'covers light mode, grid lines, value labels, ticks, dashed ref, '
      'tiny bar clamp, and repaint',
      (tester) async {
        const tinyPoints = [
          ExpressiveChartPoint(label: 'A', value: 0.1),
          ExpressiveChartPoint(label: 'B', value: 100),
        ];

        Widget buildChart({
          required List<ExpressiveChartPoint> points,
          required Color barColor,
        }) {
          return MaterialApp(
            theme: ThemeData.light(useMaterial3: true),
            home: Scaffold(
              body: SizedBox(
                width: 360,
                child: MaterialExpressiveBarChart(
                  chart: ExpressiveBarChart(
                    points: points,
                    barColor: barColor,
                    showGridLines: true,
                    showValueLabels: true,
                    showXAxisTicks: true,
                    referenceLine: const ExpressiveChartReferenceLine(
                      value: 50,
                      isDashed: true,
                    ),
                  ),
                ),
              ),
            ),
          );
        }

        await tester.pumpWidget(
          buildChart(points: tinyPoints, barColor: Colors.teal),
        );

        final canvasFinder = find.descendant(
          of: find.byType(MaterialExpressiveBarChart),
          matching: find.byType(CustomPaint),
        );
        // Tap tiny bar on the left to hit scrubber barHeight < 6 clamp and
        // light-mode tooltip
        final touch = await tester.startGesture(
          tester.getTopLeft(canvasFinder) + const Offset(30, 80),
        );
        await tester.pump();
        await touch.up();
        await tester.pump();

        // Pointer cancel clears selection cleanly
        final cancelled = await tester.startGesture(
          tester.getCenter(canvasFinder),
        );
        await tester.pump();
        await cancelled.cancel();
        await tester.pump();

        // Trigger shouldRepaint with new points and color
        await tester.pumpWidget(
          buildChart(
            points: const [
              ExpressiveChartPoint(label: 'A', value: 20),
              ExpressiveChartPoint(label: 'B', value: 80),
            ],
            barColor: Colors.indigo,
          ),
        );
        await tester.pump();
        expect(find.byType(MaterialExpressiveBarChart), findsOneWidget);

        // Zero-width plot guard
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: SizedBox(
                width: 20,
                child: MaterialExpressiveBarChart(
                  chart: ExpressiveBarChart(points: tinyPoints),
                ),
              ),
            ),
          ),
        );
        await tester.tapAt(
          tester.getCenter(find.byType(MaterialExpressiveBarChart)),
        );
        await tester.pump();
      },
    );
  });
}
