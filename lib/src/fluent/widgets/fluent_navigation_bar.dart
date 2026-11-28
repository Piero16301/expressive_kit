import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:expressive_kit/src/widgets/expressive_navigation_bar.dart';
import 'package:material_ui/material_ui.dart';

/// Barra de navegación análoga de Microsoft Fluent 2 Web con borde superior
/// `neutralStroke2`, resaltado hover de 4px e indicador inferior de marca.
class FluentNavigationBar extends StatelessWidget {
  const FluentNavigationBar({
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.backgroundColor,
    this.indicatorColor,
    this.height = 64,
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final bg = backgroundColor ?? fluent.neutralBackground2;
    final activeColor = indicatorColor ?? fluent.brandBackground;
    final effectiveHeight = height == 80 ? 64.0 : height;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: Border(top: BorderSide(color: fluent.neutralStroke2, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: effectiveHeight,
          child: Row(
            children: List.generate(destinations.length, (index) {
              final destination = destinations[index];
              final isSelected = index == selectedIndex;

              return Expanded(
                child: FluentPressable(
                  onTap: () => onDestinationSelected(index),
                  builder: (context, isHovered, isPressed) {
                    final itemBg = isPressed
                        ? fluent.subtleBackgroundPressed
                        : isHovered
                        ? fluent.subtleBackgroundHover
                        : Colors.transparent;

                    final fgColor = isSelected
                        ? activeColor
                        : fluent.neutralForeground2;

                    Widget iconWidget = IconTheme(
                      data: IconThemeData(color: fgColor, size: 20),
                      child: isSelected && destination.selectedIcon != null
                          ? destination.selectedIcon!
                          : destination.icon,
                    );

                    if (destination.showBadgeDot ||
                        destination.badgeText != null) {
                      iconWidget = Stack(
                        clipBehavior: Clip.none,
                        children: [
                          iconWidget,
                          Positioned(
                            top: -2,
                            right: -6,
                            child: destination.showBadgeDot
                                ? Container(
                                    width: 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: fluent.dangerBackground,
                                      shape: BoxShape.circle,
                                    ),
                                  )
                                : Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: fluent.dangerBackground,
                                      borderRadius: BorderRadius.circular(
                                        FluentTokens.radiusCircular,
                                      ),
                                    ),
                                    child: Text(
                                      destination.badgeText!,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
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

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 4,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: itemBg,
                          borderRadius: BorderRadius.circular(
                            FluentTokens.radiusMedium,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            iconWidget,
                            const SizedBox(height: 3),
                            Text(
                              destination.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontSize: 12,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: isSelected
                                    ? fluent.neutralForeground1
                                    : fluent.neutralForeground2,
                              ),
                            ),
                            const SizedBox(height: 3),
                            AnimatedContainer(
                              duration: ExpressiveMotion.durationShort,
                              curve: ExpressiveMotion.springBouncy,
                              width: isSelected ? 20 : 0,
                              height: 3,
                              decoration: BoxDecoration(
                                color: activeColor,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
