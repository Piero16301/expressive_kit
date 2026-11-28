import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveButtonGroup].
class MaterialExpressiveButtonGroup<T> extends StatelessWidget {
  const MaterialExpressiveButtonGroup({
    required this.items,
    required this.selectedValue,
    required this.onSelected,
    this.height = 48,
    this.borderRadius,
    this.backgroundColor,
    this.selectedColor,
    this.isExpanded = true,
    super.key,
  });

  final List<ExpressiveButtonGroupItem<T>> items;
  final T selectedValue;
  final ValueChanged<T> onSelected;
  final double height;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Color? selectedColor;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final outerRadius = borderRadius != null
        ? borderRadius!.topLeft.x
        : height / 2;
    final innerRadius = height >= 40 ? 8.0 : 4.0;
    final unselectedBg = backgroundColor ?? colorScheme.secondaryContainer;
    final selectedBg = selectedColor ?? colorScheme.secondary;
    final unselectedFg = colorScheme.onSecondaryContainer;
    final selectedFg = colorScheme.onSecondary;
    final horizontalPadding = height >= 56 ? 24.0 : 16.0;
    final iconSize = height >= 56 ? 24.0 : 20.0;
    final count = items.length;
    final selectedIndex = items.indexWhere(
      (item) => item.value == selectedValue,
    );

    Widget buildSegment(int index) {
      final item = items[index];
      final isSelected = index == selectedIndex;

      final BorderRadius segmentRadius;
      if (isSelected || count <= 1) {
        segmentRadius = BorderRadius.circular(outerRadius);
      } else if (index == 0) {
        segmentRadius = BorderRadius.only(
          topLeft: Radius.circular(outerRadius),
          bottomLeft: Radius.circular(outerRadius),
          topRight: Radius.circular(innerRadius),
          bottomRight: Radius.circular(innerRadius),
        );
      } else if (index == count - 1) {
        segmentRadius = BorderRadius.only(
          topLeft: Radius.circular(innerRadius),
          bottomLeft: Radius.circular(innerRadius),
          topRight: Radius.circular(outerRadius),
          bottomRight: Radius.circular(outerRadius),
        );
      } else {
        segmentRadius = BorderRadius.circular(innerRadius);
      }

      final fg = isSelected ? selectedFg : unselectedFg;

      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onSelected(item.value),
        child: AnimatedContainer(
          duration: ExpressiveMotion.durationMedium,
          curve: ExpressiveMotion.springGentle,
          height: height,
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          decoration: BoxDecoration(
            color: isSelected ? selectedBg : unselectedBg,
            borderRadius: segmentRadius,
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (item.icon != null) ...[
                  IconTheme(
                    data: IconThemeData(color: fg, size: iconSize),
                    child: item.icon!,
                  ),
                  const SizedBox(width: 8),
                ],
                Flexible(
                  child: AnimatedDefaultTextStyle(
                    duration: ExpressiveMotion.durationShort,
                    curve: Curves.easeInOut,
                    style: (theme.textTheme.labelLarge ?? const TextStyle())
                        .copyWith(
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: fg,
                        ),
                    child: Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final children = <Widget>[];
    for (var i = 0; i < count; i++) {
      final segment = buildSegment(i);
      children.add(isExpanded ? Expanded(child: segment) : segment);
      if (i < count - 1) {
        children.add(const SizedBox(width: 2));
      }
    }

    return SizedBox(
      height: height,
      child: Row(
        mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
        children: children,
      ),
    );
  }
}
