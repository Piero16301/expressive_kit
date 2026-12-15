import 'dart:math' as math;

import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/material/theme/material_tokens.dart';
import 'package:expressive_kit/src/models/expressive_chart_data.dart';
import 'package:expressive_kit/src/shared/chart_base.dart';
import 'package:expressive_kit/src/widgets/expressive_line_chart.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveLineChart].
class MaterialExpressiveLineChart extends StatefulWidget {
  const new({required this.chart, super.key});

  final ExpressiveLineChart chart;

  @override
  State<MaterialExpressiveLineChart> createState() =>
      _MaterialExpressiveLineChartState();
}

class _MaterialExpressiveLineChartState
    extends State<MaterialExpressiveLineChart> {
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
    final colorScheme = theme.colorScheme;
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
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      );
    }

    final palette = ChartPalettes.materialSeriesColors(colorScheme);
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

    final showGridLines = chart.showGridLines ?? false;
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
          children: [
            SizedBox(
              height: canvasHeight,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final chartSize = Size(constraints.maxWidth, canvasHeight);
                  const rightAxisWidth = 44.0;
                  final topPadding = chart.annotations.isNotEmpty ? 24.0 : 12.0;
                  const bottomAxisHeight = 28.0;
                  const leftPadding = 12.0;

                  final plotRect = Rect.fromLTWH(
                    leftPadding,
                    topPadding,
                    math.max(0, chartSize.width - leftPadding - rightAxisWidth),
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
                          painter: _MaterialLineChartPainter(
                            allSeries: chart.series,
                            hiddenSeriesIds: _hiddenSeriesIds,
                            palette: palette,
                            maxCount: maxCount,
                            yScale: yScale,
                            plotRect: plotRect,
                            surfaceColor: colorScheme.surface,
                            scrubberColor: colorScheme.onSurface,
                            axisTextStyle:
                                theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ) ??
                                TextStyle(
                                  fontSize: 11,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                            highlightBgColor:
                                colorScheme.surfaceContainerHighest,
                            highlightTextColor: colorScheme.onSurface,
                            gridColor: colorScheme.outlineVariant.withValues(
                              alpha: 0.45,
                            ),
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
                        _buildTooltip(
                          theme: theme,
                          colorScheme: colorScheme,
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
                child: Center(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (rangeBand?.label != null) ...[
                          _MaterialBandLegendItem(
                            label: rangeBand!.label!,
                            color: rangeBand.color ?? palette.first,
                            textStyle: theme.textTheme.labelMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(width: 16),
                        ],
                        for (var i = 0; i < chart.series.length; i++) ...[
                          if (i > 0) const SizedBox(width: 14),
                          _MaterialSeriesLegendItem(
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
                            textStyle: theme.textTheme.labelMedium,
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

  Widget _buildTooltip({
    required ThemeData theme,
    required ColorScheme colorScheme,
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

    final estimatedHeight = 42.0 + entries.length * 24.0;
    final pos = ChartMath.computeTooltipPosition(
      anchorX: anchorX,
      anchorY: anchorY,
      chartSize: chartSize,
      tooltipSize: Size(192, estimatedHeight),
    );

    final headerLabel =
        entries.first.point.tooltipLabel ?? entries.first.point.label;
    final isDark = theme.brightness == Brightness.dark;

    return Positioned(
      left: pos.dx,
      top: pos.dy,
      child: IgnorePointer(
        child: Container(
          constraints: const BoxConstraints(minWidth: 132, maxWidth: 236),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isDark
                ? colorScheme.surfaceContainerHigh
                : colorScheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: colorScheme.outlineVariant.withValues(
                alpha: isDark ? 0.32 : 0.24,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: colorScheme.shadow.withValues(
                  alpha: isDark ? 0.32 : 0.08,
                ),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
              BoxShadow(
                color: colorScheme.shadow.withValues(
                  alpha: isDark ? 0.18 : 0.04,
                ),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                headerLabel,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              for (final entry in entries) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: entry.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (entries.length > 1) ...[
                        Flexible(
                          child: Text(
                            entry.seriesName,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        entry.point.formattedValue ??
                            ChartMath.formatValue(
                              entry.point.value,
                              unit: entry.unit,
                              formatter: chart.valueFormatter,
                            ),
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MaterialBandLegendItem extends StatelessWidget {
  const new({
    required this.label,
    required this.color,
    required this.textStyle,
  });

  final String label;
  final Color color;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.25),
            border: Border.all(color: color, width: 1.5),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: textStyle),
      ],
    );
  }
}

class _MaterialSeriesLegendItem extends StatelessWidget {
  const new({
    required this.series,
    required this.color,
    required this.isHidden,
    required this.tooltipMessage,
    required this.textStyle,
    required this.onTap,
  });

  final ExpressiveChartSeries series;
  final Color color;
  final bool isHidden;
  final String tooltipMessage;
  final TextStyle? textStyle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = isHidden ? color.withValues(alpha: 0.35) : color;
    return Tooltip(
      message: tooltipMessage,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(
          MaterialExpressiveTokens.radiusSmall,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: effectiveColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                series.name,
                style: textStyle?.copyWith(
                  decoration: isHidden ? TextDecoration.lineThrough : null,
                  color: isHidden
                      ? textStyle?.color?.withValues(alpha: 0.45)
                      : textStyle?.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MaterialLineChartPainter extends CustomPainter {
  const new({
    required this.allSeries,
    required this.hiddenSeriesIds,
    required this.palette,
    required this.maxCount,
    required this.yScale,
    required this.plotRect,
    required this.surfaceColor,
    required this.scrubberColor,
    required this.axisTextStyle,
    required this.highlightBgColor,
    required this.highlightTextColor,
    required this.gridColor,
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
  final Color surfaceColor;
  final Color scrubberColor;
  final TextStyle axisTextStyle;
  final Color highlightBgColor;
  final Color highlightTextColor;
  final Color gridColor;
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

    // 1. Optional gridlines & right-aligned Y-axis labels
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
        Offset(plotRect.right + 8, y),
        axisTextStyle,
        alignVerticalCenter: true,
      );
    }

    // 2. Range band (uniform or stepped perPointRanges)
    final band = rangeBand;
    if (band != null) {
      final bandColor = (band.color ?? palette.first).withValues(alpha: 0.16);
      final bandPaint = Paint()
        ..color = bandColor
        ..style = PaintingStyle.fill;

      final perPoint = band.perPointRanges;
      if (perPoint != null && perPoint.isNotEmpty) {
        final path = Path();
        final count = math.min(maxCount, perPoint.length);
        for (var i = 0; i < count; i++) {
          final xLeft = i == 0
              ? plotRect.left
              : (ChartMath.xForIndex(
                          i - 1,
                          maxCount,
                          plotRect.left,
                          plotRect.width,
                        ) +
                        ChartMath.xForIndex(
                          i,
                          maxCount,
                          plotRect.left,
                          plotRect.width,
                        )) /
                    2;
          final xRight = i == count - 1
              ? plotRect.right
              : (ChartMath.xForIndex(
                          i,
                          maxCount,
                          plotRect.left,
                          plotRect.width,
                        ) +
                        ChartMath.xForIndex(
                          i + 1,
                          maxCount,
                          plotRect.left,
                          plotRect.width,
                        )) /
                    2;
          final yTop =
              plotRect.bottom -
              yScale.normalize(perPoint[i].max) * plotRect.height;
          final yBottom =
              plotRect.bottom -
              yScale.normalize(perPoint[i].min) * plotRect.height;
          if (i == 0) {
            path.moveTo(xLeft, yTop);
          } else {
            path.lineTo(xLeft, yTop);
          }
          path.lineTo(xRight, yTop);
          if (i == count - 1) {
            for (var j = count - 1; j >= 0; j--) {
              final jLeft = j == 0
                  ? plotRect.left
                  : (ChartMath.xForIndex(
                              j - 1,
                              maxCount,
                              plotRect.left,
                              plotRect.width,
                            ) +
                            ChartMath.xForIndex(
                              j,
                              maxCount,
                              plotRect.left,
                              plotRect.width,
                            )) /
                        2;
              final jRight = j == count - 1
                  ? plotRect.right
                  : (ChartMath.xForIndex(
                              j,
                              maxCount,
                              plotRect.left,
                              plotRect.width,
                            ) +
                            ChartMath.xForIndex(
                              j + 1,
                              maxCount,
                              plotRect.left,
                              plotRect.width,
                            )) /
                        2;
              final jBottom =
                  plotRect.bottom -
                  yScale.normalize(perPoint[j].min) * plotRect.height;
              path
                ..lineTo(jRight, jBottom)
                ..lineTo(jLeft, jBottom);
            }
          }
          if (yBottom < yTop) continue;
        }
        path.close();
        canvas.drawPath(path, bandPaint);
      } else {
        final yTop =
            plotRect.bottom - yScale.normalize(band.max) * plotRect.height;
        final yBottom =
            plotRect.bottom - yScale.normalize(band.min) * plotRect.height;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTRB(plotRect.left, yTop, plotRect.right, yBottom),
            const Radius.circular(6),
          ),
          bandPaint,
        );
      }
    }

    // 3. Reference line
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

    // 4. Vertical annotations
    for (final annotation in annotations) {
      if (annotation.pointIndex >= maxCount) continue;
      final x = ChartMath.xForIndex(
        annotation.pointIndex,
        maxCount,
        plotRect.left,
        plotRect.width,
      );
      final paint = Paint()
        ..color = annotation.color ?? scrubberColor.withValues(alpha: 0.5)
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
        Offset(x, plotRect.top - 12),
        axisTextStyle.copyWith(color: annotation.color ?? axisTextStyle.color),
        alignHorizontalCenter: true,
        alignVerticalCenter: true,
      );
    }

    // 5. Overlapping line series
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

      final shouldShowPoints = showPointsOverride ?? s.showPoints;
      if (shouldShowPoints) {
        final fillPaint = Paint()
          ..color = color
          ..style = PaintingStyle.fill;
        final strokePaint = Paint()
          ..color = surfaceColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8;

        for (var i = 0; i < offsets.length; i++) {
          if (i == activeIndex) continue;
          ChartCanvasUtils.drawMarker(
            canvas,
            offsets[i],
            3.8,
            s.markerShape,
            fillPaint,
            strokePaint,
          );
        }
      }
    }

    // 6. X-axis labels
    final primaryPoints = allSeries
        .firstWhere(
          (s) => !hiddenSeriesIds.contains(s.id) && s.points.isNotEmpty,
          orElse: () => allSeries.first,
        )
        .points;
    final maxVisibleLabels = math.max(2, (plotRect.width / 46).floor());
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
      final labelCenter = Offset(x, plotRect.bottom + 18);
      if (point.isHighlighted) {
        canvas.drawCircle(labelCenter, 10, Paint()..color = highlightBgColor);
      }
      _drawText(
        canvas,
        point.label,
        labelCenter,
        point.isHighlighted
            ? axisTextStyle.copyWith(
                color: highlightTextColor,
                fontWeight: FontWeight.w600,
              )
            : axisTextStyle,
        alignHorizontalCenter: true,
        alignVerticalCenter: true,
      );
    }

    // 7. Interactive vertical scrubber & hollow rings on every visible series
    if (activeIndex != null && activeIndex! >= 0 && activeIndex! < maxCount) {
      final scrubberX = ChartMath.xForIndex(
        activeIndex!,
        maxCount,
        plotRect.left,
        plotRect.width,
      );

      canvas.drawLine(
        Offset(scrubberX, plotRect.top - 4),
        Offset(scrubberX, plotRect.bottom + 4),
        Paint()
          ..color = scrubberColor
          ..strokeWidth = 1.5,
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
        final center = Offset(scrubberX, y);

        ChartCanvasUtils.drawMarker(
          canvas,
          center,
          5.5,
          s.markerShape,
          Paint()
            ..color = surfaceColor
            ..style = PaintingStyle.fill,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.5,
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
  }) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();

    final dx = alignHorizontalCenter
        ? position.dx - painter.width / 2
        : position.dx;
    final dy = alignVerticalCenter
        ? position.dy - painter.height / 2
        : position.dy;
    painter.paint(canvas, Offset(dx, dy));
  }

  @override
  bool shouldRepaint(_MaterialLineChartPainter oldDelegate) {
    return oldDelegate.allSeries != allSeries ||
        oldDelegate.hiddenSeriesIds != hiddenSeriesIds ||
        oldDelegate.activeIndex != activeIndex ||
        oldDelegate.plotRect != plotRect ||
        oldDelegate.rangeBand != rangeBand ||
        oldDelegate.referenceLine != referenceLine;
  }
}
