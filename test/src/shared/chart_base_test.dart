import 'package:expressive_kit/src/shared/chart_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('ChartMath', () {
    test('computeYScale handles normal, empty, zero, single, and negative', () {
      final normal = ChartMath.computeYScale(values: [10, 50, 89]);
      expect(normal.min, lessThanOrEqualTo(10));
      expect(normal.max, greaterThanOrEqualTo(89));
      expect(normal.ticks.length, 4);

      final empty = ChartMath.computeYScale(values: const []);
      expect(empty.max, greaterThan(empty.min));

      final allZero = ChartMath.computeYScale(values: [0, 0, 0]);
      expect(allZero.min, 0);
      expect(allZero.max, greaterThan(0));
      expect(allZero.normalize(0), 0);

      final single = ChartMath.computeYScale(values: [72]);
      expect(single.max, greaterThan(single.min));

      final negative = ChartMath.computeYScale(values: [-20, -5, 10]);
      expect(negative.min, lessThanOrEqualTo(-20));
      expect(negative.max, greaterThanOrEqualTo(10));
    });

    test('computeYScale respects explicit minY and maxY and includeZero', () {
      final scale = ChartMath.computeYScale(
        values: [69, 75],
        minY: 64,
        maxY: 78,
      );
      expect(scale.min, 64);
      expect(scale.max, 78);

      final zeroIncluded = ChartMath.computeYScale(
        values: [20, 40],
        includeZero: true,
      );
      expect(zeroIncluded.min, 0);

      final invertedBounds = ChartMath.computeYScale(
        values: [10],
        minY: 100,
        maxY: 50,
      );
      expect(invertedBounds.max, greaterThan(invertedBounds.min));
    });

    test('formatValue formats integers and decimals cleanly', () {
      expect(ChartMath.formatValue(51), '51');
      expect(ChartMath.formatValue(2.5, unit: 'km'), '2.5 km');
      expect(ChartMath.formatValue(0.08), '0.08');
      expect(
        ChartMath.formatValue(72, formatter: (v) => '${v.toInt()} bpm'),
        '72 bpm',
      );
    });

    test('nearestIndexForX maps bar and line coordinates safely', () {
      expect(ChartMath.nearestIndexForX(10, 0, 100, 1), 0);
      expect(ChartMath.nearestIndexForX(0, 0, 100, 5, isBar: true), 0);
      expect(ChartMath.nearestIndexForX(99, 0, 100, 5, isBar: true), 4);
      expect(ChartMath.nearestIndexForX(50, 0, 100, 5), 2);
    });

    test('computeTooltipPosition clamps within chart bounds', () {
      final pos = ChartMath.computeTooltipPosition(
        anchorX: 290,
        anchorY: 10,
        chartSize: const Size(300, 200),
        tooltipSize: const Size(120, 60),
      );
      expect(pos.dx, greaterThanOrEqualTo(4));
      expect(pos.dx + 120, lessThanOrEqualTo(296));
      expect(pos.dy, greaterThanOrEqualTo(4));
      expect(pos.dy + 60, lessThanOrEqualTo(196));
    });
  });
}
