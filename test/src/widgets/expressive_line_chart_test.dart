import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_line_chart.dart';
import 'package:expressive_kit/src/material/widgets/material_line_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('ExpressiveLineChart', () {
    test('assertions for yAxisTicks and height', () {
      expect(
        () => ExpressiveLineChart(series: const [], yAxisTicks: 1),
        throwsAssertionError,
      );
      expect(
        () => ExpressiveLineChart(series: const [], height: 0),
        throwsAssertionError,
      );
    });

    testWidgets('dispatches to Material and Fluent correctly', (tester) async {
      const series = [
        ExpressiveChartSeries(
          id: 's1',
          name: 'Series 1',
          points: [
            ExpressiveChartPoint(label: '1', value: 10),
            ExpressiveChartPoint(label: '2', value: 20),
          ],
        ),
      ];

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ExpressiveLineChart(
              series: series,
              designSystem: ExpressiveDesignSystem.material,
            ),
          ),
        ),
      );
      expect(find.byType(MaterialExpressiveLineChart), findsOneWidget);
      expect(find.byType(FluentLineChart), findsNothing);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ExpressiveLineChart(
              series: series,
              designSystem: ExpressiveDesignSystem.fluent,
            ),
          ),
        ),
      );
      expect(find.byType(FluentLineChart), findsOneWidget);
      expect(find.byType(MaterialExpressiveLineChart), findsNothing);
    });

    testWidgets('supports 3+ overlapping series with mismatched lengths', (
      tester,
    ) async {
      const multiSeries = [
        ExpressiveChartSeries(
          id: 's1',
          name: 'One',
          points: [
            ExpressiveChartPoint(label: 'A', value: 10),
            ExpressiveChartPoint(label: 'B', value: 20),
            ExpressiveChartPoint(label: 'C', value: 15),
          ],
        ),
        ExpressiveChartSeries(
          id: 's2',
          name: 'Two',
          isDashed: true,
          markerShape: ExpressiveChartMarkerShape.diamond,
          points: [
            ExpressiveChartPoint(label: 'A', value: 12),
            ExpressiveChartPoint(label: 'B', value: 18),
          ],
        ),
        ExpressiveChartSeries(
          id: 's3',
          name: 'Three',
          markerShape: ExpressiveChartMarkerShape.square,
          points: [
            ExpressiveChartPoint(label: 'A', value: 8),
            ExpressiveChartPoint(label: 'B', value: 24),
            ExpressiveChartPoint(label: 'C', value: 22),
          ],
        ),
      ];

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ExpressiveLineChart(
              series: multiSeries,
              smoothCurves: true,
              referenceLine: ExpressiveChartReferenceLine(
                value: 20,
                isDashed: true,
              ),
            ),
          ),
        ),
      );

      expect(find.text('One'), findsOneWidget);
      expect(find.text('Two'), findsOneWidget);
      expect(find.text('Three'), findsOneWidget);
    });

    testWidgets('uses ExpressiveLocalizations for localized empty state', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('es'),
          localizationsDelegates:
              ExpressiveLocalizations.localizationsDelegates,
          supportedLocales: ExpressiveLocalizations.supportedLocales,
          home: Scaffold(body: ExpressiveLineChart(series: [])),
        ),
      );
      expect(find.text('No hay datos disponibles'), findsOneWidget);
    });
  });
}
