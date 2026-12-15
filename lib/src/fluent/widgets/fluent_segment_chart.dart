import 'dart:math' as math;

import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/models/expressive_chart_data.dart';
import 'package:expressive_kit/src/shared/chart_base.dart';
import 'package:expressive_kit/src/widgets/expressive_segment_chart.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/gestures.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Microsoft Fluent 2 (`StackedBarChart`) de
/// [ExpressiveSegmentChart].
class FluentSegmentChart extends StatefulWidget {
  const new({required this.chart, super.key});

  final ExpressiveSegmentChart chart;

  @override
  State<FluentSegmentChart> createState() => _FluentSegmentChartState();
}

class _FluentSegmentChartState extends State<FluentSegmentChart> {
  int? _hoveredSegmentIndex;
  int? _hoveredLegendIndex;
  int? _pinnedLegendIndex;

  ExpressiveSegmentChart get chart => widget.chart;

  int? get _focusedLegendIndex => _hoveredLegendIndex ?? _pinnedLegendIndex;

  void _emitSelection(int index, Color color) {
    final point = chart.points[index];
    chart.onSelectionChanged?.call(
      ExpressiveChartSelection(
        index: index,
        label: point.label,
        tooltipLabel: point.tooltipLabel,
        entries: [
          ExpressiveChartSelectionEntry(
            seriesId: 'segment',
            seriesName: point.label,
            point: point,
            color: color,
            unit: chart.unit,
          ),
        ],
      ),
    );
  }

