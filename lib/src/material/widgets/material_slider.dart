import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/shared/slider_base.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveSlider].
class MaterialExpressiveSlider extends ExpressiveBaseSlider {
  const MaterialExpressiveSlider({required super.slider, super.key});

  @override
  State<MaterialExpressiveSlider> createState() =>
      _MaterialExpressiveSliderState();
}

class _MaterialExpressiveSliderState
    extends ExpressiveBaseSliderState<MaterialExpressiveSlider> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEnabled = slider.onChanged != null;
    final title = slider.title;
    final subtitle = slider.subtitle;
    final divisions = slider.divisions;

    final activeTrackColor =
        slider.activeColor ??
        (isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.38));
    final inactiveTrackColor =
        slider.inactiveColor ??
        (isEnabled
            ? colorScheme.secondaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.12));
    final handleColor =
        slider.thumbColor ??
        (isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.38));

    final showStepperButtons =
        slider.showSteppers && divisions != null && divisions > 0;

    final sliderWidget = Row(
      children: [
        if (showStepperButtons) ...[
          ExpressiveIconButton(
            icon: const HugeIcon(icon: HugeIcons.strokeRoundedRemove01),
            size: ExpressiveIconButtonSize.small,
            designSystem: ExpressiveDesignSystem.material,
            onPressed: isEnabled && slider.value > slider.min ? stepDown : null,
          ),
          const SizedBox(width: 8),
        ],
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final trackWidth = constraints.maxWidth;
              final effectiveTrackWidth = trackWidth - slider.thumbWidth;
              final thumbPosition =
                  slider.thumbWidth / 2 +
                  (normalizedValue *
                      effectiveTrackWidth.clamp(0.0, double.infinity));
              const handleGap = 6.0;
              final handleLeft = (thumbPosition - (slider.thumbWidth / 2))
                  .clamp(
                    0.0,
                    (trackWidth - slider.thumbWidth).clamp(
                      0.0,
                      double.infinity,
                    ),
                  );
              final handleRight = handleLeft + slider.thumbWidth;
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
              final outerRadius = Radius.circular(slider.trackHeight / 2);
              const innerRadius = Radius.circular(2);

              return buildSliderGestureDetector(
                isEnabled: isEnabled,
                trackWidth: trackWidth,
                child: SizedBox(
                  width: trackWidth,
                  height: slider.thumbHeight,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      if (activeWidth > 0)
                        Positioned(
                          left: 0,
                          width: activeWidth,
                          height: slider.trackHeight,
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
                          height: slider.trackHeight,
                          child: Container(
                            decoration: BoxDecoration(
                              color: inactiveTrackColor,
                              borderRadius: BorderRadius.horizontal(
                                left: innerRadius,
                                right: outerRadius,
                              ),
                            ),
                            child: normalizedValue < 0.98 && inactiveWidth >= 10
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
                      if (divisions != null && divisions > 1)
                        Positioned.fill(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: slider.thumbWidth / 2 + 4,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(divisions + 1, (index) {
                                final dotRatio = index / divisions;
                                final isNearHandle =
                                    (dotRatio - normalizedValue).abs() < 0.04;
                                if (isNearHandle) {
                                  return const SizedBox(width: 4, height: 4);
                                }
                                final isPassed =
                                    dotRatio <= normalizedValue + 0.001;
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
                          scale: isDragging ? 1.06 : 1.0,
                          child: Container(
                            width: slider.thumbWidth,
                            height: slider.thumbHeight,
                            decoration: BoxDecoration(
                              color: handleColor,
                              borderRadius: BorderRadius.circular(
                                slider.thumbWidth / 2,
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
            onPressed: isEnabled && slider.value < slider.max ? stepUp : null,
          ),
        ],
      ],
    );

    if (title == null && subtitle == null) {
      return sliderWidget;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null)
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
        if (subtitle != null) ...[
          const SizedBox(height: 2),
          Text(
            subtitle,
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
