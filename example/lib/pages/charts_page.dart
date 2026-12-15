import 'package:expressive_kit/expressive_kit.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/section_header.dart';

enum _BarDataset { weekly, hourly, categories, empty }

enum _LineDataset { heartRate, multiSeries, threeSeries, empty }

enum _SegmentDataset { expenses, fluentLegends, empty }

class ChartsPage extends StatefulWidget {
  const ChartsPage({
    required this.designSystem,
    required this.onShowFeedback,
    super.key,
  });

  final ExpressiveDesignSystem designSystem;
  final ValueChanged<String> onShowFeedback;

  @override
  State<ChartsPage> createState() => _ChartsPageState();
}

class _ChartsPageState extends State<ChartsPage> {
  // ── Bar Chart State ───────────────────────────────────────────────────────
  _BarDataset _barDataset = _BarDataset.weekly;
  bool? _barShowGridLines;
  bool? _barShowValueLabels;
  bool? _barShowXAxisTicks;
  bool _barInteractive = true;
  bool _barShowReferenceLine = true;
  bool _barDashedReferenceLine = false;
  bool _barCustomFormatter = false;
  int _barYAxisTicks = 4;
  double _barHeight = 240;
  ExpressiveChartSelection? _barSelection;

  // ── Line Chart State ──────────────────────────────────────────────────────
  _LineDataset _lineDataset = _LineDataset.multiSeries;
  bool _lineSmoothCurves = false;
  bool _lineShowLegend = true;
  bool _lineInteractive = true;
  bool? _lineShowGridLines;
  bool? _lineShowPoints;
  bool _lineShowRangeBand = true;
  bool _lineShowReferenceLine = false;
  bool _lineShowAnnotations = true;
  int _lineYAxisTicks = 5;
  double _lineHeight = 280;
  ExpressiveChartSelection? _lineSelection;

  // ── Segment Chart State ───────────────────────────────────────────────────
  _SegmentDataset _segmentDataset = _SegmentDataset.expenses;
  int _segmentSelectedIndex = 0;
  bool _segmentIsExpanded = false;
  bool _segmentShowIcons = true;
  bool _segmentShowAction = true;
  bool _segmentCustomFormatter = false;
  ExpressiveChartSelection? _segmentSelection;

  // ── Sample Datasets ───────────────────────────────────────────────────────

  List<ExpressiveChartPoint> _buildBarPoints() {
    return switch (_barDataset) {
      _BarDataset.weekly => const [
        ExpressiveChartPoint(
          label: 'L',
          value: 1.10,
          tooltipLabel: 'Lun, 7 dic',
        ),
        ExpressiveChartPoint(
          label: 'M',
          value: 2.06,
          tooltipLabel: 'Mar, 8 dic',
        ),
        ExpressiveChartPoint(
          label: 'X',
          value: 2.00,
          tooltipLabel: 'Mié, 9 dic',
        ),
        ExpressiveChartPoint(
          label: 'J',
          value: 1.27,
          tooltipLabel: 'Jue, 10 dic',
        ),
        ExpressiveChartPoint(
          label: 'V',
          value: 0.64,
          tooltipLabel: 'Vie, 11 dic',
        ),
        ExpressiveChartPoint(
          label: 'S',
          value: 4.49,
          tooltipLabel: 'Sáb, 12 dic',
        ),
        ExpressiveChartPoint(
          label: 'D',
          value: 5.67,
          tooltipLabel: 'Dom, 13 dic',
          isHighlighted: true,
        ),
      ],
      _BarDataset.hourly => const [
        ExpressiveChartPoint(label: '12a.m.', value: 0.00),
        ExpressiveChartPoint(label: '2a.m.', value: 0.052),
        ExpressiveChartPoint(label: '4a.m.', value: 0.00),
        ExpressiveChartPoint(label: '6a.m.', value: 0.004),
        ExpressiveChartPoint(label: '8a.m.', value: 0.00),
        ExpressiveChartPoint(label: '10a.m.', value: 0.053),
        ExpressiveChartPoint(label: '12p.m.', value: 0.049),
        ExpressiveChartPoint(label: '1p.m.', value: 0.032),
        ExpressiveChartPoint(label: '2p.m.', value: 0.079),
        ExpressiveChartPoint(label: '4p.m.', value: 0.00),
        ExpressiveChartPoint(
          label: '6p.m.',
          value: 0.088,
          tooltipLabel: '6:00–7:00 p.m.',
          isHighlighted: true,
        ),
        ExpressiveChartPoint(label: '7p.m.', value: 0.016),
        ExpressiveChartPoint(label: '8p.m.', value: 0.013),
        ExpressiveChartPoint(label: '11p.m.', value: 0.00),
      ],
      _BarDataset.categories => const [
        ExpressiveChartPoint(
          label: '10',
          value: 51,
          tooltipLabel: 'Category 10',
          color: Color(0xFFE3008C),
        ),
        ExpressiveChartPoint(
          label: '30',
          value: 14,
          tooltipLabel: 'Category 30',
          color: Color(0xFF886CE4),
        ),
        ExpressiveChartPoint(
          label: '40',
          value: 66,
          tooltipLabel: 'Category 40',
          color: Color(0xFF9E3A9A),
        ),
        ExpressiveChartPoint(
          label: '62',
          value: 16,
          tooltipLabel: 'Category 62',
          color: Color(0xFF886CE4),
        ),
        ExpressiveChartPoint(
          label: '67',
          value: 89,
          tooltipLabel: 'Category 67',
          color: Color(0xFF567999),
        ),
      ],
      _BarDataset.empty => const [],
    };
  }

