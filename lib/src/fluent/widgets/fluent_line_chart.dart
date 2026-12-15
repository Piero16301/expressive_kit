import 'dart:math' as math;

import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/models/expressive_chart_data.dart';
import 'package:expressive_kit/src/shared/chart_base.dart';
import 'package:expressive_kit/src/widgets/expressive_line_chart.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Microsoft Fluent 2 de [ExpressiveLineChart].
class FluentLineChart extends StatefulWidget {
  const new({required this.chart, super.key});

  final ExpressiveLineChart chart;

  @override
  State<FluentLineChart> createState() => _FluentLineChartState();
}

class _FluentLineChartState extends State<FluentLineChart> {
  int? _activeIndex;
  final Set<String> _hiddenSeriesIds = <String>{};

  ExpressiveLineChart get chart => widget.chart;

  List<ExpressiveChartSeries> get _visibleSeries => [
    for (final s in chart.series)
      if (!_hiddenSeriesIds.contains(s.id) && s.points.isNotEmpty) s,
  ];

  int get _maxPointCount {
    var maxLen = 0;
    for (final s in chart.series) {
      if (s.points.length > maxLen) maxLen = s.points.length;
    }
    return maxLen;
  }

  void _toggleSeries(String id, List<Color> palette) {
    setState(() {
      if (_hiddenSeriesIds.contains(id)) {
        _hiddenSeriesIds.remove(id);
      } else {
        _hiddenSeriesIds.add(id);
      }
    });
    if (_activeIndex != null) {
      final entries = _buildActiveEntries(_activeIndex, palette);
      if (entries.isEmpty) {
        chart.onSelectionChanged?.call(null);
      } else {
        chart.onSelectionChanged?.call(
          ExpressiveChartSelection(
            index: _activeIndex!,
            label: entries.first.point.label,
            tooltipLabel: entries.first.point.tooltipLabel,
            entries: entries,
          ),
        );
      }
    }
  }

