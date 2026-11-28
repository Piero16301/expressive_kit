import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/widgets/expressive_icon_button.dart';
import 'package:material_ui/material_ui.dart';

/// Botón de icono análogo de Microsoft Fluent 2 Web con estados hover/pressed,
/// borde sutil y soporte para badge o punto de notificación.
class FluentIconButton extends StatelessWidget {
  const FluentIconButton({
    required this.icon,
    this.onPressed,
    this.shape = ExpressiveIconButtonShape.roundedRectangle,
    this.variant = ExpressiveIconButtonVariant.standard,
    this.size = ExpressiveIconButtonSize.medium,
    this.backgroundColor,
    this.foregroundColor,
    this.tooltip,
    this.badgeText,
    this.showBadgeDot = false,
    super.key,
  });

  const FluentIconButton.circle({
    required this.icon,
    this.onPressed,
    this.variant = ExpressiveIconButtonVariant.standard,
    this.size = ExpressiveIconButtonSize.medium,
    this.backgroundColor,
    this.foregroundColor,
    this.tooltip,
    this.badgeText,
    this.showBadgeDot = false,
    super.key,
  }) : shape = ExpressiveIconButtonShape.circle;

  const FluentIconButton.squircle({
    required this.icon,
    this.onPressed,
    this.variant = ExpressiveIconButtonVariant.standard,
    this.size = ExpressiveIconButtonSize.medium,
    this.backgroundColor,
    this.foregroundColor,
    this.tooltip,
    this.badgeText,
    this.showBadgeDot = false,
    super.key,
  }) : shape = ExpressiveIconButtonShape.squircle;

  final Widget icon;
  final VoidCallback? onPressed;
  final ExpressiveIconButtonShape shape;
  final ExpressiveIconButtonVariant variant;
  final ExpressiveIconButtonSize size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final String? tooltip;
  final String? badgeText;
  final bool showBadgeDot;

  (double diameter, double iconSize) get _fluentMetrics => switch (size) {
    ExpressiveIconButtonSize.small => (28.0, 16.0),
    ExpressiveIconButtonSize.medium => (32.0, 18.0),
    ExpressiveIconButtonSize.large => (40.0, 22.0),
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final isEnabled = onPressed != null;
    final (diameter, iconSize) = _fluentMetrics;

    final BorderRadius? borderRadius = switch (shape) {
      ExpressiveIconButtonShape.circle => null,
      ExpressiveIconButtonShape.squircle => BorderRadius.circular(
        FluentTokens.radiusLarge,
      ),
      ExpressiveIconButtonShape.roundedRectangle => BorderRadius.circular(
        FluentTokens.radiusMedium,
      ),
    };

    Widget button = FluentPressable(
      enabled: isEnabled,
      onTap: onPressed,
      builder: (context, isHovered, isPressed) {
        final (bg, fg, borderColor) = _resolveVisuals(
          fluent: fluent,
          isEnabled: isEnabled,
          isHovered: isHovered,
          isPressed: isPressed,
        );

        return Container(
          width: diameter,
          height: diameter,
          decoration: BoxDecoration(
            color: backgroundColor ?? bg,
            shape: shape == ExpressiveIconButtonShape.circle
                ? BoxShape.circle
                : BoxShape.rectangle,
            borderRadius: borderRadius,
            border: borderColor != null
                ? Border.all(color: borderColor, width: 1)
                : null,
          ),
          child: Center(
            child: IconTheme(
              data: IconThemeData(color: foregroundColor ?? fg, size: iconSize),
              child: icon,
            ),
          ),
        );
      },
    );

    if (showBadgeDot || badgeText != null) {
      button = Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          Positioned(
            top: -2,
            right: -2,
            child: showBadgeDot
                ? Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: fluent.dangerBackground,
                      shape: BoxShape.circle,
                    ),
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: fluent.dangerBackground,
                      borderRadius: BorderRadius.circular(
                        FluentTokens.radiusCircular,
                      ),
                    ),
                    child: Text(
                      badgeText!,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: fluent.dangerForeground,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
          ),
        ],
      );
    }

    return tooltip != null ? Tooltip(message: tooltip, child: button) : button;
  }

  (Color bg, Color fg, Color? border) _resolveVisuals({
    required FluentColors fluent,
    required bool isEnabled,
    required bool isHovered,
    required bool isPressed,
  }) {
    if (!isEnabled) {
      return switch (variant) {
        ExpressiveIconButtonVariant.standard => (
          Colors.transparent,
          fluent.neutralForegroundDisabled,
          null,
        ),
        _ => (
          fluent.neutralBackgroundDisabled,
          fluent.neutralForegroundDisabled,
          fluent.neutralStrokeDisabled,
        ),
      };
    }

    return switch (variant) {
      ExpressiveIconButtonVariant.standard => (
        isPressed
            ? fluent.subtleBackgroundPressed
            : isHovered
            ? fluent.subtleBackgroundHover
            : Colors.transparent,
        fluent.neutralForeground2,
        null,
      ),
      ExpressiveIconButtonVariant.tonal => (
        isPressed
            ? fluent.neutralBackground1Pressed
            : isHovered
            ? fluent.neutralBackground1Hover
            : fluent.neutralBackground1,
        fluent.neutralForeground1,
        fluent.neutralStroke1,
      ),
      ExpressiveIconButtonVariant.filled => (
        isPressed
            ? fluent.brandBackgroundPressed
            : isHovered
            ? fluent.brandBackgroundHover
            : fluent.brandBackground,
        fluent.onBrand,
        null,
      ),
      ExpressiveIconButtonVariant.outlined => (
        isPressed
            ? fluent.subtleBackgroundPressed
            : isHovered
            ? fluent.subtleBackgroundHover
            : Colors.transparent,
        fluent.neutralForeground1,
        isHovered ? fluent.neutralStroke1Hover : fluent.neutralStroke1,
      ),
    };
  }
}
