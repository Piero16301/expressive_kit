import 'dart:math' as math;

import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/models/expressive_chart_data.dart';
import 'package:expressive_kit/src/shared/chart_base.dart';
import 'package:expressive_kit/src/widgets/expressive_bar_chart.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Microsoft Fluent 2 de [ExpressiveBarChart].
class FluentBarChart extends StatefulWidget {
  const new({required this.chart, super.key});

  final ExpressiveBarChart chart;

  @override
  State<FluentBarChart> createState() => _FluentBarChartState();
}

class _FluentBarChartState extends State<FluentBarChart> {
  int? _activeIndex;

  ExpressiveBarChart get chart => widget.chart;

  void _updateSelection(int? index, List<Color> palette) {
    if (_activeIndex == index) return;
    setState(() => _activeIndex = index);

    if (index == null || index < 0 || index >= chart.points.length) {
      chart.onSelectionChanged?.call(null);
      return;
    }

    final point = chart.points[index];
    final color =
        point.color ?? chart.barColor ?? palette[index % palette.length];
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
            color: color,
            unit: chart.unit,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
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
                color: fluent.neutralForeground3,
              ),
            ),
          ),
        ),
      );
    }

    final palette = ChartPalettes.fluentSeriesColors(fluent.brightness);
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

    final showGridLines = chart.showGridLines ?? true;
    final showValueLabels = chart.showValueLabels ?? true;
    final showXAxisTicks = chart.showXAxisTicks ?? true;

    return Semantics(
      label: semanticsLabel,
      child: SizedBox(
        height: chart.height,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final chartSize = Size(constraints.maxWidth, chart.height);
            const leftAxisWidth = 44.0;
            const rightPadding = 12.0;
            final topPadding = showValueLabels ? 24.0 : 12.0;
            const bottomAxisHeight = 28.0;

            final plotRect = Rect.fromLTWH(
              leftAxisWidth,
              topPadding,
              math.max(0, chartSize.width - leftAxisWidth - rightPadding),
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
                    _updateSelection(idx, palette);
                  },
                  onPointerExit: () => _updateSelection(null, palette),
                  child: CustomPaint(
                    size: chartSize,
                    painter: _FluentBarChartPainter(
                      points: chart.points,
                      palette: palette,
                      defaultBarColor: chart.barColor,
                      yScale: yScale,
                      plotRect: plotRect,
                      axisTextStyle: TextStyle(
                        fontSize: 11,
                        color: fluent.neutralForeground3,
                      ),
                      valueLabelStyle: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: fluent.neutralForeground1,
                      ),
                      gridColor: fluent.neutralStroke2.withValues(alpha: 0.7),
                      axisLineColor: fluent.neutralStroke1,
                      scrubberColor: fluent.neutralStrokeAccessible,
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
                  _buildCallout(
                    fluent: fluent,
                    chartSize: chartSize,
                    plotRect: plotRect,
                    yScale: yScale,
                    index: activeIndex,
                    point: activePoint,
                    barColor:
                        activePoint.color ??
                        chart.barColor ??
                        palette[activeIndex % palette.length],
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildCallout({
    required FluentColors fluent,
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

    const estimatedSize = Size(136, 76);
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

    return Positioned(
      left: pos.dx,
      top: pos.dy,
      child: IgnorePointer(
        child: Container(
          constraints: const BoxConstraints(minWidth: 100, maxWidth: 184),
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
                point.tooltipLabel ?? point.label,
                style: TextStyle(
                  fontSize: 11,
                  color: fluent.neutralForeground3,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 3.5,
                    height: 24,
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: BorderRadius.circular(1.5),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      formattedValue,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: barColor,
                        height: 1.1,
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

class _FluentBarChartPainter extends CustomPainter {
  const new({
    required this.points,
    required this.palette,
    required this.defaultBarColor,
    required this.yScale,
    required this.plotRect,
    required this.axisTextStyle,
    required this.valueLabelStyle,
    required this.gridColor,
    required this.axisLineColor,
    required this.scrubberColor,
    required this.referenceLine,
    required this.showGridLines,
    required this.showValueLabels,
    required this.showXAxisTicks,
    required this.activeIndex,
    required this.yAxisFormatter,
    required this.valueFormatter,
  });

  final List<ExpressiveChartPoint> points;
  final List<Color> palette;
  final Color? defaultBarColor;
  final ChartYScale yScale;
  final Rect plotRect;
  final TextStyle axisTextStyle;
  final TextStyle valueLabelStyle;
  final Color gridColor;
  final Color axisLineColor;
  final Color scrubberColor;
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

    // 3. Optional reference line
    final refLine = referenceLine;
    if (refLine != null) {
      final refY =
          plotRect.bottom - yScale.normalize(refLine.value) * plotRect.height;
      final refColor = refLine.color ?? defaultBarColor ?? palette.first;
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

    // 4. Crisp rectangular bars & value labels
    final count = points.length;
    final slotWidth = plotRect.width / count;
    final barWidth = (slotWidth * 0.56).clamp(8.0, 28.0);
    const topRadius = Radius.circular(FluentTokens.radiusSmall);

    final maxVisibleLabels = math.max(2, (plotRect.width / 46).floor());
    final labelStep = math.max(1, (count / maxVisibleLabels).ceil());

    for (var i = 0; i < count; i++) {
      final point = points[i];
      final centerX = plotRect.left + slotWidth * (i + 0.5);
      final norm = yScale.normalize(point.value);
      final barHeight = norm * plotRect.height;
      final barTop = plotRect.bottom - barHeight;

      final color =
          point.color ?? defaultBarColor ?? palette[i % palette.length];
      final isDimmed = activeIndex != null && activeIndex != i;

      if (i == activeIndex) {
        canvas.drawLine(
          Offset(centerX, plotRect.top),
          Offset(centerX, plotRect.bottom),
          Paint()
            ..color = scrubberColor.withValues(alpha: 0.4)
            ..strokeWidth = 1,
        );
      }

      if (barHeight > 0) {
        final rrect = RRect.fromRectAndCorners(
          Rect.fromLTWH(centerX - barWidth / 2, barTop, barWidth, barHeight),
          topLeft: topRadius,
          topRight: topRadius,
        );
        canvas.drawRRect(
          rrect,
          Paint()
            ..color = isDimmed ? color.withValues(alpha: 0.45) : color
            ..style = PaintingStyle.fill,
        );
      }

      if (showValueLabels) {
        final valueText =
            point.formattedValue ??
            ChartMath.formatValue(point.value, formatter: valueFormatter);
        _drawText(
          canvas,
          valueText,
          Offset(centerX, barTop - 10),
          valueLabelStyle,
          alignHorizontalCenter: true,
          alignVerticalCenter: true,
        );
      }

      if (i % labelStep == 0 || point.isHighlighted || i == activeIndex) {
        if (showXAxisTicks) {
          canvas.drawLine(
            Offset(centerX, plotRect.bottom),
            Offset(centerX, plotRect.bottom + 5),
            Paint()
              ..color = axisLineColor
              ..strokeWidth = 1,
          );
        }
        _drawText(
          canvas,
          point.label,
          Offset(centerX, plotRect.bottom + 16),
          axisTextStyle.copyWith(
            fontWeight: point.isHighlighted ? FontWeight.w600 : null,
          ),
          alignHorizontalCenter: true,
          alignVerticalCenter: true,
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
  bool shouldRepaint(_FluentBarChartPainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.activeIndex != activeIndex ||
        oldDelegate.plotRect != plotRect ||
        oldDelegate.defaultBarColor != defaultBarColor ||
        oldDelegate.referenceLine != referenceLine;
  }
}
