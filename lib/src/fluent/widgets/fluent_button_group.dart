import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/widgets/expressive_button_group.dart';
import 'package:material_ui/material_ui.dart';

/// Grupo de opciones análogo al Tablist horizontal de Microsoft Fluent 2 Web
/// (`Icon before` + texto, estilo `Subtle`, altura de 44px, fondo sutil en la
/// pestaña activa e indicador inferior de marca de 3px).
class FluentButtonGroup<T> extends StatelessWidget {
  const FluentButtonGroup({
    required this.items,
    required this.selectedValue,
    required this.onSelected,
    this.height = 44,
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
    final effectiveHeight = height == 48 ? 44.0 : height;

    return Container(
      height: effectiveHeight,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.transparent,
        borderRadius: radius,
      ),
      child: Row(
        mainAxisSize: isExpanded ? MainAxisSize.max : MainAxisSize.min,
        children: items.map((item) {
          final isSelected = item.value == selectedValue;

          final tab = FluentPressable(
            onTap: () => onSelected(item.value),
            builder: (context, isHovered, isPressed) {
              final iconColor = isSelected
                  ? fluent.brandForeground
                  : isHovered || isPressed
                  ? fluent.neutralForeground1
                  : fluent.neutralForeground2;

              final textColor = isSelected || isHovered || isPressed
                  ? fluent.neutralForeground1
                  : fluent.neutralForeground2;

              final indicatorColor = isSelected
                  ? (isPressed
                        ? fluent.brandBackgroundPressed
                        : isHovered
                        ? fluent.brandBackgroundHover
                        : fluent.brandBackground)
                  : isHovered || isPressed
                  ? fluent.neutralStroke1Hover
                  : Colors.transparent;

              final tabBg = isSelected
                  ? (selectedColor ??
                        (isPressed
                            ? fluent.subtleBackgroundPressed
                            : fluent.brightness == Brightness.dark
                            ? fluent.subtleBackgroundHover
                            : fluent.subtleBackgroundPressed))
                  : isPressed
                  ? fluent.subtleBackgroundPressed
                  : isHovered
                  ? fluent.subtleBackgroundHover
                  : Colors.transparent;

              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: tabBg,
                  borderRadius: BorderRadius.circular(
                    FluentTokens.radiusMedium,
                  ),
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
                              data: IconThemeData(color: iconColor, size: 20),
                              child: item.icon!,
                            ),
                            const SizedBox(width: 6),
                          ],
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Text(
                              item.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 14,
                                height: 20 / 14,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: textColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 12,
                      right: 12,
                      child: Container(
                        height: 3,
                        decoration: BoxDecoration(
                          color: indicatorColor,
                          borderRadius: BorderRadius.circular(
                            FluentTokens.radiusCircular,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );

          return isExpanded ? Expanded(child: tab) : tab;
        }).toList(),
      ),
    );
  }
}
