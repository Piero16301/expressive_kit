import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:expressive_kit/src/shared/radio_base.dart';
import 'package:material_ui/material_ui.dart';

/// Botón de opción (Radio) análogo de Microsoft Fluent 2 Web:
/// indicador circular de `16×16` con borde de `1.5px`, punto interior de
/// `8×8`, estados `hover`/`pressed` instantáneos y etiqueta opcional.
class FluentRadioButton<T> extends ExpressiveBaseRadioButton<T> {
  const FluentRadioButton({required super.radio, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);

    final indicator = FluentPressable(
      enabled: isEnabled,
      onTap: handleTap,
      builder: (context, isHovered, isPressed) {
        final Color ringColor;
        final Color dotColor;

        if (!isEnabled) {
          ringColor = fluent.neutralStrokeDisabled;
          dotColor = fluent.neutralForegroundDisabled;
        } else if (radio.isError) {
          ringColor = fluent.dangerBackground;
          dotColor = fluent.dangerBackground;
        } else if (isSelected) {
          final base = radio.activeColor ?? fluent.brandBackground;
          final effective = radio.activeColor != null
              ? base
              : isPressed
              ? fluent.brandBackgroundPressed
              : isHovered
              ? fluent.brandBackgroundHover
              : base;
          ringColor = effective;
          dotColor = effective;
        } else {
          ringColor =
              radio.inactiveColor ??
              (isPressed
                  ? fluent.neutralForeground1
                  : isHovered
                  ? fluent.neutralForeground2
                  : fluent.neutralStrokeAccessible);
          dotColor = radio.activeColor ?? fluent.brandBackground;
        }

        final radioCircle = Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: !isEnabled && isSelected
                ? fluent.neutralBackgroundDisabled
                : Colors.transparent,
            border: Border.all(color: ringColor, width: 1.5),
          ),
          child: Center(
            child: AnimatedScale(
              scale: isSelected ? 1.0 : 0.0,
              duration: ExpressiveMotion.durationShort,
              curve: ExpressiveMotion.springGentle,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dotColor,
                ),
              ),
            ),
          ),
        );

        if (radio.label == null && radio.subtitle == null) {
          return Padding(padding: const EdgeInsets.all(4), child: radioCircle);
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: radio.subtitle != null
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(top: radio.subtitle != null ? 2 : 0),
                child: radioCircle,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (radio.label != null)
                      Text(
                        radio.label!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 14,
                          color: isEnabled
                              ? fluent.neutralForeground1
                              : fluent.neutralForegroundDisabled,
                        ),
                      ),
                    if (radio.subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        radio.subtitle!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 12,
                          color: isEnabled
                              ? fluent.neutralForeground2
                              : fluent.neutralForegroundDisabled,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: isSelected,
      enabled: isEnabled,
      label: radio.label,
      child: indicator,
    );
  }
}
