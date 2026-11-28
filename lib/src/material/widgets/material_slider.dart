import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveSlider].
class MaterialExpressiveSlider extends StatefulWidget {
  const MaterialExpressiveSlider({
    required this.value,
    required this.onChanged,
    this.onChangeStart,
    this.onChangeEnd,
    this.min = 0.0,
    this.max = 1.0,
    this.divisions,
    this.step,
    this.title,
    this.subtitle,
    this.showSteppers = true,
    this.activeColor,
    this.inactiveColor,
    this.thumbColor,
    this.trackHeight = 16.0,
    this.thumbWidth = 4.0,
    this.thumbHeight = 44.0,
    super.key,
  });

  final double value;
  final ValueChanged<double>? onChanged;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;
  final double min;
  final double max;
  final int? divisions;
  final double? step;
  final String? title;
  final String? subtitle;
  final bool showSteppers;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? thumbColor;
  final double trackHeight;
  final double thumbWidth;
  final double thumbHeight;

  @override
  State<MaterialExpressiveSlider> createState() =>
      _MaterialExpressiveSliderState();
}

class _MaterialExpressiveSliderState extends State<MaterialExpressiveSlider> {
  bool _isDragging = false;
  bool _hasActiveInteraction = false;
  double? _lastValue;

  double get _range => widget.max - widget.min;

  double get _normalizedValue {
    if (_range == 0) return 0;
    return ((widget.value - widget.min) / _range).clamp(0.0, 1.0);
  }

  double _calculateValueFromPosition(double localDx, double trackWidth) {
    final effectiveTrackWidth = trackWidth - widget.thumbWidth;
    final ratio = effectiveTrackWidth > 0
        ? ((localDx - (widget.thumbWidth / 2)) / effectiveTrackWidth).clamp(
            0.0,
            1.0,
          )
        : 0.0;
    var newValue = widget.min + (ratio * _range);

    if (widget.divisions != null && widget.divisions! > 0) {
      final step = _range / widget.divisions!;
      final stepsFromMin = ((newValue - widget.min) / step).round();
      newValue = (widget.min + (stepsFromMin * step)).clamp(
        widget.min,
        widget.max,
      );
    }

    return newValue;
  }

  void _updateValueFromPosition(double localDx, double trackWidth) {
    if (widget.onChanged == null || trackWidth <= 0) return;

    final newValue = _calculateValueFromPosition(localDx, trackWidth);
    _lastValue = newValue;
    widget.onChanged!(newValue);
  }

  void _startInteraction() {
    if (_hasActiveInteraction) return;
    _hasActiveInteraction = true;
    widget.onChangeStart?.call(widget.value);
  }

  void _endInteraction() {
    if (!_isDragging && !_hasActiveInteraction) return;
    _isDragging = false;
    _hasActiveInteraction = false;
    final endValue = _lastValue ?? widget.value;
    _lastValue = null;
    widget.onChangeEnd?.call(endValue);
  }

  double get _effectiveStep => widget.step ?? (_range / widget.divisions!);

  void _stepDown() {
    if (widget.onChanged == null) return;
    final newValue = (widget.value - _effectiveStep).clamp(
      widget.min,
      widget.max,
    );
    widget.onChangeStart?.call(widget.value);
    widget.onChanged!(newValue);
    widget.onChangeEnd?.call(newValue);
  }