  List<ExpressiveChartSeries> _buildLineSeries() {
    return switch (_lineDataset) {
      _LineDataset.heartRate => const [
        ExpressiveChartSeries(
          id: 'resting_hr',
          name: 'Dentro del intervalo',
          color: Color(0xFF4CAF50),
          unit: 'ppm',
          points: [
            ExpressiveChartPoint(
              label: 'M',
              value: 74,
              tooltipLabel: 'Mar, 8 dic',
            ),
            ExpressiveChartPoint(
              label: 'X',
              value: 74,
              tooltipLabel: 'Mié, 9 dic',
            ),
            ExpressiveChartPoint(
              label: 'J',
              value: 74,
              tooltipLabel: 'Jue, 10 dic',
            ),
            ExpressiveChartPoint(
              label: 'V',
              value: 72,
              tooltipLabel: 'Vie, 11 dic',
            ),
            ExpressiveChartPoint(
              label: 'S',
              value: 71,
              tooltipLabel: 'Sáb, 12 dic',
            ),
            ExpressiveChartPoint(
              label: 'D',
              value: 73,
              tooltipLabel: 'Dom, 13 dic',
            ),
            ExpressiveChartPoint(
              label: 'L',
              value: 72,
              tooltipLabel: 'Lun, 14 dic',
              isHighlighted: true,
            ),
          ],
        ),
      ],
      _LineDataset.multiSeries => const [
        ExpressiveChartSeries(
          id: 'legacy',
          name: 'From_Legacy_to_O365',
          color: Color(0xFF57811B),
          points: [
            ExpressiveChartPoint(
              label: '03/03',
              value: 297,
              tooltipLabel: '3 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/04',
              value: 284,
              tooltipLabel: '4 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/05',
              value: 282,
              tooltipLabel: '5 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/06',
              value: 295,
              tooltipLabel: '6 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/07',
              value: 294,
              tooltipLabel: '7 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/08',
              value: 300,
              tooltipLabel: '8 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/09',
              value: 298,
              tooltipLabel: '9 Mar 2020, 00:00 GMT',
            ),
          ],
        ),
        ExpressiveChartSeries(
          id: 'all',
          name: 'All',
          color: Color(0xFFC19C00),
          markerShape: ExpressiveChartMarkerShape.square,
          points: [
            ExpressiveChartPoint(
              label: '03/03',
              value: 292,
              tooltipLabel: '3 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/04',
              value: 287,
              tooltipLabel: '4 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/05',
              value: 287,
              tooltipLabel: '5 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/06',
              value: 292,
              tooltipLabel: '6 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/07',
              value: 287,
              tooltipLabel: '7 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/08',
              value: 297,
              tooltipLabel: '8 Mar 2020, 00:00 GMT',
            ),
            ExpressiveChartPoint(
              label: '03/09',
              value: 292,
              tooltipLabel: '9 Mar 2020, 00:00 GMT',
            ),
          ],
        ),
      ],
      _LineDataset.threeSeries => const [
        ExpressiveChartSeries(
          id: 'web',
          name: 'Web',
          color: Color(0xFF4F6BED),
          points: [
            ExpressiveChartPoint(label: 'Jan', value: 120),
            ExpressiveChartPoint(label: 'Feb', value: 145),
            ExpressiveChartPoint(label: 'Mar', value: 138),
            ExpressiveChartPoint(label: 'Apr', value: 172),
            ExpressiveChartPoint(label: 'May', value: 195),
            ExpressiveChartPoint(label: 'Jun', value: 210),
          ],
        ),
        ExpressiveChartSeries(
          id: 'mobile',
          name: 'Mobile',
          color: Color(0xFFE3008C),
          markerShape: ExpressiveChartMarkerShape.diamond,
          points: [
            ExpressiveChartPoint(label: 'Jan', value: 95),
            ExpressiveChartPoint(label: 'Feb', value: 130),
            ExpressiveChartPoint(label: 'Mar', value: 165),
            ExpressiveChartPoint(label: 'Apr', value: 158),
            ExpressiveChartPoint(label: 'May', value: 220),
            ExpressiveChartPoint(label: 'Jun', value: 245),
          ],
        ),
        ExpressiveChartSeries(
          id: 'desktop',
          name: 'Desktop',
          color: Color(0xFF0099BC),
          isDashed: true,
          markerShape: ExpressiveChartMarkerShape.square,
          points: [
            ExpressiveChartPoint(label: 'Jan', value: 80),
            ExpressiveChartPoint(label: 'Feb', value: 88),
            ExpressiveChartPoint(label: 'Mar', value: 102),
            ExpressiveChartPoint(label: 'Apr', value: 115),
            ExpressiveChartPoint(label: 'May', value: 128),
            ExpressiveChartPoint(label: 'Jun', value: 142),
          ],
        ),
      ],
      _LineDataset.empty => const [],
    };
  }

