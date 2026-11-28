import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_icon_button.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:expressive_kit/src/widgets/expressive_icon_button.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Slider análogo de Microsoft Fluent 2 Web: pista delgada de 4px con
/// relleno de marca, pulgar circular de 20px con núcleo de marca y botones de
/// paso opcionales.
class FluentSlider extends StatefulWidget {
  const FluentSlider({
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
    this.trackHeight = 4.0,
    this.thumbWidth = 20.0,
    this.thumbHeight = 20.0,
    super.key,
  }) : assert(min <= max, 'min must be less than or equal to max'),
       assert(
         value >= min && value <= max,
         'value must be between min and max',
       ),
       assert(step == null || step > 0, 'step must be greater than 0'),
       assert(
         divisions != null || step == null,
         'step cannot be provided when divisions is null',
       );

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
  State<FluentSlider> createState() => _FluentSliderState();
}

class _FluentSliderState extends State<FluentSlider> {
  bool _isHovered = false;
  bool _isDragging = false;
  bool _hasActiveInteraction = false;
  double? _lastValue;

  double get _range => widget.max - widget.min;

  double get _normalizedValue {
    if (_range == 0) return 0;
    return ((widget.value - widget.min) / _range).clamp(0.0, 1.0);
  }

  double _calculateValueFromPosition(double localDx, double trackWidth) {
    final thumbDia = widget.thumbWidth;
    final effectiveTrackWidth = trackWidth - thumbDia;
    final ratio = effectiveTrackWidth > 0
        ? ((localDx - (thumbDia / 2)) / effectiveTrackWidth).clamp(0.0, 1.0)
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
    final fluent = FluentColors.of(context);
    final isEnabled = widget.onChanged != null;

    final activeTrackColor =
        widget.activeColor ??
        (isEnabled
            ? (_isDragging
                  ? fluent.brandBackgroundPressed
                  : _isHovered
                  ? fluent.brandBackgroundHover
                  : fluent.brandBackground)
            : fluent.neutralForegroundDisabled);
    final inactiveTrackColor =
        widget.inactiveColor ??
        (isEnabled
            ? fluent.neutralStrokeAccessible
            : fluent.neutralStrokeDisabled);
    final coreColor =
        widget.thumbColor ??
        (isEnabled
            ? (_isDragging
                  ? fluent.brandBackgroundPressed
                  : _isHovered
                  ? fluent.brandBackgroundHover
                  : fluent.brandBackground)
            : fluent.neutralForegroundDisabled);

    final effectiveTrackHeight = widget.trackHeight == 16.0
        ? 4.0
        : widget.trackHeight;
    final thumbDiameter = widget.thumbWidth == 4.0 ? 18.0 : widget.thumbWidth;
    final innerDiameter = (thumbDiameter - 6.0).clamp(4.0, thumbDiameter);
    final showStepperButtons =
        widget.showSteppers &&
        widget.divisions != null &&
        widget.divisions! > 0;

    final sliderRow = Row(
      children: [
        if (showStepperButtons) ...[
          FluentIconButton(
            icon: const HugeIcon(icon: HugeIcons.strokeRoundedRemove01),
            size: ExpressiveIconButtonSize.small,
            variant: ExpressiveIconButtonVariant.outlined,
            onPressed: isEnabled && widget.value > widget.min
                ? _stepDown
                : null,
          ),
          const SizedBox(width: 8),
        ],
        Expanded(
          child: MouseRegion(
            cursor: isEnabled
                ? SystemMouseCursors.click
                : SystemMouseCursors.basic,
            onEnter: isEnabled
                ? (_) => setState(() => _isHovered = true)
                : null,
            onExit: isEnabled
                ? (_) => setState(() => _isHovered = false)
                : null,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final trackWidth = constraints.maxWidth;
                final effectiveTrackWidth = (trackWidth - thumbDiameter).clamp(
                  0.0,
                  double.infinity,
                );
                final thumbLeft = _normalizedValue * effectiveTrackWidth;
                final activeWidth = (thumbLeft + (thumbDiameter / 2)).clamp(
                  0.0,
                  trackWidth,
                );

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
                    height: thumbDiameter < 18.0 ? 24.0 : thumbDiameter + 6,
                    child: Stack(
                      alignment: Alignment.centerLeft,
                      children: [
                        Center(
                          child: Container(
                            width: double.infinity,
                            height: effectiveTrackHeight,
                            decoration: BoxDecoration(
                              color: inactiveTrackColor,
                              borderRadius: BorderRadius.circular(
                                FluentTokens.radiusSmall,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Stack(
                              alignment: Alignment.centerLeft,
                              children: [
                                Container(
                                  width: activeWidth,
                                  height: effectiveTrackHeight,
                                  decoration: BoxDecoration(
                                    color: activeTrackColor,
                                    borderRadius: BorderRadius.circular(
                                      FluentTokens.radiusSmall,
                                    ),
                                  ),
                                ),
                                if (widget.divisions != null &&
                                    widget.divisions! > 1)
                                  Positioned.fill(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: thumbDiameter / 2,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: List.generate(
                                          widget.divisions! + 1,
                                          (index) =>
                                              index > 0 &&
                                                  index < widget.divisions!
                                              ? Container(
                                                  width: 1,
                                                  height: effectiveTrackHeight,
                                                  color:
                                                      fluent.neutralBackground1,
                                                )
                                              : const SizedBox.shrink(),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: thumbLeft,
                          child: Container(
                            width: thumbDiameter,
                            height: thumbDiameter,
                            decoration: BoxDecoration(
                              color: fluent.neutralBackground1,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isEnabled
                                    ? fluent.neutralStroke1
                                    : fluent.neutralStrokeDisabled,
                                width: 1,
                              ),
                            ),
                            child: Center(
                              child: AnimatedContainer(
                                duration: FluentTokens.durationUltraFast,
                                curve: ExpressiveMotion.springGentle,
                                width: innerDiameter,
                                height: innerDiameter,
                                decoration: BoxDecoration(
                                  color: coreColor,
                                  shape: BoxShape.circle,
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
        ),
        if (showStepperButtons) ...[
          const SizedBox(width: 8),
          FluentIconButton(
            icon: const HugeIcon(icon: HugeIcons.strokeRoundedAdd01),
            size: ExpressiveIconButtonSize.small,
            variant: ExpressiveIconButtonVariant.outlined,
            onPressed: isEnabled && widget.value < widget.max ? _stepUp : null,
          ),
        ],
      ],
    );

    if (widget.title == null && widget.subtitle == null) {
      return sliderRow;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.title != null)
          Text(
            widget.title!,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: fluent.neutralForeground1,
            ),
          ),
        if (widget.subtitle != null) ...[
          const SizedBox(height: 2),
          Text(
            widget.subtitle!,
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 12,
              color: fluent.neutralForeground2,
            ),
          ),
        ],
        const SizedBox(height: 8),
        sliderRow,
      ],
    );
  }
}
