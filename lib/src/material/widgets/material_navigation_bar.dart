import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveNavigationBar].
class MaterialExpressiveNavigationBar extends StatelessWidget {
  const MaterialExpressiveNavigationBar({
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.backgroundColor,
    this.indicatorColor,
    this.height = 64,
    super.key,
  });

  final List<ExpressiveNavigationDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bg = backgroundColor ?? colorScheme.surfaceContainer;
    final activeIndicator = indicatorColor ?? colorScheme.secondaryContainer;

    return Container(
      color: bg,
      child: SafeArea(
        top: false,
        child: Container(
          height: height,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: List.generate(destinations.length, (index) {
              final destination = destinations[index];
              final isSelected = index == selectedIndex;

              final targetIconColor = isSelected
                  ? colorScheme.onSecondaryContainer
                  : colorScheme.onSurfaceVariant;

              final baseIcon = destination.selectedIcon != null
                  ? AnimatedSwitcher(
                      duration: ExpressiveMotion.durationShort,
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      child: KeyedSubtree(
                        key: ValueKey(isSelected),
                        child: isSelected
                            ? destination.selectedIcon!
                            : destination.icon,
                      ),
                    )
                  : destination.icon;

              Widget iconWidget = TweenAnimationBuilder<Color?>(
                duration: ExpressiveMotion.durationShort,
                curve: Curves.easeOutCubic,
                tween: ColorTween(end: targetIconColor),
                builder: (context, animatedColor, child) {
                  return IconTheme(
                    data: IconThemeData(color: animatedColor, size: 24),
                    child: child!,
                  );
                },
                child: baseIcon,
              );

              if (destination.showBadgeDot || destination.badgeText != null) {
                iconWidget = Stack(
                  clipBehavior: Clip.none,
                  children: [
                    iconWidget,
                    Positioned(
                      top: -2,
                      right: -4,
                      child: destination.showBadgeDot
                          ? Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: colorScheme.error,
                                shape: BoxShape.circle,
                              ),
                            )
                          : Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.error,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                destination.badgeText!,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onError,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                    ),
                  ],
                );
              }

              return Expanded(
                child: ExpressivePressable(
                  onTap: () => onDestinationSelected(index),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 56,
                        height: 32,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedContainer(
                              duration: ExpressiveMotion.durationShort,
                              curve: Curves.easeOutCubic,
                              width: isSelected ? 56 : 0,
                              height: 32,
                              decoration: BoxDecoration(
                                color: activeIndicator.withValues(
                                  alpha: isSelected ? 1.0 : 0.0,
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            Center(child: iconWidget),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      AnimatedDefaultTextStyle(
                        duration: ExpressiveMotion.durationShort,
                        curve: Curves.easeOutCubic,
                        style:
                            theme.textTheme.labelMedium?.copyWith(
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isSelected
                                  ? colorScheme.secondary
                                  : colorScheme.onSurfaceVariant,
                            ) ??
                            const TextStyle(),
                        child: Text(
                          destination.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
