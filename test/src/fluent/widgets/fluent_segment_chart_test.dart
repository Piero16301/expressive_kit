import 'dart:ui';

import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_segment_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const samplePoints = [
    ExpressiveChartPoint(
      label: 'First Legend',
      value: 40,
      tooltipLabel: 'This is the first legend of the chart',
      color: Color(0xFF5C005C),
    ),
    ExpressiveChartPoint(
      label: 'Second Legend',
      value: 23,
      tooltipLabel: 'This is the second legend of the chart',
      color: Color(0xFFE81123),
    ),
    ExpressiveChartPoint(
      label: 'Third Legend',
      value: 32,
      color: Color(0xFF0078D4),
    ),
    ExpressiveChartPoint(
      label: 'Fourth Legend',
      value: 75,
      color: Color(0xFF107C10),
    ),
  ];

  group('FluentSegmentChart', () {
    testWidgets('renders localized empty state when points are empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('es'),
          localizationsDelegates:
              ExpressiveLocalizations.localizationsDelegates,
          supportedLocales: ExpressiveLocalizations.supportedLocales,
          home: Scaffold(
            body: FluentSegmentChart(chart: ExpressiveSegmentChart(points: [])),
          ),
        ),
      );

      expect(find.text('No hay datos disponibles'), findsOneWidget);
    });

    testWidgets(
      'renders light/dark stacked bar, hover/touch callout, and legend focus',
      (tester) async {
        ExpressiveChartSelection? lastSelection;
        (ExpressiveChartPoint, int)? lastAction;

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark(useMaterial3: true),
            home: Scaffold(
              body: SizedBox(
                width: 600,
                child: FluentSegmentChart(
                  chart: ExpressiveSegmentChart(
                    points: samplePoints,
                    totalLabel: 'Stacked bar chart',
                    actionLabel: 'Details',
                    onSelectionChanged: (s) => lastSelection = s,
                    onActionPressed: (point, idx) => lastAction = (point, idx),
                  ),
                ),
              ),
            ),
          ),
        );

        expect(find.text('Stacked bar chart'), findsOneWidget);
        expect(find.text('170'), findsOneWidget);
        expect(find.text('First Legend'), findsOneWidget);
        expect(find.text('Second Legend'), findsOneWidget);

        // Action button callback
        await tester.tap(find.text('Details'));
        await tester.pump();
        expect(lastAction?.$1.label, 'First Legend');
        expect(lastAction?.$2, 0);

        // Hover over first segment -> shows callout
        final segments = find.descendant(
          of: find.byType(FluentSegmentChart),
          matching: find.byType(AnimatedContainer),
        );
        final pointer = TestPointer(1, PointerDeviceKind.mouse);
        await tester.sendEventToBinding(pointer.addPointer());
        addTearDown(pointer.removePointer);
        await tester.sendEventToBinding(
          pointer.hover(tester.getCenter(segments.first)),
        );
        await tester.pump();

        expect(
          find.text('This is the first legend of the chart'),
          findsOneWidget,
        );
        expect(find.text('40'), findsOneWidget);

        // Hover exit clears callout
        await tester.sendEventToBinding(pointer.hover(const Offset(-50, -50)));
        await tester.pump();
        expect(
          find.text('This is the first legend of the chart'),
          findsNothing,
        );

        // Touch press-and-hold on segment shows callout, release hides it
        final touch = await tester.startGesture(
          tester.getCenter(segments.first),
        );
        await tester.pump();
        expect(
          find.text('This is the first legend of the chart'),
          findsOneWidget,
        );
        await touch.up();
        await tester.pump();
        expect(
          find.text('This is the first legend of the chart'),
          findsNothing,
        );

        // Hover legend item & tap to pin isolation, tap again to clear
        await tester.sendEventToBinding(
          pointer.hover(tester.getCenter(find.text('Second Legend'))),
        );
        await tester.pump();
        await tester.tap(find.text('Second Legend'));
        await tester.pump();
        expect(lastSelection?.index, 1);
        expect(lastSelection?.label, 'Second Legend');

        // Exit legend hover
        await tester.sendEventToBinding(pointer.hover(const Offset(-50, -50)));
        await tester.pump();

        await tester.tap(find.text('Second Legend'));
        await tester.pump();

        // Pointer cancel on segment clears callout
        final cancelledTouch = await tester.startGesture(
          tester.getCenter(segments.first),
        );
        await tester.pump();
        await cancelledTouch.cancel();
        await tester.pump();
        expect(
          find.text('This is the first legend of the chart'),
          findsNothing,
        );
      },
    );

    testWidgets('handles zero totals and compact itemIconBuilder dimming', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 500,
              child: FluentSegmentChart(
                chart: ExpressiveSegmentChart(
                  points: const [
                    ExpressiveChartPoint(label: 'Zero 1', value: 0),
                    ExpressiveChartPoint(label: 'Zero 2', value: 0),
                  ],
                  itemIconBuilder: (context, point, index, isSelected) =>
                      const Icon(Icons.star, size: 12),
                ),
              ),
            ),
          ),
        ),
      );

      // Pin first legend item so second item icon becomes dimmed
      await tester.tap(find.text('Zero 1').last);
      await tester.pump();
      expect(find.byIcon(Icons.star), findsNWidgets(2));
    });

    testWidgets('renders expanded list with itemIconBuilder in light mode', (
      tester,
    ) async {
      ExpressiveChartSelection? lastSelection;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light(useMaterial3: true),
          home: Scaffold(
            body: SizedBox(
              width: 500,
              height: 400,
              child: FluentSegmentChart(
                chart: ExpressiveSegmentChart(
                  points: samplePoints,
                  isExpanded: true,
                  itemIconBuilder: (context, point, index, isSelected) =>
                      const Icon(Icons.circle, size: 12),
                  onSelectionChanged: (s) => lastSelection = s,
                ),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(LinearProgressIndicator), findsNWidgets(4));
      await tester.tap(find.text('Third Legend'));
      await tester.pump();
      expect(lastSelection?.index, 2);
    });

    testWidgets('hugs content in expanded mode and handles narrow header', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ListView(
              children: [
                FluentSegmentChart(
                  chart: ExpressiveSegmentChart(
                    points: samplePoints,
                    isExpanded: true,
                    unit: 'USD',
                    valueFormatter: (v) => '${v.toStringAsFixed(1)} pts',
                    onActionPressed: (_, _) {},
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(LinearProgressIndicator), findsNWidgets(4));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 320,
              height: 600,
              child: Align(
                alignment: Alignment.topCenter,
                child: FluentSegmentChart(
                  chart: ExpressiveSegmentChart(
                    points: [
                      ExpressiveChartPoint(label: 'A', value: 40),
                      ExpressiveChartPoint(label: 'B', value: 60),
                    ],
                    isExpanded: true,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final chartHeight = tester
          .getSize(find.byType(FluentSegmentChart))
          .height;
      expect(chartHeight, lessThan(400));
    });
  });
}
