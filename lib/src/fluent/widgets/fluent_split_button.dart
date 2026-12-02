import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/widgets/expressive_button.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Split Button análogo de Microsoft Fluent 2 Web con esquinas de 4px,
/// divisor vertical nítido y estados hover/pressed independientes.
class FluentSplitButton extends StatelessWidget {
  const new({
    required this.label,
    required this.onPressed,
    required this.onTrailingPressed,
    this.variant = ExpressiveButtonVariant.filled,
    this.size = ExpressiveButtonSize.medium,
    this.leadingIcon,
    this.trailingIcon = const HugeIcon(
      icon: HugeIcons.strokeRoundedArrowDown01,
    ),
    this.borderRadius,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final VoidCallback? onTrailingPressed;
  final ExpressiveButtonVariant variant;
  final ExpressiveButtonSize size;
  final Widget? leadingIcon;
  final Widget trailingIcon;
  final BorderRadius? borderRadius;

  (double height, double hPad, double iconSize, double fontSize)
  get _fluentMetrics => switch (size) {
    ExpressiveButtonSize.extraSmall => (24.0, 8.0, 14.0, 12.0),
    ExpressiveButtonSize.small => (28.0, 10.0, 16.0, 12.0),
    ExpressiveButtonSize.medium => (32.0, 12.0, 16.0, 14.0),
    ExpressiveButtonSize.large => (40.0, 16.0, 20.0, 14.0),
    ExpressiveButtonSize.extraLarge => (48.0, 20.0, 22.0, 16.0),
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final (height, hPad, iconSize, fontSize) = _fluentMetrics;
    final radius =
        borderRadius ?? BorderRadius.circular(FluentTokens.radiusMedium);
    final anyEnabled = onPressed != null || onTrailingPressed != null;

    final (
      baseBg,
      hoverBg,
      pressedBg,
      fg,
      borderColor,
      dividerColor,
    ) = switch (variant) {
      ExpressiveButtonVariant.filled => (
        fluent.brandBackground,
        fluent.brandBackgroundHover,
        fluent.brandBackgroundPressed,
        fluent.onBrand,
        null,
        fluent.onBrand.withValues(alpha: 0.28),
      ),
      ExpressiveButtonVariant.tonal || ExpressiveButtonVariant.elevated => (
        fluent.neutralBackground1,
        fluent.neutralBackground1Hover,
        fluent.neutralBackground1Pressed,
        fluent.neutralForeground1,
        fluent.neutralStroke1,
        fluent.neutralStroke1,
      ),
      ExpressiveButtonVariant.outlined => (
        Colors.transparent,
        fluent.subtleBackgroundHover,
        fluent.subtleBackgroundPressed,
        fluent.neutralForeground1,
        fluent.neutralStroke1,
        fluent.neutralStroke1,
      ),
      ExpressiveButtonVariant.text => (
        Colors.transparent,
        fluent.subtleBackgroundHover,
        fluent.subtleBackgroundPressed,
        fluent.neutralForeground2,
        null,
        fluent.neutralStroke2,
      ),
    };

    final effectiveBorder = anyEnabled
        ? borderColor
        : fluent.neutralStrokeDisabled;
    final effectiveDivider = anyEnabled
        ? dividerColor
        : fluent.neutralStrokeDisabled;

    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: variant == ExpressiveButtonVariant.elevated && anyEnabled
            ? FluentTokens.shadow4(fluent.brightness)
            : null,
      ),
      foregroundDecoration: effectiveBorder != null
          ? BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: effectiveBorder, width: 1),
            )
          : null,
      child: ClipRRect(
        borderRadius: radius,
        child: IntrinsicHeight(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FluentPressable(
                enabled: onPressed != null,
                onTap: onPressed,
                builder: (context, isHovered, {required isPressed}) {
                  final bg = onPressed == null
                      ? (variant == ExpressiveButtonVariant.text
                            ? Colors.transparent
                            : fluent.neutralBackgroundDisabled)
                      : isPressed
                      ? pressedBg
                      : isHovered
                      ? hoverBg
                      : baseBg;
                  final textFg = onPressed == null
                      ? fluent.neutralForegroundDisabled
                      : fg;

                  return Container(
                    color: bg,
                    padding: EdgeInsets.only(left: hPad, right: hPad * 0.8),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (leadingIcon != null) ...[
                          IconTheme(
                            data: IconThemeData(color: textFg, size: iconSize),
                            child: leadingIcon!,
                          ),
                          const SizedBox(width: 6),
                        ],
                        Text(
                          label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontSize: fontSize,
                            fontWeight: FontWeight.w600,
                            color: textFg,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              Container(width: 1, color: effectiveDivider),
              FluentPressable(
                enabled: onTrailingPressed != null,
                onTap: onTrailingPressed,
                builder: (context, isHovered, {required isPressed}) {
                  final bg = onTrailingPressed == null
                      ? (variant == ExpressiveButtonVariant.text
                            ? Colors.transparent
                            : fluent.neutralBackgroundDisabled)
                      : isPressed
                      ? pressedBg
                      : isHovered
                      ? hoverBg
                      : baseBg;
                  final iconFg = onTrailingPressed == null
                      ? fluent.neutralForegroundDisabled
                      : fg;

                  return Container(
                    color: bg,
                    padding: EdgeInsets.symmetric(horizontal: hPad * 0.65),
                    alignment: Alignment.center,
                    child: IconTheme(
                      data: IconThemeData(color: iconFg, size: iconSize),
                      child: trailingIcon,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
