import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_bar_chart.dart';
import 'package:expressive_kit/src/material/widgets/material_bar_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('ExpressiveBarChart', () {
    test('assertions for yAxisTicks and height', () {
      expect(
        () => ExpressiveBarChart(points: const [], yAxisTicks: 1),
        throwsAssertionError,
      );
      expect(
        () => ExpressiveBarChart(points: const [], height: 0),
        throwsAssertionError,
      );
    });

    testWidgets('dispatches to Material by default and Fluent when requested', (
      tester,
    ) async {
      const points = [
        ExpressiveChartPoint(label: 'A', value: 10),
        ExpressiveChartPoint(label: 'B', value: 25),
      ];

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ExpressiveBarChart(
              points: points,
              designSystem: ExpressiveDesignSystem.material,
            ),
          ),
        ),
      );
      expect(find.byType(MaterialExpressiveBarChart), findsOneWidget);
      expect(find.byType(FluentBarChart), findsNothing);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ExpressiveBarChart(
              points: points,
              designSystem: ExpressiveDesignSystem.fluent,
            ),
          ),
        ),
      );
      expect(find.byType(FluentBarChart), findsOneWidget);
      expect(find.byType(MaterialExpressiveBarChart), findsNothing);
    });

    testWidgets('auto designSystem resolves Fluent on Windows', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(platform: TargetPlatform.windows),
          home: const Scaffold(
            body: ExpressiveBarChart(
              points: [ExpressiveChartPoint(label: 'A', value: 5)],
            ),
          ),
        ),
      );
      expect(find.byType(FluentBarChart), findsOneWidget);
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
          home: Scaffold(body: ExpressiveBarChart(points: [])),
        ),
      );
      expect(find.text('No hay datos disponibles'), findsOneWidget);
    });

    testWidgets('handles negative, zero, single point, and non-interactive', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ExpressiveBarChart(
              points: [
                ExpressiveChartPoint(label: 'Neg', value: -10),
                ExpressiveChartPoint(label: 'Zero', value: 0),
                ExpressiveChartPoint(label: 'Pos', value: 15),
              ],
              interactive: false,
            ),
          ),
        ),
      );
      expect(find.byType(ExpressiveBarChart), findsOneWidget);
    });
  });
}
