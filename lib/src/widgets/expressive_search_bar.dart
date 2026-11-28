import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Barra de búsqueda adaptativa que renderiza Material 3 Expressive o
/// Microsoft Fluent 2 según [designSystem].
class ExpressiveSearchBar extends StatelessWidget {
  const ExpressiveSearchBar({
    this.hintText = 'Buscar ajustes',
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.leading = const HugeIcon(icon: HugeIcons.strokeRoundedSearch01),
    this.trailing,
    this.height = 56,
    this.backgroundColor,
    this.foregroundColor,
    this.readOnly = false,
    this.autoFocus = false,
    this.margin = const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final Widget? leading;
  final Widget? trailing;
  final double height;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool readOnly;
  final bool autoFocus;
  final EdgeInsetsGeometry margin;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentSearchBar(
        hintText: hintText,
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        onTap: onTap,
        leading: leading,
        trailing: trailing,
        height: height,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        readOnly: readOnly,
        autoFocus: autoFocus,
        margin: margin,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveSearchBar(
        hintText: hintText,
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        onTap: onTap,
        leading: leading,
        trailing: trailing,
        height: height,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        readOnly: readOnly,
        autoFocus: autoFocus,
        margin: margin,
      ),
    };
  }
}