  List<ExpressiveChartPoint> _buildSegmentPoints() {
    return switch (_segmentDataset) {
      _SegmentDataset.expenses => const [
        ExpressiveChartPoint(
          label: 'Food',
          value: 420,
          tooltipLabel: 'Food & Dining',
          color: Color(0xFF2ED9C3),
        ),
        ExpressiveChartPoint(
          label: 'Transport',
          value: 185,
          tooltipLabel: 'Public & Ride-share',
          color: Color(0xFF1E88E5),
        ),
        ExpressiveChartPoint(
          label: 'Health',
          value: 140,
          tooltipLabel: 'Pharmacy & Gym',
          color: Color(0xFF4CAF50),
        ),
        ExpressiveChartPoint(
          label: 'Leisure',
          value: 255,
          tooltipLabel: 'Streaming & Games',
          color: Color(0xFF886CE4),
        ),
      ],
      _SegmentDataset.fluentLegends => const [
        ExpressiveChartPoint(
          label: 'First Legend',
          value: 40,
          tooltipLabel: 'This is the first legend of the chart',
          color: Color(0xFF5C005C),
        ),
        ExpressiveChartPoint(
          label: 'Second Legend',
          value: 23,
          tooltipLabel: 'This is the second legend of the chart',
          color: Color(0xFFE81123),
        ),
        ExpressiveChartPoint(
          label: 'Third Legend',
          value: 32,
          tooltipLabel: 'This is the third legend of the chart',
          color: Color(0xFF0078D4),
        ),
        ExpressiveChartPoint(
          label: 'Fourth Legend',
          value: 75,
          tooltipLabel: 'This is the fourth legend of the chart',
          color: Color(0xFF107C10),
        ),
      ],
      _SegmentDataset.empty => const [],
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      children: [
        const SectionHeader(
          title: 'ExpressiveBarChart',
          subtitle:
              'Material 3 Expressive capsule bars & Fluent 2 categorical bars '
              'with hover/touch scrubbing.',
        ),
        const SizedBox(height: 12),
        _buildChartCard(
          context,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SelectionBanner(
                selection: _barSelection,
                emptyLabel: 'Hover or drag across bars to inspect values',
              ),
              const SizedBox(height: 12),
              ExpressiveBarChart(
                points: _buildBarPoints(),
                unit: _barDataset == _BarDataset.categories ? null : 'km',
                referenceLine: _barShowReferenceLine
                    ? ExpressiveChartReferenceLine(
                        value: _barDataset == _BarDataset.hourly
                            ? 0.06
                            : _barDataset == _BarDataset.categories
                            ? 50
                            : 8.05,
                        label: _barDataset == _BarDataset.hourly
                            ? '0.06'
                            : _barDataset == _BarDataset.categories
                            ? 'Goal: 50'
                            : '8,05',
                        isDashed: _barDashedReferenceLine,
                      )
                    : null,
                yAxisTicks: _barYAxisTicks,
                height: _barHeight,
                showGridLines: _barShowGridLines,
                showValueLabels: _barShowValueLabels,
                showXAxisTicks: _barShowXAxisTicks,
                interactive: _barInteractive,
                yAxisFormatter: _barCustomFormatter
                    ? (v) => '${v.toStringAsFixed(1)}x'
                    : null,
                valueFormatter: _barCustomFormatter
                    ? (v) => '${v.toStringAsFixed(2)}★'
                    : null,
                designSystem: widget.designSystem,
                onSelectionChanged: (selection) {
                  setState(() => _barSelection = selection);
                },
              ),
              const Divider(height: 28),
              _buildBarControls(theme),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const SectionHeader(
          title: 'ExpressiveLineChart',
          subtitle:
              '1..N overlapping lines with vertical scrubber, range bands, '
              'event annotations, and interactive legend.',
        ),
        const SizedBox(height: 12),
        _buildChartCard(
          context,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SelectionBanner(
                selection: _lineSelection,
                emptyLabel: 'Hover or drag across lines to inspect all series',
              ),
              const SizedBox(height: 12),
              ExpressiveLineChart(
                series: _buildLineSeries(),
                rangeBand:
                    _lineShowRangeBand && _lineDataset == _LineDataset.heartRate
                    ? const ExpressiveChartRangeBand(
                        min: 66,
                        max: 76,
                        label: 'Intervalo personal',
                        color: Color(0xFF4CAF50),
                        perPointRanges: [
                          ExpressiveChartRangePoint(min: 66, max: 75),
                          ExpressiveChartRangePoint(min: 67, max: 75),
                          ExpressiveChartRangePoint(min: 67, max: 76),
                          ExpressiveChartRangePoint(min: 67, max: 75),
                          ExpressiveChartRangePoint(min: 67, max: 75),
                          ExpressiveChartRangePoint(min: 68, max: 75),
                          ExpressiveChartRangePoint(min: 68, max: 75),
                        ],
                      )
                    : _lineShowRangeBand && _lineDataset != _LineDataset.empty
                    ? ExpressiveChartRangeBand(
                        min: _lineDataset == _LineDataset.multiSeries
                            ? 286
                            : 110,
                        max: _lineDataset == _LineDataset.multiSeries
                            ? 296
                            : 180,
                        label: 'Target zone',
                      )
                    : null,
                referenceLine:
                    _lineShowReferenceLine && _lineDataset != _LineDataset.empty
                    ? ExpressiveChartReferenceLine(
                        value: _lineDataset == _LineDataset.heartRate
                            ? 73
                            : _lineDataset == _LineDataset.multiSeries
                            ? 292
                            : 150,
                        isDashed: true,
                      )
                    : null,
                annotations:
                    _lineShowAnnotations &&
                        _lineDataset == _LineDataset.multiSeries
                    ? const [
                        ExpressiveChartAnnotation(
                          pointIndex: 1,
                          label: '3 events',
                        ),
                        ExpressiveChartAnnotation(
                          pointIndex: 3,
                          label: 'event 4',
                        ),
                        ExpressiveChartAnnotation(
                          pointIndex: 5,
                          label: 'event 5',
                        ),
                      ]
                    : const [],
                minY: _lineDataset == _LineDataset.heartRate
                    ? 64
                    : _lineDataset == _LineDataset.multiSeries
                    ? 282
                    : null,
                maxY: _lineDataset == _LineDataset.heartRate
                    ? 78
                    : _lineDataset == _LineDataset.multiSeries
                    ? 302
                    : null,
                yAxisTicks: _lineYAxisTicks,
                height: _lineHeight,
                showGridLines: _lineShowGridLines,
                showLegend: _lineShowLegend,
                showPoints: _lineShowPoints,
                smoothCurves: _lineSmoothCurves,
                interactive: _lineInteractive,
                yAxisFormatter: _lineDataset == _LineDataset.multiSeries
                    ? (v) => '\$${v.toInt()}'
                    : null,
                designSystem: widget.designSystem,
                onSelectionChanged: (selection) {
                  setState(() => _lineSelection = selection);
                },
              ),
              const Divider(height: 28),
              _buildLineControls(theme),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const SectionHeader(
          title: 'ExpressiveSegmentChart',
          subtitle:
              'Material 3 Expressive proportional breakdown & Fluent 2 '
              'StackedBarChart with hover/touch callout and legend focus.',
        ),
        const SizedBox(height: 12),
        _buildChartCard(
          context,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SelectionBanner(
                selection: _segmentSelection,
                emptyLabel: 'Tap a chip, row, or legend item (hover segments in Fluent)',
              ),
              const SizedBox(height: 12),
              ExpressiveSegmentChart(
                points: _buildSegmentPoints(),
                selectedIndex: _segmentSelectedIndex,
                isExpanded: _segmentIsExpanded,
                totalLabel: _segmentDataset == _SegmentDataset.fluentLegends
                    ? 'Stacked bar chart'
                    : 'Total',
                actionLabel: 'Details',
                unit: _segmentDataset == _SegmentDataset.expenses
                    ? 'USD'
                    : null,
                valueFormatter: _segmentCustomFormatter
                    ? (v) => '${v.toStringAsFixed(1)} pts'
                    : null,
                itemIconBuilder: _segmentShowIcons
                    ? (context, point, index, isSelected) {
                        const icons = [
                          HugeIcons.strokeRoundedRestaurant01,
                          HugeIcons.strokeRoundedBus01,
                          HugeIcons.strokeRoundedHeartCheck,
                          HugeIcons.strokeRoundedGameController01,
                        ];
                        return HugeIcon(
                          icon: icons[index % icons.length],
                          size: 16,
                          color: point.color,
                        );
                      }
                    : null,
                designSystem: widget.designSystem,
                onSelectionChanged: (selection) {
                  setState(() {
                    _segmentSelection = selection;
                    if (selection != null) {
                      _segmentSelectedIndex = selection.index;
                    }
                  });
                },
                onActionPressed: _segmentShowAction
                    ? (point, index) {
                        widget.onShowFeedback(
                          'Details: ${point.label} (${point.value})',
                        );
                      }
                    : null,
              ),
              const Divider(height: 28),
              _buildSegmentControls(theme),
            ],
          ),
        ),
        const SizedBox(height: 80),
      ],
    );
  }

