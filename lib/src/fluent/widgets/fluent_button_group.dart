import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/widgets/expressive_button_group.dart';
import 'package:material_ui/material_ui.dart';

/// Grupo de botones segmentados análogo de Microsoft Fluent 2 Web con borde de
/// 4px, superficie neutral y acento inferior de marca en la opción activa.
class FluentButtonGroup<T> extends StatelessWidget {
  const FluentButtonGroup({
    required this.items,
    required this.selectedValue,
    required this.onSelected,
    this.height = 36,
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
    final fluent = FluentColors.of(context);
    final radius =
        borderRadius ?? BorderRadius.circular(FluentTokens.radiusMedium);
    final bg = backgroundColor ?? fluent.neutralBackground3;
    final activeBg = selectedColor ?? fluent.neutralBackground1;
    final itemRadius = BorderRadius.circular(FluentTokens.radiusSmall);
    final effectiveHeight = height == 48 ? 36.0 : height;

    return Container(
      height: effectiveHeight,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: radius,
        border: Border.all(color: fluent.neutralStroke2, width: 1),
      ),
      child: Row(
        mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
        children: items.map((item) {
          final isSelected = item.value == selectedValue;

          final segment = FluentPressable(
            onTap: () => onSelected(item.value),
            builder: (context, isHovered, isPressed) {
              final segmentBg = isSelected
                  ? activeBg
                  : isPressed
                  ? fluent.subtleBackgroundPressed
                  : isHovered
                  ? fluent.subtleBackgroundHover
                  : Colors.transparent;

              final fg = isSelected
                  ? fluent.neutralForeground1
                  : fluent.neutralForeground2;

              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: segmentBg,
                  borderRadius: itemRadius,
                  boxShadow: isSelected
                      ? FluentTokens.shadow2(fluent.brightness)
                      : null,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (item.icon != null) ...[
                            IconTheme(
                              data: IconThemeData(color: fg, size: 16),
                              child: item.icon!,
                            ),
                            const SizedBox(width: 6),
                          ],
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: fg,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isSelected)
                      Positioned(
                        bottom: 0,
                        left: 8,
                        right: 8,
                        child: Container(
                          height: 2,
                          decoration: BoxDecoration(
                            color: fluent.brandBackground,
                            borderRadius: BorderRadius.circular(1),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );

          return isExpanded ? Expanded(child: segment) : segment;
        }).toList(),
      ),
    );
  }
}
