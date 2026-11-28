import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Tamaño para [ExpressiveFab].
enum ExpressiveFabSize {
  small(size: 40, iconSize: 24, borderRadius: 12),
  regular(size: 56, iconSize: 24, borderRadius: 16),
  large(size: 96, iconSize: 36, borderRadius: 28);

  const ExpressiveFabSize({
    required this.size,
    required this.iconSize,
    required this.borderRadius,
  });

  final double size;
  final double iconSize;
  final double borderRadius;
}

/// Floating Action Button adaptativo que renderiza Material 3 Expressive o
/// Microsoft Fluent 2 según [designSystem].
class ExpressiveFab extends StatelessWidget {
  const ExpressiveFab({
    required this.icon,
    this.onPressed,
    this.size = ExpressiveFabSize.regular,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 3,
    this.tooltip,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final ExpressiveFabSize size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final String? tooltip;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentFab(
        icon: icon,
        onPressed: onPressed,
        size: size,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: elevation,
        tooltip: tooltip,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveFab(
        icon: icon,
        onPressed: onPressed,
        size: size,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: elevation,
        tooltip: tooltip,
      ),
    };
  }
}

/// Extended Floating Action Button adaptativo que renderiza Material 3
/// Expressive o Microsoft Fluent 2 según [designSystem].
class ExpressiveExtendedFab extends StatelessWidget {
  const ExpressiveExtendedFab({
    required this.label,
    required this.icon,
    this.onPressed,
    this.height = 56,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 3,
    this.tooltip,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  final String label;
  final Widget icon;
  final VoidCallback? onPressed;
  final double height;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final String? tooltip;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentExtendedFab(
        label: label,
        icon: icon,
        onPressed: onPressed,
        height: height,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: elevation,
        tooltip: tooltip,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveExtendedFab(
        label: label,
        icon: icon,
        onPressed: onPressed,
        height: height,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: elevation,
        tooltip: tooltip,
      ),
    };
  }
}