  void _updateSelection(
    int? index,
    List<ExpressiveChartSeries> visibleSeries,
    List<Color> palette,
  ) {
    if (_activeIndex == index) return;
    setState(() => _activeIndex = index);

    if (index == null || index < 0 || visibleSeries.isEmpty) {
      chart.onSelectionChanged?.call(null);
      return;
    }

    final entries = <ExpressiveChartSelectionEntry>[];
    String? label;
    String? tooltipLabel;

    for (var i = 0; i < chart.series.length; i++) {
      final s = chart.series[i];
      if (_hiddenSeriesIds.contains(s.id) || index >= s.points.length) {
        continue;
      }
      final point = s.points[index];
      label ??= point.label;
      tooltipLabel ??= point.tooltipLabel;
      entries.add(
        ExpressiveChartSelectionEntry(
          seriesId: s.id,
          seriesName: s.name,
          point: point,
          color: s.color ?? palette[i % palette.length],
          unit: s.unit ?? chart.unit,
        ),
      );
    }

    if (entries.isEmpty) {
      chart.onSelectionChanged?.call(null);
      return;
    }

    chart.onSelectionChanged?.call(
      ExpressiveChartSelection(
        index: index,
        label: label ?? '',
        tooltipLabel: tooltipLabel,
        entries: entries,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final l10n = ExpressiveLocalizations.of(context);
    final semanticsLabel = l10n?.chartLineSemantics ?? 'Line chart';
    final maxCount = _maxPointCount;

    if (chart.series.isEmpty || maxCount == 0) {
      return Semantics(
        label: semanticsLabel,
        child: SizedBox(
          height: chart.height,
          child: Center(
            child: Text(
              chart.emptyText ?? l10n?.chartNoData ?? 'No data available',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: fluent.neutralForeground3,
              ),
            ),
          ),
        ),
      );
    }

    final palette = ChartPalettes.fluentSeriesColors(fluent.brightness);
    final visibleSeries = _visibleSeries;
    final rangeBand = chart.rangeBand;
    final refLine = chart.referenceLine;

    final values = <double>[
      for (final s in visibleSeries)
        for (final p in s.points) p.value,
      if (rangeBand != null) ...[
        rangeBand.min,
        rangeBand.max,
        if (rangeBand.perPointRanges != null)
          for (final r in rangeBand.perPointRanges!) ...[r.min, r.max],
      ],
      if (refLine != null) refLine.value,
    ];

    final yScale = ChartMath.computeYScale(
      values: values,
      minY: chart.minY,
      maxY: chart.maxY,
      tickCount: chart.yAxisTicks,
    );

    final showGridLines = chart.showGridLines ?? true;
    final showLegend =
        chart.showLegend &&
        (chart.series.length > 1 || rangeBand?.label != null);
    final legendHeight = showLegend ? 36.0 : 0.0;
    final canvasHeight = math.max(80, chart.height - legendHeight).toDouble();

    return Semantics(
      label: semanticsLabel,
      child: SizedBox(
        height: chart.height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: canvasHeight,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final chartSize = Size(constraints.maxWidth, canvasHeight);
                  const leftAxisWidth = 48.0;
                  const rightPadding = 16.0;
                  final topPadding = chart.annotations.isNotEmpty ? 26.0 : 12.0;
                  const bottomAxisHeight = 28.0;

                  final plotRect = Rect.fromLTWH(
                    leftAxisWidth,
                    topPadding,
                    math.max(0, chartSize.width - leftAxisWidth - rightPadding),
                    math.max(
                      0,
                      chartSize.height - topPadding - bottomAxisHeight,
                    ),
                  );

                  final activeIndex = _activeIndex;
                  final activeEntries = _buildActiveEntries(
                    activeIndex,
                    palette,
                  );

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ChartInteractionOverlay(
                        enabled: chart.interactive,
                        onPointerMove: (position) {
                          if (plotRect.width <= 0) return;
                          final idx = ChartMath.nearestIndexForX(
                            position.dx,
                            plotRect.left,
                            plotRect.width,
                            maxCount,
                          );
                          _updateSelection(idx, visibleSeries, palette);
                        },
                        onPointerExit: () =>
                            _updateSelection(null, visibleSeries, palette),
                        child: CustomPaint(
                          size: chartSize,
                          painter: _FluentLineChartPainter(
                            allSeries: chart.series,
                            hiddenSeriesIds: _hiddenSeriesIds,
                            palette: palette,
                            maxCount: maxCount,
                            yScale: yScale,
                            plotRect: plotRect,
                            canvasBackground: fluent.neutralBackground1,
                            axisTextStyle: TextStyle(
                              fontSize: 11,
                              color: fluent.neutralForeground3,
                            ),
                            annotationTextStyle: TextStyle(
                              fontSize: 11,
                              color: fluent.neutralForeground2,
                            ),
                            gridColor: fluent.neutralStroke2.withValues(
                              alpha: 0.7,
                            ),
                            axisLineColor: fluent.neutralStroke1,
                            scrubberColor: fluent.neutralStrokeAccessible,
                            rangeBand: rangeBand,
                            referenceLine: refLine,
                            annotations: chart.annotations,
                            showGridLines: showGridLines,
                            showPointsOverride: chart.showPoints,
                            smoothCurves: chart.smoothCurves,
                            activeIndex: activeIndex,
                            yAxisFormatter: chart.yAxisFormatter,
                          ),
                        ),
                      ),
                      if (activeIndex != null &&
                          activeEntries.isNotEmpty &&
                          plotRect.width > 0)
                        _buildCallout(
                          fluent: fluent,
                          chartSize: chartSize,
                          plotRect: plotRect,
                          yScale: yScale,
                          index: activeIndex,
                          maxCount: maxCount,
                          entries: activeEntries,
                        ),
                    ],
                  );
                },
              ),
            ),
            if (showLegend)
              SizedBox(
                height: legendHeight,
                child: Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (rangeBand?.label != null) ...[
                          _FluentBandLegendItem(
                            label: rangeBand!.label!,
                            color: rangeBand.color ?? palette.first,
                            textColor: fluent.neutralForeground2,
                          ),
                          const SizedBox(width: 16),
                        ],
                        for (var i = 0; i < chart.series.length; i++) ...[
                          if (i > 0) const SizedBox(width: 16),
                          _FluentSeriesLegendItem(
                            series: chart.series[i],
                            color:
                                chart.series[i].color ??
                                palette[i % palette.length],
                            isHidden: _hiddenSeriesIds.contains(
                              chart.series[i].id,
                            ),
                            tooltipMessage:
                                l10n?.chartToggleSeries ??
                                'Toggle series visibility',
                            textColor: fluent.neutralForeground2,
                            onTap: () =>
                                _toggleSeries(chart.series[i].id, palette),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<ExpressiveChartSelectionEntry> _buildActiveEntries(
    int? activeIndex,
    List<Color> palette,
  ) {
    if (activeIndex == null || activeIndex < 0) return const [];
    final entries = <ExpressiveChartSelectionEntry>[];
    for (var i = 0; i < chart.series.length; i++) {
      final s = chart.series[i];
      if (_hiddenSeriesIds.contains(s.id) || activeIndex >= s.points.length) {
        continue;
      }
      entries.add(
        ExpressiveChartSelectionEntry(
          seriesId: s.id,
          seriesName: s.name,
          point: s.points[activeIndex],
          color: s.color ?? palette[i % palette.length],
          unit: s.unit ?? chart.unit,
        ),
      );
    }
    return entries;
  }

  Widget _buildCallout({
    required FluentColors fluent,
    required Size chartSize,
    required Rect plotRect,
    required ChartYScale yScale,
    required int index,
    required int maxCount,
    required List<ExpressiveChartSelectionEntry> entries,
  }) {
    final anchorX = ChartMath.xForIndex(
      index,
      maxCount,
      plotRect.left,
      plotRect.width,
    );
    final avgNorm =
        entries
            .map((e) => yScale.normalize(e.point.value))
            .reduce((a, b) => a + b) /
        entries.length;
    final anchorY = plotRect.bottom - avgNorm * plotRect.height;

    final estimatedHeight = 42.0 + entries.length * 42.0;
    final pos = ChartMath.computeTooltipPosition(
      anchorX: anchorX,
      anchorY: anchorY,
      chartSize: chartSize,
      tooltipSize: Size(192, estimatedHeight),
    );

    final headerLabel =
        entries.first.point.tooltipLabel ?? entries.first.point.label;

    return Positioned(
      left: pos.dx,
      top: pos.dy,
      child: IgnorePointer(
        child: Container(
          constraints: const BoxConstraints(minWidth: 140, maxWidth: 230),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: fluent.neutralBackground1,
            borderRadius: BorderRadius.circular(FluentTokens.radiusMedium),
            border: Border.all(color: fluent.neutralStroke2),
            boxShadow: FluentTokens.shadow8(fluent.brightness),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                headerLabel,
                style: TextStyle(
                  fontSize: 11,
                  color: fluent.neutralForeground3,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              for (var i = 0; i < entries.length; i++) ...[
                if (i > 0) const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 3,
                      height: 28,
                      decoration: BoxDecoration(
                        color: entries[i].color,
                        borderRadius: BorderRadius.circular(1.5),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            entries[i].seriesName,
                            style: TextStyle(
                              fontSize: 11,
                              color: fluent.neutralForeground2,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            entries[i].point.formattedValue ??
                                ChartMath.formatValue(
                                  entries[i].point.value,
                                  unit: entries[i].unit,
                                  formatter: chart.valueFormatter,
                                ),
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: fluent.neutralForeground1,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _FluentBandLegendItem extends StatelessWidget {
  const new({
    required this.label,
    required this.color,
    required this.textColor,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            border: Border.all(color: color),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: TextStyle(fontSize: 12, color: textColor)),
      ],
    );
  }
}

class _FluentSeriesLegendItem extends StatelessWidget {
  const new({
    required this.series,
    required this.color,
    required this.isHidden,
    required this.tooltipMessage,
    required this.textColor,
    required this.onTap,
  });

  final ExpressiveChartSeries series;
  final Color color;
  final bool isHidden;
  final String tooltipMessage;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = isHidden ? color.withValues(alpha: 0.35) : color;
    return Tooltip(
      message: tooltipMessage,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(FluentTokens.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: effectiveColor,
                  shape: series.markerShape == ExpressiveChartMarkerShape.circle
                      ? BoxShape.circle
                      : BoxShape.rectangle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                series.name,
                style: TextStyle(
                  fontSize: 12,
                  color: isHidden
                      ? textColor.withValues(alpha: 0.45)
                      : textColor,
                  decoration: isHidden ? TextDecoration.lineThrough : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FluentLineChartPainter extends CustomPainter {
  const new({
    required this.allSeries,
    required this.hiddenSeriesIds,
    required this.palette,
    required this.maxCount,
    required this.yScale,
    required this.plotRect,
    required this.canvasBackground,
    required this.axisTextStyle,
    required this.annotationTextStyle,
    required this.gridColor,
    required this.axisLineColor,
    required this.scrubberColor,
    required this.rangeBand,
    required this.referenceLine,
    required this.annotations,
    required this.showGridLines,
    required this.showPointsOverride,
    required this.smoothCurves,
    required this.activeIndex,
    required this.yAxisFormatter,
  });

  final List<ExpressiveChartSeries> allSeries;
  final Set<String> hiddenSeriesIds;
  final List<Color> palette;
  final int maxCount;
  final ChartYScale yScale;
  final Rect plotRect;
  final Color canvasBackground;
  final TextStyle axisTextStyle;
  final TextStyle annotationTextStyle;
  final Color gridColor;
  final Color axisLineColor;
  final Color scrubberColor;
  final ExpressiveChartRangeBand? rangeBand;
  final ExpressiveChartReferenceLine? referenceLine;
  final List<ExpressiveChartAnnotation> annotations;
  final bool showGridLines;
  final bool? showPointsOverride;
  final bool smoothCurves;
  final int? activeIndex;
  final String Function(double)? yAxisFormatter;

  @override
  void paint(Canvas canvas, Size size) {
    if (maxCount == 0 || plotRect.width <= 0 || plotRect.height <= 0) return;

    // 1. Horizontal gridlines & left-aligned Y-axis labels
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;

    for (final tick in yScale.ticks) {
      final norm = yScale.normalize(tick);
      final y = plotRect.bottom - norm * plotRect.height;

      if (showGridLines) {
        canvas.drawLine(
          Offset(plotRect.left, y),
          Offset(plotRect.right, y),
          gridPaint,
        );
      }

      final label = ChartMath.formatValue(tick, formatter: yAxisFormatter);
      _drawText(
        canvas,
        label,
        Offset(plotRect.left - 8, y),
        axisTextStyle,
        alignRight: true,
        alignVerticalCenter: true,
      );
    }

    // 2. X-axis baseline
    canvas.drawLine(
      Offset(plotRect.left, plotRect.bottom),
      Offset(plotRect.right, plotRect.bottom),
      Paint()
        ..color = axisLineColor
        ..strokeWidth = 1,
    );

    // 3. Optional range band
    final band = rangeBand;
    if (band != null) {
      final yTop =
          plotRect.bottom - yScale.normalize(band.max) * plotRect.height;
      final yBottom =
          plotRect.bottom - yScale.normalize(band.min) * plotRect.height;
      canvas.drawRect(
        Rect.fromLTRB(plotRect.left, yTop, plotRect.right, yBottom),
        Paint()
          ..color = (band.color ?? palette.first).withValues(alpha: 0.14)
          ..style = PaintingStyle.fill,
      );
    }

    // 4. Optional reference line
    final refLine = referenceLine;
    if (refLine != null) {
      final refY =
          plotRect.bottom - yScale.normalize(refLine.value) * plotRect.height;
      final refColor = refLine.color ?? palette.first;
      final refPaint = Paint()
        ..color = refColor
        ..strokeWidth = 1.5;
      if (refLine.isDashed) {
        ChartCanvasUtils.drawDashedLine(
          canvas,
          Offset(plotRect.left, refY),
          Offset(plotRect.right, refY),
          refPaint,
        );
      } else {
        canvas.drawLine(
          Offset(plotRect.left, refY),
          Offset(plotRect.right, refY),
          refPaint,
        );
      }
    }

    // 5. Vertical event annotations (e.g. "3 events", "event 4", "event 5")
    for (final annotation in annotations) {
      if (annotation.pointIndex >= maxCount) continue;
      final x = ChartMath.xForIndex(
        annotation.pointIndex,
        maxCount,
        plotRect.left,
        plotRect.width,
      );
      final paint = Paint()
        ..color = annotation.color ?? scrubberColor.withValues(alpha: 0.7)
        ..strokeWidth = 1;
      if (annotation.isDashed) {
        ChartCanvasUtils.drawDashedLine(
          canvas,
          Offset(x, plotRect.top),
          Offset(x, plotRect.bottom),
          paint,
        );
      } else {
        canvas.drawLine(
          Offset(x, plotRect.top),
          Offset(x, plotRect.bottom),
          paint,
        );
      }
      _drawText(
        canvas,
        annotation.label,
        Offset(x - 4, plotRect.top - 12),
        annotationTextStyle.copyWith(
          color: annotation.color ?? annotationTextStyle.color,
        ),
        alignRight: true,
        alignVerticalCenter: true,
      );
    }

    // 6. Overlapping line series
    for (var sIdx = 0; sIdx < allSeries.length; sIdx++) {
      final s = allSeries[sIdx];
      if (hiddenSeriesIds.contains(s.id) || s.points.isEmpty) continue;

      final color = s.color ?? palette[sIdx % palette.length];
      final offsets = <Offset>[];
      for (var i = 0; i < s.points.length; i++) {
        final x = ChartMath.xForIndex(
          i,
          maxCount,
          plotRect.left,
          plotRect.width,
        );
        final y =
            plotRect.bottom -
            yScale.normalize(s.points[i].value) * plotRect.height;
        offsets.add(Offset(x, y));
      }

      final linePaint = Paint()
        ..color = color
        ..strokeWidth = s.strokeWidth ?? 2.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      final path = ChartCanvasUtils.buildLinePath(
        offsets,
        smooth: smoothCurves,
      );
      if (s.isDashed) {
        ChartCanvasUtils.drawDashedPath(canvas, path, linePaint);
      } else {
        canvas.drawPath(path, linePaint);
      }

      final showAllPoints = showPointsOverride ?? false;
      if (offsets.isNotEmpty && (showAllPoints || s.showPoints)) {
        final fillPaint = Paint()
          ..color = color
          ..style = PaintingStyle.fill;
        for (var i = 0; i < offsets.length; i++) {
          if (i == activeIndex) continue;
          final isEndpoint = i == 0 || i == offsets.length - 1;
          if (!showAllPoints && !isEndpoint) continue;
          ChartCanvasUtils.drawMarker(
            canvas,
            offsets[i],
            4.5,
            s.markerShape,
            fillPaint,
          );
        }
      }
    }

    // 7. X-axis labels & tick marks
    final primaryPoints = allSeries
        .firstWhere(
          (s) => !hiddenSeriesIds.contains(s.id) && s.points.isNotEmpty,
          orElse: () => allSeries.first,
        )
        .points;
    final maxVisibleLabels = math.max(2, (plotRect.width / 54).floor());
    final labelStep = math.max(
      1,
      (primaryPoints.length / maxVisibleLabels).ceil(),
    );

    for (var i = 0; i < primaryPoints.length; i++) {
      final point = primaryPoints[i];
      if (i % labelStep != 0 && !point.isHighlighted && i != activeIndex) {
        continue;
      }
      final x = ChartMath.xForIndex(i, maxCount, plotRect.left, plotRect.width);
      canvas.drawLine(
        Offset(x, plotRect.bottom),
        Offset(x, plotRect.bottom + 5),
        Paint()
          ..color = axisLineColor
          ..strokeWidth = 1,
      );
      _drawText(
        canvas,
        point.label,
        Offset(x, plotRect.bottom + 16),
        axisTextStyle.copyWith(
          fontWeight: point.isHighlighted ? FontWeight.w600 : null,
        ),
        alignHorizontalCenter: true,
        alignVerticalCenter: true,
      );
    }

    // 8. Interactive vertical scrubber & hollow markers on every visible series
    if (activeIndex != null && activeIndex! >= 0 && activeIndex! < maxCount) {
      final scrubberX = ChartMath.xForIndex(
        activeIndex!,
        maxCount,
        plotRect.left,
        plotRect.width,
      );

      canvas.drawLine(
        Offset(scrubberX, plotRect.top),
        Offset(scrubberX, plotRect.bottom),
        Paint()
          ..color = scrubberColor
          ..strokeWidth = 1,
      );

      for (var sIdx = 0; sIdx < allSeries.length; sIdx++) {
        final s = allSeries[sIdx];
        if (hiddenSeriesIds.contains(s.id) || activeIndex! >= s.points.length) {
          continue;
        }
        final color = s.color ?? palette[sIdx % palette.length];
        final y =
            plotRect.bottom -
            yScale.normalize(s.points[activeIndex!].value) * plotRect.height;

        ChartCanvasUtils.drawMarker(
          canvas,
          Offset(scrubberX, y),
          5.5,
          s.markerShape,
          Paint()
            ..color = canvasBackground
            ..style = PaintingStyle.fill,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.8,
        );
      }
    }
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset position,
    TextStyle style, {
    bool alignHorizontalCenter = false,
    bool alignVerticalCenter = false,
    bool alignRight = false,
  }) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();

    final dx = alignRight
        ? position.dx - painter.width
        : alignHorizontalCenter
        ? position.dx - painter.width / 2
        : position.dx;
    final dy = alignVerticalCenter
        ? position.dy - painter.height / 2
        : position.dy;
    painter.paint(canvas, Offset(dx, dy));
  }

  @override
  bool shouldRepaint(_FluentLineChartPainter oldDelegate) {
    return oldDelegate.allSeries != allSeries ||
        oldDelegate.hiddenSeriesIds != hiddenSeriesIds ||
        oldDelegate.activeIndex != activeIndex ||
        oldDelegate.plotRect != plotRect ||
        oldDelegate.rangeBand != rangeBand ||
        oldDelegate.referenceLine != referenceLine;
  }
}
