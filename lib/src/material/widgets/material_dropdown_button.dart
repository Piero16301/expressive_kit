import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveDropdownButton].
class MaterialExpressiveDropdownButton<T> extends StatelessWidget {
  const MaterialExpressiveDropdownButton({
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
  });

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
    final colorScheme = theme.colorScheme;

    await showExpressiveModalBottomSheet<void>(
      context: context,
      title: modalTitle ?? label,
      showDragHandle: showDragHandle,
      maxHeightFraction: maxHeightFraction,
      backgroundColor: modalBackgroundColor,
      designSystem: ExpressiveDesignSystem.material,
      builder: items.isEmpty
          ? (modalContext) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Text(
                emptyText ?? hintText ?? '',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            )
          : null,
      itemsBuilder: items.isEmpty
          ? null
          : (modalContext) => items.map((item) {
              final isSelected = value == item.value;
              final itemIconColor = !item.enabled
                  ? colorScheme.onSurface.withValues(alpha: 0.38)
                  : isSelected
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant;

              return ListTile(
                enabled: item.enabled,
                leading: item.icon != null
                    ? IconTheme(
                        data: IconThemeData(color: itemIconColor, size: 24),
                        child: item.icon!,
                      )
                    : null,
                title: Text(
                  item.label,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: !item.enabled
                        ? colorScheme.onSurface.withValues(alpha: 0.38)
                        : isSelected
                        ? colorScheme.primary
                        : colorScheme.onSurface,
                  ),
                ),
                subtitle: item.subtitle != null
                    ? Text(
                        item.subtitle!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      )
                    : null,
                trailing: isSelected
                    ? (selectedIcon ??
                          HugeIcon(
                            icon: HugeIcons.strokeRoundedCheckmarkCircle02,
                            color: colorScheme.primary,
                            strokeWidth: 2,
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
    final colorScheme = theme.colorScheme;
    final selectedItem = _findSelectedItem();
    final effectiveIcon = selectedItem?.icon ?? placeholderIcon;
    final subtitleText = selectedItem?.label ?? hintText;
    final hasError = errorText != null && errorText!.isNotEmpty;

    Widget? leadingWidget;
    if (effectiveIcon != null) {
      leadingWidget = showBadge
          ? ExpressiveBadge(
              icon: effectiveIcon,
              designSystem: ExpressiveDesignSystem.material,
              backgroundColor: _isInteractive
                  ? badgeBackgroundColor
                  : colorScheme.onSurface.withValues(alpha: 0.08),
              foregroundColor: _isInteractive
                  ? badgeForegroundColor
                  : colorScheme.onSurface.withValues(alpha: 0.38),
            )
          : IconTheme(
              data: IconThemeData(
                color: _isInteractive
                    ? colorScheme.onSurfaceVariant
                    : colorScheme.onSurface.withValues(alpha: 0.38),
                size: 24,
              ),
              child: effectiveIcon,
            );
    }

    final effectiveTrailing =
        trailingIcon ??
        HugeIcon(
          icon: HugeIcons.strokeRoundedArrowRight01,
          size: 20,
          color: _isInteractive
              ? colorScheme.onSurfaceVariant
              : colorScheme.onSurface.withValues(alpha: 0.38),
        );

    final cardGroup = ExpressiveCardGroup(
      margin: margin,
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      designSystem: ExpressiveDesignSystem.material,
      children: [
        ExpressiveListTile(
          enabled: _isInteractive,
          leading: leadingWidget,
          title: Text(label),
          subtitle: subtitleText != null && subtitleText.isNotEmpty
              ? Text(subtitleText)
              : null,
          trailing: effectiveTrailing,
          designSystem: ExpressiveDesignSystem.material,
          onTap: _isInteractive ? () => _showPickerModal(context) : null,
        ),
      ],
    );

    if (!hasError) {
      return cardGroup;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        cardGroup,
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 6),
          child: Text(
            errorText!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.error,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
