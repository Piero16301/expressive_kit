import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:material_ui/material_ui.dart';

/// Botón de opción (Radio) análogo de Microsoft Fluent 2 Web:
/// indicador circular de `16×16` con borde de `1.5px`, punto interior de
/// `8×8`, estados `hover`/`pressed` instantáneos y etiqueta opcional.
class FluentRadioButton<T> extends StatelessWidget {
  const FluentRadioButton({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.label,
    this.subtitle,
    this.activeColor,
    this.inactiveColor,
    this.toggleable = false,
    this.isError = false,
    super.key,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final String? label;
  final String? subtitle;
  final Color? activeColor;
  final Color? inactiveColor;
  final bool toggleable;
  final bool isError;

  bool get _isSelected => value == groupValue;
  bool get _isEnabled => onChanged != null;

  void _handleTap() {
    if (!_isEnabled) return;
    if (_isSelected) {
      if (toggleable) {
        onChanged!(null);
      }
    } else {
      onChanged!(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);

    final indicator = FluentPressable(
      enabled: _isEnabled,
      onTap: _handleTap,
      builder: (context, isHovered, isPressed) {
        final Color ringColor;
        final Color dotColor;

        if (!_isEnabled) {
          ringColor = fluent.neutralStrokeDisabled;
          dotColor = fluent.neutralForegroundDisabled;
        } else if (isError) {
          ringColor = fluent.dangerBackground;
          dotColor = fluent.dangerBackground;
        } else if (_isSelected) {
          final base = activeColor ?? fluent.brandBackground;
          final effective = activeColor != null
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
              inactiveColor ??
              (isPressed
                  ? fluent.neutralForeground1
                  : isHovered
                  ? fluent.neutralForeground2
                  : fluent.neutralStrokeAccessible);
          dotColor = activeColor ?? fluent.brandBackground;
        }

        final radioCircle = Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: !_isEnabled && _isSelected
                ? fluent.neutralBackgroundDisabled
                : Colors.transparent,
            border: Border.all(color: ringColor, width: 1.5),
          ),
          child: Center(
            child: AnimatedScale(
              scale: _isSelected ? 1.0 : 0.0,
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

        if (label == null && subtitle == null) {
          return Padding(padding: const EdgeInsets.all(4), child: radioCircle);
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: subtitle != null
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(top: subtitle != null ? 2 : 0),
                child: radioCircle,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (label != null)
                      Text(
                        label!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 14,
                          color: _isEnabled
                              ? fluent.neutralForeground1
                              : fluent.neutralForegroundDisabled,
                        ),
                      ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 12,
                          color: _isEnabled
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
      checked: _isSelected,
      enabled: _isEnabled,
      label: label,
      child: indicator,
    );
  }
}
