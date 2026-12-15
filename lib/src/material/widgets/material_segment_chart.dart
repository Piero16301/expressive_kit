import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/models/expressive_chart_data.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:expressive_kit/src/shared/chart_base.dart';
import 'package:expressive_kit/src/widgets/expressive_segment_chart.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveSegmentChart].
class MaterialExpressiveSegmentChart extends StatelessWidget {
  const new({required this.chart, super.key});

  final ExpressiveSegmentChart chart;

  void _selectIndex(int index, Color color) {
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
    final colorScheme = theme.colorScheme;

    if (chart.points.isEmpty) {
      return Card(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: EdgeInsets.all(chart.isExpanded ? 18 : 14),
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
    final safeIndex = chart.selectedIndex.clamp(0, chart.points.length - 1);
    final selectedItem = chart.points[safeIndex];
    final totalValue = chart.points.fold<double>(
      0,
      (previousValue, element) => previousValue + element.value,
    );
    final selectedPercentage = totalValue > 0
        ? (selectedItem.value / totalValue * 100)
        : 0.0;
    final selectedColor =
        selectedItem.color ?? palette[safeIndex % palette.length];
    final valueFormat = _formatPointValue(selectedItem);
    final totalFormat = ChartMath.formatValue(
      totalValue,
      unit: chart.unit,
      formatter: chart.valueFormatter,
    );

    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final expandedContent = Column(
            spacing: 8,
            children: [
              for (var i = 0; i < chart.points.length; i++)
                _SegmentExpandedItem(
                  point: chart.points[i],
                  color: chart.points[i].color ?? palette[i % palette.length],
                  formattedValue: _formatPointValue(chart.points[i]),
                  percentage: totalValue > 0
                      ? (chart.points[i].value / totalValue * 100)
                      : 0,
                  isSelected: i == safeIndex,
                  icon: chart.itemIconBuilder?.call(
                    context,
                    chart.points[i],
                    i,
                    i == safeIndex,
                  ),
                  onTap: () => _selectIndex(
                    i,
                    chart.points[i].color ?? palette[i % palette.length],
                  ),
                ),
            ],
          );

          return Padding(
            padding: EdgeInsets.all(chart.isExpanded ? 18 : 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 12,
                  children: [
                    Flexible(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            chart.totalLabel ?? 'Total',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              fontVariations: <FontVariation>[
                                ...(theme
                                            .textTheme
                                            .headlineMedium
                                            ?.fontVariations ??
                                        const <FontVariation>[])
                                    .where((v) => v.axis != 'wght'),
                                const FontVariation('wght', 700),
                              ],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              totalFormat,
                              style: theme.textTheme.headlineMedium!.copyWith(
                                fontVariations: <FontVariation>[
                                  ...(theme
                                              .textTheme
                                              .headlineMedium
                                              ?.fontVariations ??
                                          const <FontVariation>[])
                                      .where((v) => v.axis != 'wght'),
                                  const FontVariation('wght', 700),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        spacing: 6,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            spacing: 6,
                            children: [
                              Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  color: selectedColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  selectedItem.label,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  '· $valueFormat '
                                  '(${selectedPercentage.toInt()}%)',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontVariations: <FontVariation>[
                                      ...(theme
                                                  .textTheme
                                                  .bodySmall
                                                  ?.fontVariations ??
                                              const <FontVariation>[])
                                          .where((v) => v.axis != 'wght'),
                                      const FontVariation('wght', 700),
                                    ],
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          if (chart.onActionPressed != null)
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerRight,
                              child: SizedBox(
                                height: 34,
                                child: FilledButton.tonal(
                                  style: FilledButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                    ),
                                  ),
                                  onPressed: () => chart.onActionPressed!(
                                    selectedItem,
                                    safeIndex,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    spacing: 4,
                                    children: [
                                      Text(
                                        chart.actionLabel ?? 'Details',
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                              fontVariations: <FontVariation>[
                                                ...(theme
                                                            .textTheme
                                                            .bodyMedium
                                                            ?.fontVariations ??
                                                        const <FontVariation>[])
                                                    .where(
                                                      (v) => v.axis != 'wght',
                                                    ),
                                                const FontVariation(
                                                  'wght',
                                                  600,
                                                ),
                                              ],
                                            ),
                                      ),
                                      const HugeIcon(
                                        icon:
                                            HugeIcons.strokeRoundedArrowRight01,
                                        size: 16,
                                        strokeWidth: 2,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    height: 14,
                    child: Row(
                      children: [
                        for (var i = 0; i < chart.points.length; i++) ...[
                          if (i > 0) const SizedBox(width: 2),
                          Expanded(
                            flex: totalValue > 0
                                ? ((chart.points[i].value / totalValue) * 1000)
                                      .round()
                                      .clamp(15, 1000)
                                : 1,
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => _selectIndex(
                                i,
                                chart.points[i].color ??
                                    palette[i % palette.length],
                              ),
                              child: AnimatedContainer(
                                duration: ExpressiveMotion.durationShort,
                                color: i == safeIndex
                                    ? (chart.points[i].color ??
                                          palette[i % palette.length])
                                    : (chart.points[i].color ??
                                              palette[i % palette.length])
                                          .withValues(alpha: 0.4),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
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
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      spacing: 8,
                      children: [
                        for (var i = 0; i < chart.points.length; i++)
                          _SegmentChip(
                            point: chart.points[i],
                            color:
                                chart.points[i].color ??
                                palette[i % palette.length],
                            percentage: totalValue > 0
                                ? (chart.points[i].value / totalValue * 100)
                                : 0,
                            isSelected: i == safeIndex,
                            icon: chart.itemIconBuilder?.call(
                              context,
                              chart.points[i],
                              i,
                              i == safeIndex,
                            ),
                            onTap: () => _selectIndex(
                              i,
                              chart.points[i].color ??
                                  palette[i % palette.length],
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SegmentExpandedItem extends StatelessWidget {
  const new({
    required this.point,
    required this.color,
    required this.formattedValue,
    required this.percentage,
    required this.isSelected,
    required this.onTap,
    this.icon,
  });

  final ExpressiveChartPoint point;
  final Color color;
  final String formattedValue;
  final double percentage;
  final bool isSelected;
  final Widget? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: AnimatedContainer(
        duration: ExpressiveMotion.durationShort,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.16)
              : theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.3,
                ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : color.withValues(alpha: 0.2),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          spacing: 12,
          children: [
            if (icon != null)
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: icon,
              )
            else
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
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
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontVariations: <FontVariation>[
                              ...(theme.textTheme.bodyMedium?.fontVariations ??
                                      const <FontVariation>[])
                                  .where((v) => v.axis != 'wght'),
                              FontVariation('wght', isSelected ? 700 : 500),
                            ],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        formattedValue,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontVariations: <FontVariation>[
                            ...(theme.textTheme.bodyMedium?.fontVariations ??
                                    const <FontVariation>[])
                                .where((v) => v.axis != 'wght'),
                            const FontVariation('wght', 700),
                          ],
                        ),
                      ),
                    ],
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (percentage / 100).clamp(0.0, 1.0),
                      minHeight: 6,
                      backgroundColor: color.withValues(alpha: 0.15),
                      valueColor: AlwaysStoppedAnimation<Color>(color),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              constraints: const BoxConstraints(minWidth: 46),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: color.withValues(alpha: isSelected ? 0.25 : 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${percentage.toInt()}%',
                textAlign: TextAlign.center,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: color,
                  fontVariations: <FontVariation>[
                    ...(theme.textTheme.labelMedium?.fontVariations ??
                            const <FontVariation>[])
                        .where((v) => v.axis != 'wght'),
                    const FontVariation('wght', 700),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SegmentChip extends StatelessWidget {
  const new({
    required this.point,
    required this.color,
    required this.percentage,
    required this.isSelected,
    required this.onTap,
    this.icon,
  });

  final ExpressiveChartPoint point;
  final Color color;
  final double percentage;
  final bool isSelected;
  final Widget? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: AnimatedContainer(
        duration: ExpressiveMotion.durationShort,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.2)
              : theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.4,
                ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : color.withValues(alpha: 0.25),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: [
            icon ??
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
            Text(
              '${percentage.toInt()}%',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isSelected ? color : theme.colorScheme.onSurfaceVariant,
                fontVariations: <FontVariation>[
                  ...(theme.textTheme.bodyMedium?.fontVariations ??
                          const <FontVariation>[])
                      .where((v) => v.axis != 'wght'),
                  FontVariation('wght', isSelected ? 700 : 600),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
