// Non-const constructors are intentionally exercised for runtime coverage.
// ignore_for_file: prefer_const_constructors
import 'package:expressive_kit/expressive_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('expressive_chart_data', () {
    test('ExpressiveChartPoint supports equality, props, and copyWith', () {
      final point = ExpressiveChartPoint(
        label: 'L',
        value: 2.5,
        x: 1,
        tooltipLabel: 'Lun, 7 dic',
        formattedValue: '2.5 km',
        color: Colors.teal,
        isHighlighted: true,
        metadata: 'id-1',
      );

      expect(
        point,
        equals(
          ExpressiveChartPoint(
            label: 'L',
            value: 2.5,
            x: 1,
            tooltipLabel: 'Lun, 7 dic',
            formattedValue: '2.5 km',
            color: Colors.teal,
            isHighlighted: true,
            metadata: 'id-1',
          ),
        ),
      );

      final unchanged = point.copyWith();
      expect(unchanged, equals(point));

      final updated = point.copyWith(
        label: 'M',
        value: 5,
        x: 2,
        tooltipLabel: 'Mar',
        formattedValue: '5 km',
        color: Colors.blue,
        isHighlighted: false,
        metadata: 'id-2',
      );
      expect(updated.label, 'M');
      expect(updated.value, 5);
      expect(updated.x, 2);
      expect(updated.tooltipLabel, 'Mar');
      expect(updated.formattedValue, '5 km');
      expect(updated.color, Colors.blue);
      expect(updated.isHighlighted, isFalse);
      expect(updated.metadata, 'id-2');
    });

    test('ExpressiveChartSeries supports equality, props, and copyWith', () {
      final series = ExpressiveChartSeries(
        id: 'hr',
        name: 'Frecuencia',
        points: const [ExpressiveChartPoint(label: 'M', value: 72)],
        color: Colors.green,
        unit: 'ppm',
        strokeWidth: 3,
        isDashed: true,
        showPoints: false,
        markerShape: ExpressiveChartMarkerShape.square,
      );

      expect(
        series,
        equals(
          ExpressiveChartSeries(
            id: 'hr',
            name: 'Frecuencia',
            points: const [ExpressiveChartPoint(label: 'M', value: 72)],
            color: Colors.green,
            unit: 'ppm',
            strokeWidth: 3,
            isDashed: true,
            showPoints: false,
            markerShape: ExpressiveChartMarkerShape.square,
          ),
        ),
      );

      expect(series.copyWith(), equals(series));

      final copy = series.copyWith(
        id: 'hr2',
        name: 'Updated',
        points: const [ExpressiveChartPoint(label: 'X', value: 74)],
        color: Colors.red,
        unit: 'bpm',
        strokeWidth: 2,
        isDashed: false,
        showPoints: true,
        markerShape: ExpressiveChartMarkerShape.diamond,
      );
      expect(copy.id, 'hr2');
      expect(copy.name, 'Updated');
      expect(copy.points.length, 1);
      expect(copy.color, Colors.red);
      expect(copy.unit, 'bpm');
      expect(copy.strokeWidth, 2);
      expect(copy.isDashed, isFalse);
      expect(copy.showPoints, isTrue);
      expect(copy.markerShape, ExpressiveChartMarkerShape.diamond);
    });

    test('ExpressiveChartReferenceLine supports equality and copyWith', () {
      final ref = ExpressiveChartReferenceLine(
        value: 8.05,
        label: '8,05',
        color: Colors.teal,
        isDashed: true,
      );
      expect(ref.copyWith(), equals(ref));
      final updated = ref.copyWith(
        value: 10,
        label: '10',
        color: Colors.red,
        isDashed: false,
      );
      expect(updated.value, 10);
      expect(updated.label, '10');
      expect(updated.color, Colors.red);
      expect(updated.isDashed, isFalse);
    });

    test('ExpressiveChartRangePoint and RangeBand enforce min <= max', () {
      expect(
        () => ExpressiveChartRangePoint(min: 10, max: 5),
        throwsAssertionError,
      );
      expect(
        () => ExpressiveChartRangeBand(min: 10, max: 5),
        throwsAssertionError,
      );

      final rp = ExpressiveChartRangePoint(min: 66, max: 75);
      expect(rp, equals(ExpressiveChartRangePoint(min: 66, max: 75)));

      final band = ExpressiveChartRangeBand(
        min: 65,
        max: 76,
        perPointRanges: [rp],
        label: 'Intervalo personal',
        color: Colors.green,
      );
      expect(band.copyWith(), equals(band));
      final updated = band.copyWith(
        min: 60,
        max: 78,
        perPointRanges: const [],
        label: 'Range',
        color: Colors.blue,
      );
      expect(updated.min, 60);
      expect(updated.max, 78);
      expect(updated.perPointRanges, isEmpty);
      expect(updated.label, 'Range');
      expect(updated.color, Colors.blue);
    });

    test('ExpressiveChartAnnotation enforces pointIndex >= 0', () {
      expect(
        () => ExpressiveChartAnnotation(pointIndex: -1, label: 'bad'),
        throwsAssertionError,
      );
      final ann = ExpressiveChartAnnotation(
        pointIndex: 1,
        label: '3 events',
        color: Colors.orange,
      );
      expect(ann.copyWith(), equals(ann));
      final updated = ann.copyWith(
        pointIndex: 2,
        label: 'event 4',
        color: Colors.purple,
        isDashed: false,
      );
      expect(updated.pointIndex, 2);
      expect(updated.label, 'event 4');
      expect(updated.color, Colors.purple);
      expect(updated.isDashed, isFalse);
    });

    test('ExpressiveChartSelection and Entry support equality', () {
      final entry = ExpressiveChartSelectionEntry(
        seriesId: 's1',
        seriesName: 'All',
        point: ExpressiveChartPoint(label: '03/07', value: 287),
        color: Colors.amber,
        unit: r'$',
      );
      expect(
        entry,
        equals(
          ExpressiveChartSelectionEntry(
            seriesId: 's1',
            seriesName: 'All',
            point: ExpressiveChartPoint(label: '03/07', value: 287),
            color: Colors.amber,
            unit: r'$',
          ),
        ),
      );
      final selection = ExpressiveChartSelection(
        index: 4,
        label: '03/07',
        tooltipLabel: '7 Mar 2020',
        entries: [entry],
      );
      expect(
        selection,
        equals(
          ExpressiveChartSelection(
            index: 4,
            label: '03/07',
            tooltipLabel: '7 Mar 2020',
            entries: [entry],
          ),
        ),
      );
      expect(selection.entries, [entry]);
      expect(selection.index, 4);
    });
  });
}
