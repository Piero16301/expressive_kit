import 'dart:math' as math;

import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/models/expressive_chart_data.dart';
import 'package:expressive_kit/src/shared/chart_base.dart';
import 'package:expressive_kit/src/widgets/expressive_bar_chart.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveBarChart].
class MaterialExpressiveBarChart extends StatefulWidget {
  const new({required this.chart, super.key});

  final ExpressiveBarChart chart;

  @override
  State<MaterialExpressiveBarChart> createState() =>
      _MaterialExpressiveBarChartState();
}

class _MaterialExpressiveBarChartState
    extends State<MaterialExpressiveBarChart> {
  int? _activeIndex;

  ExpressiveBarChart get chart => widget.chart;

  void _updateSelection(int? index, Color defaultBarColor) {
    if (_activeIndex == index) return;
    setState(() => _activeIndex = index);

    if (index == null || index < 0 || index >= chart.points.length) {
      chart.onSelectionChanged?.call(null);
      return;
    }

    final point = chart.points[index];
    chart.onSelectionChanged?.call(
      ExpressiveChartSelection(
        index: index,
        label: point.label,
        tooltipLabel: point.tooltipLabel,
        entries: [
          ExpressiveChartSelectionEntry(
            seriesId: 'bar',
            seriesName: point.label,
            point: point,
            color: point.color ?? defaultBarColor,
            unit: chart.unit,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = ExpressiveLocalizations.of(context);
    final semanticsLabel = l10n?.chartBarSemantics ?? 'Bar chart';

    if (chart.points.isEmpty) {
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

    final defaultBarColor = chart.barColor ?? colorScheme.primary;
    final refLine = chart.referenceLine;
    final values = <double>[
      for (final p in chart.points) p.value,
      if (refLine != null) refLine.value,
    ];
    final yScale = ChartMath.computeYScale(
      values: values,
      minY: chart.minY,
      maxY: chart.maxY,
      tickCount: chart.yAxisTicks,
      includeZero: true,
    );

    final showGridLines = chart.showGridLines ?? false;
    final showValueLabels = chart.showValueLabels ?? false;
    final showXAxisTicks = chart.showXAxisTicks ?? chart.points.length > 10;

    return Semantics(
      label: semanticsLabel,
      child: SizedBox(
        height: chart.height,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final chartSize = Size(constraints.maxWidth, chart.height);
            const rightAxisWidth = 44.0;
            final topPadding = refLine != null || showValueLabels ? 24.0 : 12.0;
            const bottomAxisHeight = 28.0;
            const leftPadding = 8.0;

            final plotRect = Rect.fromLTWH(
              leftPadding,
              topPadding,
              math.max(0, chartSize.width - leftPadding - rightAxisWidth),
              math.max(0, chartSize.height - topPadding - bottomAxisHeight),
            );

            final activeIndex = _activeIndex;
            final activePoint =
                activeIndex != null &&
                    activeIndex >= 0 &&
                    activeIndex < chart.points.length
                ? chart.points[activeIndex]
                : null;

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
                      chart.points.length,
                      isBar: true,
                    );
                    _updateSelection(idx, defaultBarColor);
                  },
                  onPointerExit: () => _updateSelection(null, defaultBarColor),
                  child: CustomPaint(
                    size: chartSize,
                    painter: _MaterialBarChartPainter(
                      points: chart.points,
                      yScale: yScale,
                      plotRect: plotRect,
                      defaultBarColor: defaultBarColor,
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
                      highlightBgColor: colorScheme.surfaceContainerHighest,
                      highlightTextColor: colorScheme.onSurface,
                      gridColor: colorScheme.outlineVariant.withValues(
                        alpha: 0.45,
                      ),
                      referenceLine: refLine,
                      showGridLines: showGridLines,
                      showValueLabels: showValueLabels,
                      showXAxisTicks: showXAxisTicks,
                      activeIndex: activeIndex,
                      yAxisFormatter: chart.yAxisFormatter,
                      valueFormatter: chart.valueFormatter,
                    ),
                  ),
                ),
                if (activeIndex != null &&
                    activePoint != null &&
                    plotRect.width > 0)
                  _buildTooltip(
                    context: context,
                    theme: theme,
                    colorScheme: colorScheme,
                    chartSize: chartSize,
                    plotRect: plotRect,
                    yScale: yScale,
                    index: activeIndex,
                    point: activePoint,
                    barColor: activePoint.color ?? defaultBarColor,
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildTooltip({
    required BuildContext context,
    required ThemeData theme,
    required ColorScheme colorScheme,
    required Size chartSize,
    required Rect plotRect,
    required ChartYScale yScale,
    required int index,
    required ExpressiveChartPoint point,
    required Color barColor,
  }) {
    final anchorX = ChartMath.xForIndex(
      index,
      chart.points.length,
      plotRect.left,
      plotRect.width,
      isBar: true,
    );
    final norm = yScale.normalize(point.value);
    final anchorY = plotRect.bottom - norm * plotRect.height;
    const estimatedSize = Size(144, 64);
    final pos = ChartMath.computeTooltipPosition(
      anchorX: anchorX,
      anchorY: anchorY,
      chartSize: chartSize,
      tooltipSize: estimatedSize,
    );

    final formattedValue =
        point.formattedValue ??
        ChartMath.formatValue(
          point.value,
          unit: chart.unit,
          formatter: chart.valueFormatter,
        );
    final isDark = theme.brightness == Brightness.dark;

    return Positioned(
      left: pos.dx,
      top: pos.dy,
      child: IgnorePointer(
        child: Container(
          constraints: const BoxConstraints(minWidth: 108, maxWidth: 196),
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
                point.tooltipLabel ?? point.label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: barColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: barColor.withValues(alpha: 0.18),
                          spreadRadius: 2.5,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      formattedValue,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MaterialBarChartPainter extends CustomPainter {
  const new({
    required this.points,
    required this.yScale,
    required this.plotRect,
    required this.defaultBarColor,
    required this.surfaceColor,
    required this.scrubberColor,
    required this.axisTextStyle,
    required this.highlightBgColor,
    required this.highlightTextColor,
    required this.gridColor,
    required this.referenceLine,
    required this.showGridLines,
    required this.showValueLabels,
    required this.showXAxisTicks,
    required this.activeIndex,
    required this.yAxisFormatter,
    required this.valueFormatter,
  });

  final List<ExpressiveChartPoint> points;
  final ChartYScale yScale;
  final Rect plotRect;
  final Color defaultBarColor;
  final Color surfaceColor;
  final Color scrubberColor;
  final TextStyle axisTextStyle;
  final Color highlightBgColor;
  final Color highlightTextColor;
  final Color gridColor;
  final ExpressiveChartReferenceLine? referenceLine;
  final bool showGridLines;
  final bool showValueLabels;
  final bool showXAxisTicks;
  final int? activeIndex;
  final String Function(double)? yAxisFormatter;
  final String Function(double)? valueFormatter;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty || plotRect.width <= 0 || plotRect.height <= 0) return;

    // 1. Optional horizontal grid lines & right-aligned Y-axis labels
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

    // 2. Reference line (goal line)
    final refLine = referenceLine;
    if (refLine != null) {
      final refNorm = yScale.normalize(refLine.value);
      final refY = plotRect.bottom - refNorm * plotRect.height;
      final refColor = refLine.color ?? defaultBarColor;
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

      final refLabel =
          refLine.label ??
          ChartMath.formatValue(refLine.value, formatter: yAxisFormatter);
      _drawText(
        canvas,
        refLabel,
        Offset(plotRect.right + 8, refY),
        axisTextStyle.copyWith(color: refColor, fontWeight: FontWeight.w600),
        alignVerticalCenter: true,
      );
    }

    // 3. Capsule bars
    final count = points.length;
    final slotWidth = plotRect.width / count;
    final barWidth = (slotWidth * 0.72).clamp(6.0, 44.0);
    final radius = Radius.circular(barWidth / 2);

    // Determine X-axis label stride so labels never overlap
    final maxVisibleLabels = math.max(2, (plotRect.width / 44).floor());
    final labelStep = math.max(1, (count / maxVisibleLabels).ceil());

    for (var i = 0; i < count; i++) {
      final point = points[i];
      final centerX = plotRect.left + slotWidth * (i + 0.5);
      final norm = yScale.normalize(point.value);
      var barHeight = norm * plotRect.height;
      if (point.value > 0 && barHeight < 6) {
        barHeight = math.min(6, plotRect.height);
      }

      final barTop = plotRect.bottom - barHeight;
      final color = point.color ?? defaultBarColor;
      final isDimmed = activeIndex != null && activeIndex != i;
      final barPaint = Paint()
        ..color = isDimmed ? color.withValues(alpha: 0.45) : color
        ..style = PaintingStyle.fill;

      if (barHeight > 0) {
        final rrect = RRect.fromRectAndRadius(
          Rect.fromLTWH(centerX - barWidth / 2, barTop, barWidth, barHeight),
          radius,
        );
        canvas.drawRRect(rrect, barPaint);
      }

      if (showValueLabels) {
        final valueText =
            point.formattedValue ??
            ChartMath.formatValue(point.value, formatter: valueFormatter);
        _drawText(
          canvas,
          valueText,
          Offset(centerX, barTop - 10),
          axisTextStyle,
          alignHorizontalCenter: true,
          alignVerticalCenter: true,
        );
      }

      // 4. X-axis label & tick mark
      final shouldDrawLabel =
          i % labelStep == 0 || point.isHighlighted || i == activeIndex;
      if (shouldDrawLabel) {
        if (showXAxisTicks) {
          canvas.drawLine(
            Offset(centerX, plotRect.bottom + 4),
            Offset(centerX, plotRect.bottom + 8),
            gridPaint,
          );
        }

        final labelCenter = Offset(centerX, plotRect.bottom + 18);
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
    }

    // 5. Active vertical scrubber & top ring marker
    if (activeIndex != null && activeIndex! >= 0 && activeIndex! < count) {
      final point = points[activeIndex!];
      final centerX = plotRect.left + slotWidth * (activeIndex! + 0.5);
      final norm = yScale.normalize(point.value);
      var barHeight = norm * plotRect.height;
      if (point.value > 0 && barHeight < 6) {
        barHeight = math.min(6, plotRect.height);
      }
      final barTop = plotRect.bottom - barHeight;

      canvas
        ..drawLine(
          Offset(centerX, barTop),
          Offset(centerX, plotRect.bottom),
          Paint()
            ..color = scrubberColor
            ..strokeWidth = 1.5,
        )
        ..drawCircle(Offset(centerX, barTop), 5, Paint()..color = surfaceColor)
        ..drawCircle(
          Offset(centerX, barTop),
          5,
          Paint()
            ..color = scrubberColor
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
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
  bool shouldRepaint(_MaterialBarChartPainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.activeIndex != activeIndex ||
        oldDelegate.plotRect != plotRect ||
        oldDelegate.defaultBarColor != defaultBarColor ||
        oldDelegate.referenceLine != referenceLine;
  }
}
