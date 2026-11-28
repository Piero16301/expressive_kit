import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Elemento de menú para [ExpressiveFabMenu].
class ExpressiveFabMenuItem {
  const ExpressiveFabMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.backgroundColor,
    this.foregroundColor,
  });

  final Widget icon;
  final String label;
  final VoidCallback onTap;
  final Color? backgroundColor;
  final Color? foregroundColor;
}

/// Menú flotante (FAB Menu / Speed Dial) adaptativo que renderiza Material 3
/// Expressive o Microsoft Fluent 2 según [designSystem].
class ExpressiveFabMenu extends StatelessWidget {
  const ExpressiveFabMenu({
    required this.items,
    this.mainIcon = const HugeIcon(icon: HugeIcons.strokeRoundedAdd01),
    this.closeIcon = const HugeIcon(icon: HugeIcons.strokeRoundedCancel01),
    this.backgroundColor,
    this.foregroundColor,
    this.overlayColor,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  final List<ExpressiveFabMenuItem> items;
  final Widget mainIcon;
  final Widget closeIcon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? overlayColor;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentFabMenu(
        items: items,
        mainIcon: mainIcon,
        closeIcon: closeIcon,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        overlayColor: overlayColor,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveFabMenu(
        items: items,
        mainIcon: mainIcon,
        closeIcon: closeIcon,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        overlayColor: overlayColor,
      ),
    };
  }
}
