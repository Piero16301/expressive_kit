import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_badge.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_list_tile.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_modal_bottom_sheet.dart';
import 'package:expressive_kit/src/widgets/expressive_dropdown_button.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Selector desplegable análogo de Microsoft Fluent 2 Web con borde de 4px,
/// línea inferior de acento y menú de opciones con indicador lateral de marca.
class FluentDropdownButton<T> extends StatelessWidget {
  const FluentDropdownButton({
    required this.label,
    required this.items,
    required this.onChanged,
    this.value,
    this.hintText,
    this.modalTitle,
    this.emptyText,
    this.errorText,
    this.placeholderIcon,
    this.trailingIcon,
    this.selectedIcon,
    this.showBadge = true,
    this.showDragHandle = true,
    this.enabled = true,
    this.maxHeightFraction = 0.65,
    this.margin = EdgeInsets.zero,
    this.borderRadius,
    this.backgroundColor,
    this.modalBackgroundColor,
    this.badgeBackgroundColor,
    this.badgeForegroundColor,
    super.key,
  }) : assert(
         maxHeightFraction > 0 && maxHeightFraction <= 1,
         'maxHeightFraction must be between 0 (exclusive) and 1 (inclusive).',
       );

  final String label;
  final List<ExpressiveDropdownItem<T>> items;
  final ValueChanged<T>? onChanged;
  final T? value;
  final String? hintText;
  final String? modalTitle;
  final String? emptyText;
  final String? errorText;
  final Widget? placeholderIcon;
  final Widget? trailingIcon;
  final Widget? selectedIcon;
  final bool showBadge;
  final bool showDragHandle;
  final bool enabled;
  final double maxHeightFraction;
  final EdgeInsetsGeometry margin;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Color? modalBackgroundColor;
  final Color? badgeBackgroundColor;
  final Color? badgeForegroundColor;

  bool get _isInteractive => enabled && onChanged != null;

  ExpressiveDropdownItem<T>? _findSelectedItem() {
    if (value == null) return null;
    for (final item in items) {
      if (item.value == value) return item;
    }
    return null;
  }

  Future<void> _showPickerModal(BuildContext context) async {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);

    await showFluentModalBottomSheet<void>(
      context: context,
      title: modalTitle ?? label,
      showDragHandle: showDragHandle,
      maxHeightFraction: maxHeightFraction,
      backgroundColor: modalBackgroundColor,
      builder: items.isEmpty
          ? (modalContext) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Text(
                emptyText ?? hintText ?? '',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: fluent.neutralForeground2,
                ),
              ),
            )
          : null,
      itemsBuilder: items.isEmpty
          ? null
          : (modalContext) => items.map((item) {
              final isSelected = value == item.value;
              final itemIconColor = !item.enabled
                  ? fluent.neutralForegroundDisabled
                  : isSelected
                  ? fluent.brandForeground
                  : fluent.neutralForeground2;

              return FluentListTile(
                enabled: item.enabled,
                leading: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 3,
                      height: 20,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? fluent.brandBackground
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    if (item.icon != null) ...[
                      const SizedBox(width: 10),
                      IconTheme(
                        data: IconThemeData(color: itemIconColor, size: 20),
                        child: item.icon!,
                      ),
                    ],
                  ],
                ),
                title: Text(
                  item.label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: !item.enabled
                        ? fluent.neutralForegroundDisabled
                        : fluent.neutralForeground1,
                  ),
                ),
                subtitle: item.subtitle != null
                    ? Text(
                        item.subtitle!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: fluent.neutralForeground2,
                        ),
                      )
                    : null,
                trailing: isSelected
                    ? (selectedIcon ??
                          HugeIcon(
                            icon: HugeIcons.strokeRoundedTick01,
                            color: fluent.brandForeground,
                            size: 18,
                          ))
                    : null,
                onTap: item.enabled
                    ? () {
                        onChanged?.call(item.value);
                        Navigator.pop(modalContext);
                      }
                    : null,
              );
            }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final selectedItem = _findSelectedItem();
    final effectiveIcon = selectedItem?.icon ?? placeholderIcon;
    final subtitleText = selectedItem?.label ?? hintText;
    final hasError = errorText != null && errorText!.isNotEmpty;
    final radius =
        borderRadius ?? BorderRadius.circular(FluentTokens.radiusMedium);

    Widget? leadingWidget;
    if (effectiveIcon != null) {
      leadingWidget = showBadge
          ? FluentBadge(
              icon: effectiveIcon,
              backgroundColor: _isInteractive
                  ? badgeBackgroundColor
                  : fluent.neutralBackgroundDisabled,
              foregroundColor: _isInteractive
                  ? badgeForegroundColor
                  : fluent.neutralForegroundDisabled,
            )
          : IconTheme(
              data: IconThemeData(
                color: _isInteractive
                    ? fluent.neutralForeground2
                    : fluent.neutralForegroundDisabled,
                size: 20,
              ),
              child: effectiveIcon,
            );
    }

    final effectiveTrailing =
        trailingIcon ??
        HugeIcon(
          icon: HugeIcons.strokeRoundedArrowDown01,
          size: 18,
          color: _isInteractive
              ? fluent.neutralForeground2
              : fluent.neutralForegroundDisabled,
        );

    final trigger = FluentPressable(
      enabled: _isInteractive,
      onTap: _isInteractive ? () => _showPickerModal(context) : null,
      builder: (context, isHovered, isPressed) {
        final bg = !_isInteractive
            ? fluent.neutralBackgroundDisabled
            : isPressed
            ? fluent.neutralBackground1Pressed
            : isHovered
            ? fluent.neutralBackground1Hover
            : (backgroundColor ?? fluent.neutralBackground1);

        return Container(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: radius,
            border: Border.all(
              color: hasError
                  ? fluent.dangerBackground
                  : !_isInteractive
                  ? fluent.neutralStrokeDisabled
                  : isHovered
                  ? fluent.neutralStroke1Hover
                  : fluent.neutralStroke1,
              width: 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    if (leadingWidget != null) ...[
                      leadingWidget,
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            label,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: _isInteractive
                                  ? fluent.neutralForeground1
                                  : fluent.neutralForegroundDisabled,
                            ),
                          ),
                          if (subtitleText != null &&
                              subtitleText.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              subtitleText,
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 12,
                                color: _isInteractive
                                    ? fluent.neutralForeground2
                                    : fluent.neutralForegroundDisabled,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    effectiveTrailing,
                  ],
                ),
              ),
              Container(
                height: hasError ? 2 : 1,
                color: hasError
                    ? fluent.dangerBackground
                    : _isInteractive
                    ? fluent.neutralStrokeAccessible
                    : fluent.neutralStrokeDisabled,
              ),
            ],
          ),
        );
      },
    );

    return Padding(
      padding: margin,
      child: hasError
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                trigger,
                const SizedBox(height: 4),
                Text(
                  errorText!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    color: fluent.dangerBackground,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            )
          : trigger,
    );
  }
}
