import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/widgets/expressive_button.dart';
import 'package:material_ui/material_ui.dart';

/// Botón análogo de Microsoft Fluent 2 Web con esquinas de 4px (`radiusMedium`),
/// estados hover/pressed nítidos y alturas estandarizadas de escritorio.
class FluentButton extends StatelessWidget {
  const FluentButton({
    required this.label,
    this.onPressed,
    this.variant = ExpressiveButtonVariant.filled,
    this.size = ExpressiveButtonSize.medium,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.isExpanded = false,
    this.borderRadius,
    this.backgroundColor,
    this.foregroundColor,
    super.key,
  });

  const FluentButton.filled({
    required this.label,
    this.onPressed,
    this.size = ExpressiveButtonSize.medium,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.isExpanded = false,
    this.borderRadius,
    this.backgroundColor,
    this.foregroundColor,
    super.key,
  }) : variant = ExpressiveButtonVariant.filled;

  const FluentButton.tonal({
    required this.label,
    this.onPressed,
    this.size = ExpressiveButtonSize.medium,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.isExpanded = false,
    this.borderRadius,
    this.backgroundColor,
    this.foregroundColor,
    super.key,
  }) : variant = ExpressiveButtonVariant.tonal;

  const FluentButton.outlined({
    required this.label,
    this.onPressed,
    this.size = ExpressiveButtonSize.medium,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.isExpanded = false,
    this.borderRadius,
    this.backgroundColor,
    this.foregroundColor,
    super.key,
  }) : variant = ExpressiveButtonVariant.outlined;

  const FluentButton.elevated({
    required this.label,
    this.onPressed,
    this.size = ExpressiveButtonSize.medium,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.isExpanded = false,
    this.borderRadius,
    this.backgroundColor,
    this.foregroundColor,
    super.key,
  }) : variant = ExpressiveButtonVariant.elevated;

  const FluentButton.text({
    required this.label,
    this.onPressed,
    this.size = ExpressiveButtonSize.medium,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.isExpanded = false,
    this.borderRadius,
    this.backgroundColor,
    this.foregroundColor,
    super.key,
  }) : variant = ExpressiveButtonVariant.text;

  final String label;
  final VoidCallback? onPressed;
  final ExpressiveButtonVariant variant;
  final ExpressiveButtonSize size;
  final Widget? icon;
  final Widget? trailingIcon;
  final bool isLoading;
  final bool isExpanded;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Color? foregroundColor;

  bool get _isEnabled => onPressed != null && !isLoading;

  (double height, double hPad, double iconSize, double fontSize)
  get _fluentMetrics => switch (size) {
    ExpressiveButtonSize.extraSmall => (24.0, 8.0, 16.0, 12.0),
    ExpressiveButtonSize.small => (24.0, 8.0, 16.0, 12.0),
    ExpressiveButtonSize.medium => (32.0, 12.0, 20.0, 14.0),
    ExpressiveButtonSize.large => (40.0, 16.0, 24.0, 16.0),
    ExpressiveButtonSize.extraLarge => (48.0, 20.0, 24.0, 16.0),
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final (height, hPad, iconSize, fontSize) = _fluentMetrics;
    final effectiveRadius =
        borderRadius ?? BorderRadius.circular(FluentTokens.radiusMedium);

    return FluentPressable(
      enabled: _isEnabled,
      onTap: onPressed,
      builder: (context, isHovered, isPressed) {
        final (bg, fg, borderColor, shadows) = _resolveVisuals(
          fluent: fluent,
          isHovered: isHovered,
          isPressed: isPressed,
        );

        final effectiveBg = backgroundColor ?? bg;
        final effectiveFg = foregroundColor ?? fg;

        final container = Container(
          height: height,
          padding: EdgeInsets.symmetric(horizontal: hPad),
          decoration: BoxDecoration(
            color: effectiveBg,
            borderRadius: effectiveRadius,
            border: borderColor != null
                ? Border.all(color: borderColor, width: 1)
                : null,
            boxShadow: shadows,
          ),
          child: Row(
            mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading) ...[
                SizedBox(
                  width: iconSize,
                  height: iconSize,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: effectiveFg,
                  ),
                ),
                const SizedBox(width: 6),
              ] else if (icon != null) ...[
                IconTheme(
                  data: IconThemeData(color: effectiveFg, size: iconSize),
                  child: icon!,
                ),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w600,
                    color: effectiveFg,
                  ),
                ),
              ),
              if (trailingIcon != null && !isLoading) ...[
                const SizedBox(width: 6),
                IconTheme(
                  data: IconThemeData(color: effectiveFg, size: iconSize),
                  child: trailingIcon!,
                ),
              ],
            ],
          ),
        );

        return isExpanded
            ? SizedBox(width: double.infinity, child: container)
            : container;
      },
    );
  }

  (Color bg, Color fg, Color? border, List<BoxShadow>? shadows)
  _resolveVisuals({
    required FluentColors fluent,
    required bool isHovered,
    required bool isPressed,
  }) {
    if (!_isEnabled) {
      return switch (variant) {
        ExpressiveButtonVariant.text => (
          Colors.transparent,
          fluent.neutralForegroundDisabled,
          null,
          null,
        ),
        _ => (
          fluent.neutralBackgroundDisabled,
          fluent.neutralForegroundDisabled,
          fluent.neutralStrokeDisabled,
          null,
        ),
      };
    }

    return switch (variant) {
      ExpressiveButtonVariant.filled => (
        isPressed
            ? fluent.brandBackgroundPressed
            : isHovered
            ? fluent.brandBackgroundHover
            : fluent.brandBackground,
        fluent.onBrand,
        null,
        null,
      ),
      ExpressiveButtonVariant.tonal => (
        isPressed
            ? fluent.neutralBackground1Pressed
            : isHovered
            ? fluent.neutralBackground1Hover
            : fluent.neutralBackground1,
        fluent.neutralForeground1,
        isHovered ? fluent.neutralStroke1Hover : fluent.neutralStroke1,
        null,
      ),
      ExpressiveButtonVariant.elevated => (
        isPressed
            ? fluent.neutralBackground1Pressed
            : isHovered
            ? fluent.neutralBackground1Hover
            : fluent.neutralBackground1,
        fluent.neutralForeground1,
        fluent.neutralStroke2,
        FluentTokens.shadow4(fluent.brightness),
      ),
      ExpressiveButtonVariant.outlined => (
        isPressed
            ? fluent.subtleBackgroundPressed
            : isHovered
            ? fluent.subtleBackgroundHover
            : Colors.transparent,
        fluent.neutralForeground1,
        isHovered ? fluent.neutralStroke1Hover : fluent.neutralStroke1,
        null,
      ),
      ExpressiveButtonVariant.text => (
        isPressed
            ? fluent.subtleBackgroundPressed
            : isHovered
            ? fluent.subtleBackgroundHover
            : Colors.transparent,
        fluent.neutralForeground2,
        null,
        null,
      ),
    };
  }
}
