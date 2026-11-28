import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Elemento para un grupo de botones [ExpressiveButtonGroup].
class ExpressiveButtonGroupItem<T> {
  const ExpressiveButtonGroupItem({
    required this.value,
    required this.label,
    this.icon,
  });

  final T value;
  final String label;
  final Widget? icon;
}

/// Grupo de botones conectados adaptativo que renderiza Material 3 Expressive o
/// Microsoft Fluent 2 según [designSystem].
class ExpressiveButtonGroup<T> extends StatelessWidget {
  const ExpressiveButtonGroup({
    required this.items,
    required this.selectedValue,
    required this.onSelected,
    this.height = 48,
    this.borderRadius,
    this.backgroundColor,
    this.selectedColor,
    this.isExpanded = true,
    this.designSystem = ExpressiveDesignSystem.auto,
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
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentButtonGroup<T>(
        items: items,
        selectedValue: selectedValue,
        onSelected: onSelected,
        height: height,
        borderRadius: borderRadius,
        backgroundColor: backgroundColor,
        selectedColor: selectedColor,
        isExpanded: isExpanded,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveButtonGroup<T>(
        items: items,
        selectedValue: selectedValue,
        onSelected: onSelected,
        height: height,
        borderRadius: borderRadius,
        backgroundColor: backgroundColor,
        selectedColor: selectedColor,
        isExpanded: isExpanded,
      ),
    };
  }
}
