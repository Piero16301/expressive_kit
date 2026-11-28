import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Destino de navegación para [ExpressiveNavigationBar].
class ExpressiveNavigationDestination {
  const ExpressiveNavigationDestination({
    required this.icon,
    required this.label,
    this.selectedIcon,
    this.badgeText,
    this.showBadgeDot = false,
  });

  final Widget icon;
  final Widget? selectedIcon;
  final String label;
  final String? badgeText;
  final bool showBadgeDot;
}

/// Barra de navegación inferior adaptativa que renderiza Material 3 Expressive o
/// Microsoft Fluent 2 según [designSystem].
class ExpressiveNavigationBar extends StatelessWidget {
  const ExpressiveNavigationBar({
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.backgroundColor,
    this.indicatorColor,
    this.height = 64,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : assert(
         selectedIndex >= 0 && selectedIndex < destinations.length,
         'selectedIndex must be between 0 and destinations.length - 1',
       );

  final List<ExpressiveNavigationDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final double height;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentNavigationBar(
        destinations: destinations,
        selectedIndex: selectedIndex,
        onDestinationSelected: onDestinationSelected,
        backgroundColor: backgroundColor,
        indicatorColor: indicatorColor,
        height: height,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveNavigationBar(
        destinations: destinations,
        selectedIndex: selectedIndex,
        onDestinationSelected: onDestinationSelected,
        backgroundColor: backgroundColor,
        indicatorColor: indicatorColor,
        height: height,
      ),
    };
  }
}
