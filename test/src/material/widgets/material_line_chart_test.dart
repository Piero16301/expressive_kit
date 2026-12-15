import 'dart:ui';

import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/widgets/material_line_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const seriesA = ExpressiveChartSeries(
    id: 'resting',
    name: 'Dentro del intervalo',
    unit: 'ppm',
    points: [
      ExpressiveChartPoint(label: 'M', value: 74, tooltipLabel: 'Mar, 8 dic'),
      ExpressiveChartPoint(label: 'X', value: 74, tooltipLabel: 'Mié, 9 dic'),
      ExpressiveChartPoint(label: 'J', value: 74, tooltipLabel: 'Jue, 10 dic'),
      ExpressiveChartPoint(label: 'V', value: 72, tooltipLabel: 'Vie, 11 dic'),
      ExpressiveChartPoint(label: 'S', value: 71, tooltipLabel: 'Sáb, 12 dic'),
      ExpressiveChartPoint(label: 'D', value: 73, tooltipLabel: 'Dom, 13 dic'),
      ExpressiveChartPoint(
        label: 'L',
        value: 72,
        tooltipLabel: 'Lun, 14 dic',
        isHighlighted: true,
      ),
    ],
  );

  const seriesB = ExpressiveChartSeries(
    id: 'target',
    name: 'Objetivo',
    unit: 'ppm',
    points: [
      ExpressiveChartPoint(label: 'M', value: 70),
      ExpressiveChartPoint(label: 'X', value: 70),
      ExpressiveChartPoint(label: 'J', value: 70),
      ExpressiveChartPoint(label: 'V', value: 70),
      ExpressiveChartPoint(label: 'S', value: 70),
      ExpressiveChartPoint(label: 'D', value: 70),
      ExpressiveChartPoint(label: 'L', value: 70),
    ],
  );

  group('MaterialExpressiveLineChart', () {
    testWidgets('renders empty state when series are empty', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveLineChart(
              chart: ExpressiveLineChart(series: []),
            ),
          ),
        ),
      );

      expect(find.text('No data available'), findsOneWidget);
    });

    testWidgets(
      'renders overlapping series, range band, scrubber, and legend toggle',
      (tester) async {
        ExpressiveChartSelection? latestSelection;

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark(useMaterial3: true),
            home: Scaffold(
              body: SizedBox(
                width: 520,
                child: MaterialExpressiveLineChart(
                  chart: ExpressiveLineChart(
                    series: const [seriesA, seriesB],
                    rangeBand: const ExpressiveChartRangeBand(
                      min: 66,
                      max: 76,
                      label: 'Intervalo personal',
                      perPointRanges: [
                        ExpressiveChartRangePoint(min: 66, max: 75),
                        ExpressiveChartRangePoint(min: 67, max: 75),
                        ExpressiveChartRangePoint(min: 67, max: 76),
                        ExpressiveChartRangePoint(min: 67, max: 75),
                        ExpressiveChartRangePoint(min: 67, max: 75),
                        ExpressiveChartRangePoint(min: 68, max: 75),
                        ExpressiveChartRangePoint(min: 68, max: 75),
                      ],
                    ),
                    onSelectionChanged: (s) => latestSelection = s,
                  ),
                ),
              ),
            ),
          ),
        );

        expect(find.text('Intervalo personal'), findsOneWidget);
        expect(find.text('Dentro del intervalo'), findsOneWidget);
        expect(find.text('Objetivo'), findsOneWidget);

        // Touch drag across chart shows selection while pressed, clears on up
        final canvasFinder = find.descendant(
          of: find.byType(MaterialExpressiveLineChart),
          matching: find.byType(CustomPaint),
        );
        final touch = await tester.startGesture(tester.getCenter(canvasFinder));
        await touch.moveBy(const Offset(40, 0));
        await tester.pump();
        expect(latestSelection, isNotNull);
        expect(latestSelection!.entries.length, 2);
        await touch.up();
        await tester.pump();
        expect(latestSelection, isNull);

        // Hover across chart
        final pointer = TestPointer(1, PointerDeviceKind.mouse);
        await tester.sendEventToBinding(pointer.addPointer());
        addTearDown(pointer.removePointer);
        await tester.sendEventToBinding(
          pointer.hover(tester.getCenter(canvasFinder)),
        );
        await tester.pump();
        expect(latestSelection, isNotNull);

        // Toggle second series off via legend
        await tester.ensureVisible(find.text('Objetivo').last);
        await tester.tap(find.text('Objetivo').last);
        await tester.pump();
        expect(latestSelection!.entries.length, 1);

        // Toggle first series off too -> selection becomes null
        await tester.ensureVisible(find.text('Dentro del intervalo').last);
        await tester.tap(find.text('Dentro del intervalo').last);
        await tester.pump();
        expect(latestSelection, isNull);

        // Scrub while all series are hidden
        await tester.sendEventToBinding(
          pointer.hover(tester.getCenter(canvasFinder) + const Offset(35, 0)),
        );
        await tester.pump();
        expect(latestSelection, isNull);

        // Toggle first series back ON, then hover exit
        await tester.tap(find.text('Dentro del intervalo').last);
        await tester.pump();
        await tester.sendEventToBinding(pointer.hover(const Offset(-50, -50)));
        await tester.pump();
        expect(latestSelection, isNull);
      },
    );

    testWidgets('covers light mode, gridLines, uniform rangeBand, solid/dashed '
        'annotations, solid referenceLine, and repaint', (tester) async {
      Widget buildChart(List<ExpressiveChartSeries> s) {
        return MaterialApp(
          theme: ThemeData.light(useMaterial3: true),
          home: Scaffold(
            body: SizedBox(
              width: 480,
              child: MaterialExpressiveLineChart(
                chart: ExpressiveLineChart(
                  series: s,
                  showGridLines: true,
                  rangeBand: const ExpressiveChartRangeBand(min: 68, max: 75),
                  referenceLine: const ExpressiveChartReferenceLine(value: 72),
                  annotations: const [
                    ExpressiveChartAnnotation(
                      pointIndex: 1,
                      label: 'Solid',
                      isDashed: false,
                    ),
                    ExpressiveChartAnnotation(pointIndex: 3, label: 'Dashed'),
                  ],
                ),
              ),
            ),
          ),
        );
      }

      await tester.pumpWidget(buildChart(const [seriesA, seriesB]));
      final canvasFinder = find.descendant(
        of: find.byType(MaterialExpressiveLineChart),
        matching: find.byType(CustomPaint),
      );
      final touch = await tester.startGesture(tester.getCenter(canvasFinder));
      await tester.pump();
      await touch.up();
      await tester.pump();

      // Trigger shouldRepaint with updated series
      await tester.pumpWidget(buildChart(const [seriesA]));
      await tester.pump();
      expect(find.byType(MaterialExpressiveLineChart), findsOneWidget);
    });
  });
}