  String _formatPointValue(ExpressiveChartPoint point) {
    return point.formattedValue ??
        ChartMath.formatValue(
          point.value,
          unit: chart.unit,
          formatter: chart.valueFormatter,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = ExpressiveLocalizations.of(context);
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final isDark = fluent.brightness == Brightness.dark;

    if (chart.points.isEmpty) {
      return Container(
        decoration: BoxDecoration(
          color: fluent.neutralBackground1,
          borderRadius: BorderRadius.circular(FluentTokens.radiusLarge),
          border: Border.all(color: fluent.neutralStroke2),
        ),
        padding: EdgeInsets.all(chart.isExpanded ? 18 : 14),
        child: Center(
          child: Text(
            chart.emptyText ?? l10n?.chartNoData ?? 'No data available',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: fluent.neutralForeground3,
            ),
          ),
        ),
      );
    }

    final palette = ChartPalettes.fluentSeriesColors(fluent.brightness);
    final safeIndex = chart.selectedIndex.clamp(0, chart.points.length - 1);
    final selectedItem = chart.points[safeIndex];
    final totalValue = chart.points.fold<double>(
      0,
      (prev, element) => prev + element.value,
    );
    final totalFormat = ChartMath.formatValue(
      totalValue,
      unit: chart.unit,
      formatter: chart.valueFormatter,
    );
    final focusedLegend = _focusedLegendIndex;
    final hoveredSegment = _hoveredSegmentIndex;

    final flexValues = <int>[
      for (final point in chart.points)
        if (totalValue > 0)
          ((point.value / totalValue) * 1000).round().clamp(15, 1000)
        else
          1,
    ];

    return Container(
      decoration: BoxDecoration(
        color: fluent.neutralBackground1,
        borderRadius: BorderRadius.circular(FluentTokens.radiusLarge),
        border: Border.all(color: fluent.neutralStroke2),
      ),
      padding: EdgeInsets.all(chart.isExpanded ? 18 : 14),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final expandedContent = Column(
            spacing: 8,
            children: [
              for (var i = 0; i < chart.points.length; i++)
                _FluentSegmentExpandedItem(
                  point: chart.points[i],
                  color: chart.points[i].color ?? palette[i % palette.length],
                  formattedValue: _formatPointValue(chart.points[i]),
                  percentage: totalValue > 0
                      ? (chart.points[i].value / totalValue * 100)
                      : 0,
                  isSelected: i == safeIndex,
                  isDimmed: focusedLegend != null && focusedLegend != i,
                  fluent: fluent,
                  icon: chart.itemIconBuilder?.call(
                    context,
                    chart.points[i],
                    i,
                    i == safeIndex,
                  ),
                  onTap: () => _emitSelection(
                    i,
                    chart.points[i].color ?? palette[i % palette.length],
                  ),
                ),
            ],
          );

          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            chart.totalLabel ?? 'Total',
                            style: TextStyle(
                              fontSize: 12,
                              color: fluent.neutralForeground2,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            totalFormat,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: fluent.neutralForeground1,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (chart.onActionPressed != null) ...[
                    const SizedBox(width: 8),
                    InkWell(
                      borderRadius: BorderRadius.circular(
                        FluentTokens.radiusMedium,
                      ),
                      onTap: () =>
                          chart.onActionPressed!(selectedItem, safeIndex),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: fluent.neutralBackground2,
                          borderRadius: BorderRadius.circular(
                            FluentTokens.radiusMedium,
                          ),
                          border: Border.all(color: fluent.neutralStroke1),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              chart.actionLabel ?? 'Details',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: fluent.neutralForeground1,
                              ),
                            ),
                            const SizedBox(width: 4),
                            HugeIcon(
                              icon: HugeIcons.strokeRoundedArrowRight01,
                              size: 14,
                              color: fluent.neutralForeground1,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 10),
              LayoutBuilder(
                builder: (context, barConstraints) {
                  final barWidth = barConstraints.maxWidth;
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SizedBox(
                        height: 14,
                        child: Row(
                          children: [
                            for (var i = 0; i < chart.points.length; i++) ...[
                              if (i > 0) const SizedBox(width: 2),
                              Expanded(
                                flex: flexValues[i],
                                child: _buildSegment(
                                  index: i,
                                  point: chart.points[i],
                                  color:
                                      chart.points[i].color ??
                                      palette[i % palette.length],
                                  isDimmed:
                                      focusedLegend != null &&
                                      focusedLegend != i,
                                  isDark: isDark,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (hoveredSegment != null &&
                          hoveredSegment >= 0 &&
                          hoveredSegment < chart.points.length)
                        _buildCallout(
                          fluent: fluent,
                          barWidth: barWidth,
                          flexValues: flexValues,
                          index: hoveredSegment,
                          point: chart.points[hoveredSegment],
                          color:
                              chart.points[hoveredSegment].color ??
                              palette[hoveredSegment % palette.length],
                        ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 12),
              if (chart.isExpanded)
                if (constraints.hasBoundedHeight)
                  Flexible(
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(
                        parent: kIsWeb
                            ? ClampingScrollPhysics()
                            : BouncingScrollPhysics(),
                      ),
                      child: expandedContent,
                    ),
                  )
                else
                  expandedContent
              else
                Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    for (var i = 0; i < chart.points.length; i++)
                      _FluentLegendItem(
                        point: chart.points[i],
                        color:
                            chart.points[i].color ??
                            palette[i % palette.length],
                        isFocused: focusedLegend == i,
                        isDimmed: focusedLegend != null && focusedLegend != i,
                        fluent: fluent,
                        icon: chart.itemIconBuilder?.call(
                          context,
                          chart.points[i],
                          i,
                          i == safeIndex,
                        ),
                        onHoverChanged: (hovering) {
                          setState(() {
                            _hoveredLegendIndex = hovering ? i : null;
                          });
                        },
                        onTap: () {
                          final color =
                              chart.points[i].color ??
                              palette[i % palette.length];
                          setState(() {
                            _pinnedLegendIndex = _pinnedLegendIndex == i
                                ? null
                                : i;
                          });
                          _emitSelection(i, color);
                        },
                      ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSegment({
    required int index,
    required ExpressiveChartPoint point,
    required Color color,
    required bool isDimmed,
    required bool isDark,
  }) {
    final effectiveColor = isDimmed
        ? color.withValues(alpha: isDark ? 0.16 : 0.14)
        : color;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hoveredSegmentIndex = index),
      onExit: (_) {
        if (_hoveredSegmentIndex == index) {
          setState(() => _hoveredSegmentIndex = null);
        }
      },
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (event) {
          if (event.kind != PointerDeviceKind.mouse) {
            setState(() => _hoveredSegmentIndex = index);
          }
        },
        onPointerUp: (event) {
          if (event.kind != PointerDeviceKind.mouse &&
              _hoveredSegmentIndex == index) {
            setState(() => _hoveredSegmentIndex = null);
          }
        },
        onPointerCancel: (event) {
          if (event.kind != PointerDeviceKind.mouse &&
              _hoveredSegmentIndex == index) {
            setState(() => _hoveredSegmentIndex = null);
          }
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => _emitSelection(index, color),
          child: AnimatedContainer(
            duration: FluentTokens.durationFast,
            curve: FluentTokens.curveEasyEase,
            color: effectiveColor,
          ),
        ),
      ),
    );
  }

  Widget _buildCallout({
    required FluentColors fluent,
    required double barWidth,
    required List<int> flexValues,
    required int index,
    required ExpressiveChartPoint point,
    required Color color,
  }) {
    final totalFlex = flexValues.fold<int>(0, (a, b) => a + b);
    var prefixFlex = 0;
    for (var i = 0; i < index; i++) {
      prefixFlex += flexValues[i];
    }
    final centerFraction = totalFlex > 0
        ? (prefixFlex + flexValues[index] / 2) / totalFlex
        : 0.5;
    final anchorX = centerFraction * barWidth;

    const estimatedWidth = 176.0;
    final maxLeft = math.max<double>(0, barWidth - estimatedWidth);
    final left = (anchorX - estimatedWidth / 2).clamp(0.0, maxLeft);

    return Positioned(
      left: left,
      bottom: 22,
      child: IgnorePointer(
        child: Container(
          constraints: const BoxConstraints(minWidth: 112, maxWidth: 230),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: fluent.neutralBackground1,
            borderRadius: BorderRadius.circular(FluentTokens.radiusMedium),
            border: Border.all(color: fluent.neutralStroke2),
            boxShadow: FluentTokens.shadow16(fluent.brightness),
          ),
          child: IntrinsicHeight(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 3.5,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        point.tooltipLabel ?? point.label,
                        style: TextStyle(
                          fontSize: 12,
                          color: fluent.neutralForeground2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatPointValue(point),
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: color,
                          height: 1.1,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FluentLegendItem extends StatelessWidget {
  const new({
    required this.point,
    required this.color,
    required this.isFocused,
    required this.isDimmed,
    required this.fluent,
    required this.onHoverChanged,
    required this.onTap,
    this.icon,
  });

  final ExpressiveChartPoint point;
  final Color color;
  final bool isFocused;
  final bool isDimmed;
  final FluentColors fluent;
  final Widget? icon;
  final ValueChanged<bool> onHoverChanged;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textColor = isFocused
        ? fluent.neutralForeground1
        : isDimmed
        ? fluent.neutralForeground4
        : fluent.neutralForeground2;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => onHoverChanged(true),
      onExit: (_) => onHoverChanged(false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null)
              Opacity(opacity: isDimmed ? 0.35 : 1, child: icon)
            else
              AnimatedContainer(
                duration: FluentTokens.durationFast,
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: isDimmed ? Colors.transparent : color,
                  border: Border.all(color: color, width: isDimmed ? 1.5 : 0),
                ),
              ),
            const SizedBox(width: 6),
            Text(
              point.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isFocused ? FontWeight.w600 : FontWeight.w400,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FluentSegmentExpandedItem extends StatelessWidget {
  const new({
    required this.point,
    required this.color,
    required this.formattedValue,
    required this.percentage,
    required this.isSelected,
    required this.isDimmed,
    required this.fluent,
    required this.onTap,
    this.icon,
  });

  final ExpressiveChartPoint point;
  final Color color;
  final String formattedValue;
  final double percentage;
  final bool isSelected;
  final bool isDimmed;
  final FluentColors fluent;
  final Widget? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(FluentTokens.radiusMedium),
      onTap: onTap,
      child: AnimatedContainer(
        duration: FluentTokens.durationFast,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? fluent.neutralBackground1Hover
              : fluent.neutralBackground2,
          borderRadius: BorderRadius.circular(FluentTokens.radiusMedium),
          border: Border.all(
            color: isSelected ? color : fluent.neutralStroke2,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          spacing: 12,
          children: [
            icon ??
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: isDimmed ? Colors.transparent : color,
                    border: Border.all(color: color, width: isDimmed ? 1.5 : 0),
                  ),
                ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                spacing: 6,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    spacing: 8,
                    children: [
                      Flexible(
                        child: Text(
                          point.label,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w400,
                            color: fluent.neutralForeground1,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        formattedValue,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: fluent.neutralForeground1,
                        ),
                      ),
                    ],
                  ),
                  LinearProgressIndicator(
                    value: (percentage / 100).clamp(0.0, 1.0),
                    minHeight: 4,
                    backgroundColor: fluent.neutralStroke2,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ],
              ),
            ),
            Text(
              '${percentage.toInt()}%',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
