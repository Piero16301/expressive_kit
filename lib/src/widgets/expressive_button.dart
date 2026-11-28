import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Variantes de estilo para [ExpressiveButton].
enum ExpressiveButtonVariant { filled, tonal, elevated, outlined, text }

/// Tamaños oficiales definidos en Material 3 Expressive.
enum ExpressiveButtonSize {
  extraSmall(
    height: 32,
    iconSize: 20,
    horizontalPadding: 12,
    fontSize: 14,
    gap: 4,
    pressedRadius: 8,
  ),
  small(
    height: 40,
    iconSize: 20,
    horizontalPadding: 16,
    fontSize: 14,
    gap: 8,
    pressedRadius: 8,
  ),
  medium(
    height: 56,
    iconSize: 24,
    horizontalPadding: 24,
    fontSize: 16,
    gap: 8,
    pressedRadius: 12,
  ),
  large(
    height: 96,
    iconSize: 32,
    horizontalPadding: 48,
    fontSize: 24,
    gap: 12,
    pressedRadius: 16,
  ),
  extraLarge(
    height: 136,
    iconSize: 40,
    horizontalPadding: 64,
    fontSize: 32,
    gap: 16,
    pressedRadius: 16,
  );

  const ExpressiveButtonSize({
    required this.height,
    required this.iconSize,
    required this.horizontalPadding,
    required this.fontSize,
    required this.gap,
    required this.pressedRadius,
  });

  final double height;
  final double iconSize;
  final double horizontalPadding;
  final double fontSize;
  final double gap;
  final double pressedRadius;
}

/// Botón adaptativo que renderiza Material 3 Expressive o Microsoft Fluent 2
/// según [designSystem].
class ExpressiveButton extends StatelessWidget {
  const ExpressiveButton({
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
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  const ExpressiveButton.filled({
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
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : variant = ExpressiveButtonVariant.filled;

  const ExpressiveButton.tonal({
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
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : variant = ExpressiveButtonVariant.tonal;

  const ExpressiveButton.outlined({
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
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : variant = ExpressiveButtonVariant.outlined;

  const ExpressiveButton.elevated({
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
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : variant = ExpressiveButtonVariant.elevated;

  const ExpressiveButton.text({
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
    this.designSystem = ExpressiveDesignSystem.auto,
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
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentButton(
        label: label,
        onPressed: onPressed,
        variant: variant,
        size: size,
        icon: icon,
        trailingIcon: trailingIcon,
        isLoading: isLoading,
        isExpanded: isExpanded,
        borderRadius: borderRadius,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveButton(
        label: label,
        onPressed: onPressed,
        variant: variant,
        size: size,
        icon: icon,
        trailingIcon: trailingIcon,
        isLoading: isLoading,
        isExpanded: isExpanded,
        borderRadius: borderRadius,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
      ),
    };
  }
}