  Widget _buildChartCard(BuildContext context, {required Widget child}) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      color: colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Padding(padding: const EdgeInsets.all(16), child: child),
    );
  }

  Widget _buildBarControls(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Dataset', style: theme.textTheme.labelLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Weekly (M3)'),
              selected: _barDataset == _BarDataset.weekly,
              onSelected: (_) => setState(() {
                _barDataset = _BarDataset.weekly;
                _barSelection = null;
              }),
            ),
            ChoiceChip(
              label: const Text('Hourly (M3)'),
              selected: _barDataset == _BarDataset.hourly,
              onSelected: (_) => setState(() {
                _barDataset = _BarDataset.hourly;
                _barSelection = null;
              }),
            ),
            ChoiceChip(
              label: const Text('Categories (Fluent)'),
              selected: _barDataset == _BarDataset.categories,
              onSelected: (_) => setState(() {
                _barDataset = _BarDataset.categories;
                _barSelection = null;
              }),
            ),
            ChoiceChip(
              label: const Text('Empty'),
              selected: _barDataset == _BarDataset.empty,
              onSelected: (_) => setState(() {
                _barDataset = _BarDataset.empty;
                _barSelection = null;
              }),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            _TriStateChip(
              label: 'GridLines',
              value: _barShowGridLines,
              onChanged: (v) => setState(() => _barShowGridLines = v),
            ),
            _TriStateChip(
              label: 'ValueLabels',
              value: _barShowValueLabels,
              onChanged: (v) => setState(() => _barShowValueLabels = v),
            ),
            _TriStateChip(
              label: 'XAxisTicks',
              value: _barShowXAxisTicks,
              onChanged: (v) => setState(() => _barShowXAxisTicks = v),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            _LabeledSwitch(
              label: 'interactive',
              value: _barInteractive,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _barInteractive = v),
            ),
            _LabeledSwitch(
              label: 'referenceLine',
              value: _barShowReferenceLine,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _barShowReferenceLine = v),
            ),
            _LabeledSwitch(
              label: 'dashedRef',
              value: _barDashedReferenceLine,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _barDashedReferenceLine = v),
            ),
            _LabeledSwitch(
              label: 'customFormatter',
              value: _barCustomFormatter,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _barCustomFormatter = v),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ExpressiveSlider(
          value: _barYAxisTicks.toDouble(),
          min: 2,
          max: 8,
          divisions: 6,
          title: 'yAxisTicks: $_barYAxisTicks',
          designSystem: widget.designSystem,
          onChanged: (v) => setState(() => _barYAxisTicks = v.round()),
        ),
        const SizedBox(height: 8),
        ExpressiveSlider(
          value: _barHeight,
          min: 180,
          max: 360,
          divisions: 9,
          title: 'height: ${_barHeight.round()} px',
          designSystem: widget.designSystem,
          onChanged: (v) => setState(() => _barHeight = v),
        ),
      ],
    );
  }

  Widget _buildLineControls(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Dataset', style: theme.textTheme.labelLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Heart Rate (M3)'),
              selected: _lineDataset == _LineDataset.heartRate,
              onSelected: (_) => setState(() {
                _lineDataset = _LineDataset.heartRate;
                _lineSelection = null;
              }),
            ),
            ChoiceChip(
              label: const Text('Multi-Series (Fluent)'),
              selected: _lineDataset == _LineDataset.multiSeries,
              onSelected: (_) => setState(() {
                _lineDataset = _LineDataset.multiSeries;
                _lineSelection = null;
              }),
            ),
            ChoiceChip(
              label: const Text('3 Overlapping Series'),
              selected: _lineDataset == _LineDataset.threeSeries,
              onSelected: (_) => setState(() {
                _lineDataset = _LineDataset.threeSeries;
                _lineSelection = null;
              }),
            ),
            ChoiceChip(
              label: const Text('Empty'),
              selected: _lineDataset == _LineDataset.empty,
              onSelected: (_) => setState(() {
                _lineDataset = _LineDataset.empty;
                _lineSelection = null;
              }),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            _TriStateChip(
              label: 'GridLines',
              value: _lineShowGridLines,
              onChanged: (v) => setState(() => _lineShowGridLines = v),
            ),
            _TriStateChip(
              label: 'ShowPoints',
              value: _lineShowPoints,
              onChanged: (v) => setState(() => _lineShowPoints = v),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            _LabeledSwitch(
              label: 'smoothCurves',
              value: _lineSmoothCurves,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _lineSmoothCurves = v),
            ),
            _LabeledSwitch(
              label: 'showLegend',
              value: _lineShowLegend,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _lineShowLegend = v),
            ),
            _LabeledSwitch(
              label: 'interactive',
              value: _lineInteractive,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _lineInteractive = v),
            ),
            _LabeledSwitch(
              label: 'rangeBand',
              value: _lineShowRangeBand,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _lineShowRangeBand = v),
            ),
            _LabeledSwitch(
              label: 'referenceLine',
              value: _lineShowReferenceLine,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _lineShowReferenceLine = v),
            ),
            _LabeledSwitch(
              label: 'annotations',
              value: _lineShowAnnotations,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _lineShowAnnotations = v),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ExpressiveSlider(
          value: _lineYAxisTicks.toDouble(),
          min: 2,
          max: 8,
          divisions: 6,
          title: 'yAxisTicks: $_lineYAxisTicks',
          designSystem: widget.designSystem,
          onChanged: (v) => setState(() => _lineYAxisTicks = v.round()),
        ),
        const SizedBox(height: 8),
        ExpressiveSlider(
          value: _lineHeight,
          min: 200,
          max: 380,
          divisions: 9,
          title: 'height: ${_lineHeight.round()} px',
          designSystem: widget.designSystem,
          onChanged: (v) => setState(() => _lineHeight = v),
        ),
      ],
    );
  }

  Widget _buildSegmentControls(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Dataset', style: theme.textTheme.labelLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Expenses (M3)'),
              selected: _segmentDataset == _SegmentDataset.expenses,
              onSelected: (_) => setState(() {
                _segmentDataset = _SegmentDataset.expenses;
                _segmentSelectedIndex = 0;
                _segmentSelection = null;
              }),
            ),
            ChoiceChip(
              label: const Text('Legends (Fluent)'),
              selected: _segmentDataset == _SegmentDataset.fluentLegends,
              onSelected: (_) => setState(() {
                _segmentDataset = _SegmentDataset.fluentLegends;
                _segmentSelectedIndex = 0;
                _segmentSelection = null;
              }),
            ),
            ChoiceChip(
              label: const Text('Empty'),
              selected: _segmentDataset == _SegmentDataset.empty,
              onSelected: (_) => setState(() {
                _segmentDataset = _SegmentDataset.empty;
                _segmentSelectedIndex = 0;
                _segmentSelection = null;
              }),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            _LabeledSwitch(
              label: 'isExpanded',
              value: _segmentIsExpanded,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _segmentIsExpanded = v),
            ),
            _LabeledSwitch(
              label: 'showIcons',
              value: _segmentShowIcons,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _segmentShowIcons = v),
            ),
            _LabeledSwitch(
              label: 'showAction',
              value: _segmentShowAction,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _segmentShowAction = v),
            ),
            _LabeledSwitch(
              label: 'customFormatter',
              value: _segmentCustomFormatter,
              designSystem: widget.designSystem,
              onChanged: (v) => setState(() => _segmentCustomFormatter = v),
            ),
          ],
        ),
      ],
    );
  }
}

