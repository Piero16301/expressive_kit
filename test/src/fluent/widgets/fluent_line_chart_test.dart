import 'dart:ui';

import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_line_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const series1 = ExpressiveChartSeries(
    id: 'legacy',
    name: 'From_Legacy_to_O365',
    color: Color(0xFF57811B),
    points: [
      ExpressiveChartPoint(label: '03/03', value: 297),
      ExpressiveChartPoint(label: '03/04', value: 284),
      ExpressiveChartPoint(label: '03/05', value: 282),
      ExpressiveChartPoint(label: '03/06', value: 295),
      ExpressiveChartPoint(
        label: '03/07',
        value: 294,
        tooltipLabel: '7 Mar 2020, 00:00 GMT',
      ),
      ExpressiveChartPoint(label: '03/08', value: 300),
      ExpressiveChartPoint(label: '03/09', value: 298),
    ],
  );

  const series2 = ExpressiveChartSeries(
    id: 'all',
    name: 'All',
    color: Color(0xFFC19C00),
    markerShape: ExpressiveChartMarkerShape.square,
    points: [
      ExpressiveChartPoint(label: '03/03', value: 292),
      ExpressiveChartPoint(label: '03/04', value: 287),
      ExpressiveChartPoint(label: '03/05', value: 287),
      ExpressiveChartPoint(label: '03/06', value: 292),
      ExpressiveChartPoint(
        label: '03/07',
        value: 287,
        tooltipLabel: '7 Mar 2020, 00:00 GMT',
      ),
      ExpressiveChartPoint(label: '03/08', value: 297),
      ExpressiveChartPoint(label: '03/09', value: 292),
    ],
  );

  group('FluentLineChart', () {
    testWidgets('renders empty state when series are empty', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: FluentLineChart(chart: ExpressiveLineChart(series: [])),
          ),
        ),
      );

      expect(find.text('No data available'), findsOneWidget);
    });

    testWidgets(
      'renders overlapping series, annotations, legend, and multi-series '
      'callout',
      (tester) async {
        ExpressiveChartSelection? latestSelection;

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark(useMaterial3: true),
            home: Scaffold(
              body: SizedBox(
                width: 560,
                child: FluentLineChart(
                  chart: ExpressiveLineChart(
                    series: const [series1, series2],
                    annotations: const [
                      ExpressiveChartAnnotation(
                        pointIndex: 1,
                        label: '3 events',
                      ),
                      ExpressiveChartAnnotation(
                        pointIndex: 3,
                        label: 'event 4',
                      ),
                      ExpressiveChartAnnotation(
                        pointIndex: 5,
                        label: 'event 5',
                      ),
                    ],
                    onSelectionChanged: (s) => latestSelection = s,
                  ),
                ),
              ),
            ),
          ),
        );

        expect(find.text('From_Legacy_to_O365'), findsOneWidget);
        expect(find.text('All'), findsOneWidget);

        // Hover over chart
        final canvasFinder = find.descendant(
          of: find.byType(FluentLineChart),
          matching: find.byType(CustomPaint),
        );
        final pointer = TestPointer(1, PointerDeviceKind.mouse);
        await tester.sendEventToBinding(pointer.addPointer());
        addTearDown(pointer.removePointer);
        await tester.sendEventToBinding(
          pointer.hover(tester.getCenter(canvasFinder)),
        );
        await tester.pump();

        expect(latestSelection, isNotNull);
        expect(latestSelection!.entries.length, 2);

        // Tap legend item to hide series 2
        await tester.ensureVisible(find.text('All').last);
        await tester.tap(find.text('All').last);
        await tester.pump();
        expect(latestSelection!.entries.length, 1);

        // Drag to update selection with 1 visible series, clears on release
        final touch = await tester.startGesture(tester.getCenter(canvasFinder));
        await touch.moveBy(const Offset(120, 0));
        await tester.pump();
        expect(latestSelection!.entries.length, 1);
        await touch.up();
        await tester.pump();
        expect(latestSelection, isNull);

        // Re-hover so legend toggle with active selection can be tested
        await tester.sendEventToBinding(
          pointer.hover(tester.getCenter(canvasFinder)),
        );
        await tester.pump();
        expect(latestSelection, isNotNull);

        // Toggle remaining series off -> selection becomes null
        await tester.ensureVisible(find.text('From_Legacy_to_O365').last);
        await tester.tap(find.text('From_Legacy_to_O365').last);
        await tester.pump();
        expect(latestSelection, isNull);

        // Scrub while all series are hidden
        await tester.sendEventToBinding(
          pointer.hover(tester.getCenter(canvasFinder) + const Offset(40, 0)),
        );
        await tester.pump();
        expect(latestSelection, isNull);

        // Toggle back ON, then hover exit
        await tester.tap(find.text('From_Legacy_to_O365').last);
        await tester.pump();
        await tester.sendEventToBinding(pointer.hover(const Offset(-50, -50)));
        await tester.pump();
        expect(latestSelection, isNull);
      },
    );

    testWidgets(
      'covers light mode, rangeBand with label, dashed/solid referenceLine, '
      'solid annotation, highlighted point, and repaint',
      (tester) async {
        const highlightedSeries = ExpressiveChartSeries(
          id: 's1',
          name: 'Metric',
          isDashed: true,
          points: [
            ExpressiveChartPoint(label: 'A', value: 10),
            ExpressiveChartPoint(label: 'B', value: 25, isHighlighted: true),
            ExpressiveChartPoint(label: 'C', value: 18),
          ],
        );

        Widget buildChart({
          required List<ExpressiveChartSeries> s,
          required ExpressiveChartReferenceLine ref,
        }) {
          return MaterialApp(
            theme: ThemeData.light(useMaterial3: true),
            home: Scaffold(
              body: SizedBox(
                width: 480,
                child: FluentLineChart(
                  chart: ExpressiveLineChart(
                    series: s,
                    showPoints: true,
                    rangeBand: const ExpressiveChartRangeBand(
                      min: 12,
                      max: 22,
                      label: 'Target',
                    ),
                    referenceLine: ref,
                    annotations: const [
                      ExpressiveChartAnnotation(
                        pointIndex: 1,
                        label: 'Solid',
                        isDashed: false,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }

        await tester.pumpWidget(
          buildChart(
            s: const [highlightedSeries],
            ref: const ExpressiveChartReferenceLine(value: 20),
          ),
        );
        expect(find.text('Target'), findsOneWidget);

        await tester.pumpWidget(
          buildChart(
            s: const [series1],
            ref: const ExpressiveChartReferenceLine(value: 290, isDashed: true),
          ),
        );
        await tester.pump();
        expect(find.byType(FluentLineChart), findsOneWidget);
      },
    );
  });
}