  void _stepUp() {
    if (widget.onChanged == null) return;
    final newValue = (widget.value + _effectiveStep).clamp(
      widget.min,
      widget.max,
    );
    widget.onChangeStart?.call(widget.value);
    widget.onChanged!(newValue);
    widget.onChangeEnd?.call(newValue);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEnabled = widget.onChanged != null;

    final activeTrackColor =
        widget.activeColor ??
        (isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.38));
    final inactiveTrackColor =
        widget.inactiveColor ??
        (isEnabled
            ? colorScheme.secondaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.12));
    final handleColor =
        widget.thumbColor ??
        (isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.38));

    final showStepperButtons =
        widget.showSteppers &&
        widget.divisions != null &&
        widget.divisions! > 0;

    final sliderWidget = Row(
      children: [
        if (showStepperButtons) ...[
          ExpressiveIconButton(
            icon: const HugeIcon(icon: HugeIcons.strokeRoundedRemove01),
            size: ExpressiveIconButtonSize.small,
            designSystem: ExpressiveDesignSystem.material,
            onPressed: isEnabled && widget.value > widget.min
                ? _stepDown
                : null,
          ),
          const SizedBox(width: 8),
        ],
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final trackWidth = constraints.maxWidth;
              final effectiveTrackWidth = trackWidth - widget.thumbWidth;
              final thumbPosition =
                  widget.thumbWidth / 2 +
                  (_normalizedValue *
                      effectiveTrackWidth.clamp(0.0, double.infinity));
              const handleGap = 6.0;
              final handleLeft = (thumbPosition - (widget.thumbWidth / 2))
                  .clamp(
                    0.0,
                    (trackWidth - widget.thumbWidth).clamp(
                      0.0,
                      double.infinity,
                    ),
                  );
              final handleRight = handleLeft + widget.thumbWidth;
              final activeWidth = (handleLeft - handleGap).clamp(
                0.0,
                trackWidth,
              );
              final inactiveLeft = (handleRight + handleGap).clamp(
                0.0,
                trackWidth,
              );
              final inactiveWidth = (trackWidth - inactiveLeft).clamp(
                0.0,
                trackWidth,
              );
              final outerRadius = Radius.circular(widget.trackHeight / 2);
              const innerRadius = Radius.circular(2);

              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onHorizontalDragStart: isEnabled
                    ? (details) {
                        setState(() => _isDragging = true);
                        _startInteraction();
                        _updateValueFromPosition(
                          details.localPosition.dx,
                          trackWidth,
                        );
                      }
                    : null,
                onHorizontalDragUpdate: isEnabled
                    ? (details) {
                        _updateValueFromPosition(
                          details.localPosition.dx,
                          trackWidth,
                        );
                      }
                    : null,
                onHorizontalDragEnd: isEnabled
                    ? (_) => setState(_endInteraction)
                    : null,
                onHorizontalDragCancel: isEnabled
                    ? () => setState(_endInteraction)
                    : null,
                onTapDown: isEnabled
                    ? (details) {
                        _startInteraction();
                        _updateValueFromPosition(
                          details.localPosition.dx,
                          trackWidth,
                        );
                      }
                    : null,
                onTapUp: isEnabled ? (_) => _endInteraction() : null,
                child: SizedBox(
                  width: trackWidth,
                  height: widget.thumbHeight,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      if (activeWidth > 0)
                        Positioned(
                          left: 0,
                          width: activeWidth,
                          height: widget.trackHeight,
                          child: Container(
                            decoration: BoxDecoration(
                              color: activeTrackColor,
                              borderRadius: BorderRadius.horizontal(
                                left: outerRadius,
                                right: innerRadius,
                              ),
                            ),
                          ),
                        ),
                      if (inactiveWidth > 0)
                        Positioned(
                          left: inactiveLeft,
                          width: inactiveWidth,
                          height: widget.trackHeight,
                          child: Container(
                            decoration: BoxDecoration(
                              color: inactiveTrackColor,
                              borderRadius: BorderRadius.horizontal(
                                left: innerRadius,
                                right: outerRadius,
                              ),
                            ),
                            child:
                                _normalizedValue < 0.98 && inactiveWidth >= 10
                                ? Align(
                                    alignment: Alignment.centerRight,
                                    child: Padding(
                                      padding: const EdgeInsets.only(right: 6),
                                      child: Container(
                                        width: 4,
                                        height: 4,
                                        decoration: BoxDecoration(
                                          color: activeTrackColor,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                        ),
                      if (widget.divisions != null && widget.divisions! > 1)
                        Positioned.fill(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: widget.thumbWidth / 2 + 4,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(widget.divisions! + 1, (
                                index,
                              ) {
                                final dotRatio = index / widget.divisions!;
                                final isNearHandle =
                                    (dotRatio - _normalizedValue).abs() < 0.04;
                                if (isNearHandle) {
                                  return const SizedBox(width: 4, height: 4);
                                }
                                final isPassed =
                                    dotRatio <= _normalizedValue + 0.001;
                                return Container(
                                  width: 4,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: isPassed
                                        ? colorScheme.onPrimary.withValues(
                                            alpha: 0.75,
                                          )
                                        : activeTrackColor,
                                    shape: BoxShape.circle,
                                  ),
                                );
                              }),
                            ),
                          ),
                        ),
                      Positioned(
                        left: handleLeft,
                        child: AnimatedScale(
                          duration: ExpressiveMotion.durationShort,
                          curve: ExpressiveMotion.springBouncy,
                          scale: _isDragging ? 1.06 : 1.0,
                          child: Container(
                            width: widget.thumbWidth,
                            height: widget.thumbHeight,
                            decoration: BoxDecoration(
                              color: handleColor,
                              borderRadius: BorderRadius.circular(
                                widget.thumbWidth / 2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        if (showStepperButtons) ...[
          const SizedBox(width: 8),
          ExpressiveIconButton(
            icon: const HugeIcon(icon: HugeIcons.strokeRoundedAdd01),
            size: ExpressiveIconButtonSize.small,
            designSystem: ExpressiveDesignSystem.material,
            onPressed: isEnabled && widget.value < widget.max ? _stepUp : null,
          ),
        ],
      ],
    );

    if (widget.title == null && widget.subtitle == null) {
      return sliderWidget;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.title != null)
          Text(
            widget.title!,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
        if (widget.subtitle != null) ...[
          const SizedBox(height: 2),
          Text(
            widget.subtitle!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 12),
        sliderWidget,
      ],
    );
  }
}
