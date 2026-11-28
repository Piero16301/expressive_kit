import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Formas para [ExpressiveIconButton].
enum ExpressiveIconButtonShape { circle, squircle, roundedRectangle }

/// Variantes visuales para [ExpressiveIconButton].
enum ExpressiveIconButtonVariant { standard, tonal, filled, outlined }

/// Tamaño para [ExpressiveIconButton].
enum ExpressiveIconButtonSize {
  small(diameter: 32, iconSize: 20),
  medium(diameter: 40, iconSize: 24),
  large(diameter: 56, iconSize: 24);

  const ExpressiveIconButtonSize({
    required this.diameter,
    required this.iconSize,
  });

  final double diameter;
  final double iconSize;
}

/// Botón de icono adaptativo que renderiza Material 3 Expressive o Microsoft
/// Fluent 2 según [designSystem].
class ExpressiveIconButton extends StatelessWidget {
  const ExpressiveIconButton({
    required this.icon,
    this.onPressed,
    this.shape = ExpressiveIconButtonShape.circle,
    this.variant = ExpressiveIconButtonVariant.standard,
    this.size = ExpressiveIconButtonSize.medium,
    this.backgroundColor,
    this.foregroundColor,
    this.tooltip,
    this.badgeText,
    this.showBadgeDot = false,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  const ExpressiveIconButton.circle({
    required this.icon,
    this.onPressed,
    this.variant = ExpressiveIconButtonVariant.standard,
    this.size = ExpressiveIconButtonSize.medium,
    this.backgroundColor,
    this.foregroundColor,
    this.tooltip,
    this.badgeText,
    this.showBadgeDot = false,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : shape = ExpressiveIconButtonShape.circle;

  const ExpressiveIconButton.squircle({
    required this.icon,
    this.onPressed,
    this.variant = ExpressiveIconButtonVariant.standard,
    this.size = ExpressiveIconButtonSize.medium,
    this.backgroundColor,
    this.foregroundColor,
    this.tooltip,
    this.badgeText,
    this.showBadgeDot = false,
    this.designSystem = ExpressiveDesignSystem.auto,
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
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentIconButton(
        icon: icon,
        onPressed: onPressed,
        shape: shape,
        variant: variant,
        size: size,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        tooltip: tooltip,
        badgeText: badgeText,
        showBadgeDot: showBadgeDot,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveIconButton(
        icon: icon,
        onPressed: onPressed,
        shape: shape,
        variant: variant,
        size: size,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        tooltip: tooltip,
        badgeText: badgeText,
        showBadgeDot: showBadgeDot,
      ),
    };
  }
}