class _SelectionBanner extends StatelessWidget {
  const _SelectionBanner({required this.selection, required this.emptyLabel});

  final ExpressiveChartSelection? selection;
  final String emptyLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final sel = selection;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: sel == null
          ? Text(
              emptyLabel,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            )
          : Wrap(
              spacing: 12,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'Selected [${sel.index}]: ${sel.tooltipLabel ?? sel.label}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                for (final entry in sel.entries)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: entry.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${entry.seriesName}: ${entry.point.value}'
                        '${entry.unit != null ? ' ${entry.unit}' : ''}',
                        style: theme.textTheme.labelSmall,
                      ),
                    ],
                  ),
              ],
            ),
    );
  }
}

class _TriStateChip extends StatelessWidget {
  const _TriStateChip({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool? value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    final stateLabel = switch (value) {
      null => 'Auto',
      true => 'On',
      false => 'Off',
    };

    return ActionChip(
      label: Text('$label: $stateLabel'),
      onPressed: () {
        final next = switch (value) {
          null => true,
          true => false,
          false => null,
        };
        onChanged(next);
      },
    );
  }
}

class _LabeledSwitch extends StatelessWidget {
  const _LabeledSwitch({
    required this.label,
    required this.value,
    required this.designSystem,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ExpressiveDesignSystem designSystem;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExpressiveSwitch(
          value: value,
          designSystem: designSystem,
          onChanged: onChanged,
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
