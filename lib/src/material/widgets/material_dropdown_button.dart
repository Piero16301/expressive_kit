import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveDropdownButton].
class MaterialExpressiveDropdownButton<T> extends StatelessWidget {
  const MaterialExpressiveDropdownButton({required this.dropdown, super.key});

  final ExpressiveDropdownButton<T> dropdown;

  bool get _isInteractive => dropdown.enabled && dropdown.onChanged != null;

  ExpressiveDropdownItem<T>? _findSelectedItem() {
    if (dropdown.value == null) return null;
    for (final item in dropdown.items) {
      if (item.value == dropdown.value) return item;
    }
    return null;
  }

  Future<void> _showPickerModal(BuildContext context) async {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    await showExpressiveModalBottomSheet<void>(
      context: context,
      title: dropdown.modalTitle ?? dropdown.label,
      showDragHandle: dropdown.showDragHandle,
      maxHeightFraction: dropdown.maxHeightFraction,
      backgroundColor: dropdown.modalBackgroundColor,
      designSystem: ExpressiveDesignSystem.material,
      builder: dropdown.items.isEmpty
          ? (modalContext) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Text(
                dropdown.emptyText ?? dropdown.hintText ?? '',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            )
          : null,
      itemsBuilder: dropdown.items.isEmpty
          ? null
          : (modalContext) => dropdown.items.map((item) {
              final isSelected = dropdown.value == item.value;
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
                    ? (dropdown.selectedIcon ??
                          HugeIcon(
                            icon: HugeIcons.strokeRoundedCheckmarkCircle02,
                            color: colorScheme.primary,
                            strokeWidth: 2,
                          ))
                    : null,
                onTap: item.enabled
                    ? () {
                        dropdown.onChanged?.call(item.value);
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
    final effectiveIcon = selectedItem?.icon ?? dropdown.placeholderIcon;
    final subtitleText = selectedItem?.label ?? dropdown.hintText;
    final hasError =
        dropdown.errorText != null && dropdown.errorText!.isNotEmpty;

    Widget? leadingWidget;
    if (effectiveIcon != null) {
      leadingWidget = dropdown.showBadge
          ? ExpressiveBadge(
              icon: effectiveIcon,
              designSystem: ExpressiveDesignSystem.material,
              backgroundColor: _isInteractive
                  ? dropdown.badgeBackgroundColor
                  : colorScheme.onSurface.withValues(alpha: 0.08),
              foregroundColor: _isInteractive
                  ? dropdown.badgeForegroundColor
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
        dropdown.trailingIcon ??
        HugeIcon(
          icon: HugeIcons.strokeRoundedArrowRight01,
          size: 20,
          color: _isInteractive
              ? colorScheme.onSurfaceVariant
              : colorScheme.onSurface.withValues(alpha: 0.38),
        );

    final cardGroup = ExpressiveCardGroup(
      margin: dropdown.margin,
      backgroundColor: dropdown.backgroundColor,
      borderRadius: dropdown.borderRadius,
      designSystem: ExpressiveDesignSystem.material,
      children: [
        ExpressiveListTile(
          enabled: _isInteractive,
          leading: leadingWidget,
          title: Text(dropdown.label),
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
            dropdown.errorText!,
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
