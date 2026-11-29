import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_icon_button.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:expressive_kit/src/shared/slider_base.dart';
import 'package:expressive_kit/src/widgets/expressive_icon_button.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Slider análogo de Microsoft Fluent 2 Web: pista delgada de 4px con
/// relleno de marca, pulgar circular de 20px con núcleo de marca y botones de
/// paso opcionales.
class FluentSlider extends ExpressiveBaseSlider {
  const FluentSlider({required super.slider, super.key});

  @override
  State<FluentSlider> createState() => _FluentSliderState();
}

class _FluentSliderState extends ExpressiveBaseSliderState<FluentSlider> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final isEnabled = slider.onChanged != null;
    final title = slider.title;
    final subtitle = slider.subtitle;
    final divisions = slider.divisions;

    final activeTrackColor =
        slider.activeColor ??
        (isEnabled
            ? (isDragging
                  ? fluent.brandBackgroundPressed
                  : _isHovered
                  ? fluent.brandBackgroundHover
                  : fluent.brandBackground)
            : fluent.neutralForegroundDisabled);
    final inactiveTrackColor =
        slider.inactiveColor ??
        (isEnabled
            ? fluent.neutralStrokeAccessible
            : fluent.neutralStrokeDisabled);
    final coreColor =
        slider.thumbColor ??
        (isEnabled
            ? (isDragging
                  ? fluent.brandBackgroundPressed
                  : _isHovered
                  ? fluent.brandBackgroundHover
                  : fluent.brandBackground)
            : fluent.neutralForegroundDisabled);

    final effectiveTrackHeight = slider.trackHeight == 16.0
        ? 4.0
        : slider.trackHeight;
    final thumbDiameter = slider.thumbWidth == 4.0 ? 18.0 : slider.thumbWidth;
    final innerDiameter = (thumbDiameter - 6.0).clamp(4.0, thumbDiameter);
    final showStepperButtons =
        slider.showSteppers && divisions != null && divisions > 0;

    final sliderRow = Row(
      children: [
        if (showStepperButtons) ...[
          FluentIconButton(
            icon: const HugeIcon(icon: HugeIcons.strokeRoundedRemove01),
            size: ExpressiveIconButtonSize.small,
            variant: ExpressiveIconButtonVariant.outlined,
            onPressed: isEnabled && slider.value > slider.min ? stepDown : null,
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
                final thumbLeft = normalizedValue * effectiveTrackWidth;
                final activeWidth = (thumbLeft + (thumbDiameter / 2)).clamp(
                  0.0,
                  trackWidth,
                );

                return buildSliderGestureDetector(
                  isEnabled: isEnabled,
                  trackWidth: trackWidth,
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
                                if (divisions != null && divisions > 1)
                                  Positioned.fill(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: thumbDiameter / 2,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: List.generate(
                                          divisions + 1,
                                          (index) =>
                                              index > 0 && index < divisions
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
            onPressed: isEnabled && slider.value < slider.max ? stepUp : null,
          ),
        ],
      ],
    );

    if (title == null && subtitle == null) {
      return sliderRow;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null)
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: fluent.neutralForeground1,
            ),
          ),
        if (subtitle != null) ...[
          const SizedBox(height: 2),
          Text(
            subtitle,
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
