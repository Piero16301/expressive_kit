import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Barra superior (App Bar / Toolbar) adaptativa que renderiza Material 3
/// Expressive o Microsoft Fluent 2 según [designSystem].
class ExpressiveTopAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ExpressiveTopAppBar({
    required this.title,
    this.leading,
    this.actions,
    this.centerTitle = true,
    this.backgroundColor,
    this.elevation = 0,
    this.showBackButton = true,
    this.onBack,
    this.toolbarHeight,
    this.titleSpacing,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : isLarge = false,
       largeTitleText = null;

  const ExpressiveTopAppBar.large({
    required String titleText,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.elevation = 0,
    this.showBackButton = true,
    this.onBack,
    this.toolbarHeight,
    this.titleSpacing,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : isLarge = true,
       largeTitleText = titleText,
       title = null,
       centerTitle = false;

  final Widget? title;
  final String? largeTitleText;
  final Widget? leading;
  final List<Widget>? actions;
  final bool centerTitle;
  final Color? backgroundColor;
  final double elevation;
  final bool showBackButton;
  final VoidCallback? onBack;
  final bool isLarge;
  final double? toolbarHeight;
  final double? titleSpacing;
  final ExpressiveDesignSystem designSystem;

  @override
  Size get preferredSize =>
      Size.fromHeight(isLarge ? 136 : (toolbarHeight ?? 64));

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent =>
        isLarge
            ? FluentTopAppBar.large(
                titleText: largeTitleText ?? '',
                leading: leading,
                actions: actions,
                backgroundColor: backgroundColor,
                elevation: elevation,
                showBackButton: showBackButton,
                onBack: onBack,
                toolbarHeight: toolbarHeight,
                titleSpacing: titleSpacing,
              )
            : FluentTopAppBar(
                title: title,
                leading: leading,
                actions: actions,
                centerTitle: centerTitle,
                backgroundColor: backgroundColor,
                elevation: elevation,
                showBackButton: showBackButton,
                onBack: onBack,
                toolbarHeight: toolbarHeight,
                titleSpacing: titleSpacing,
              ),
      ExpressiveDesignSystem.material || ExpressiveDesignSystem.auto =>
        isLarge
            ? MaterialExpressiveTopAppBar.large(
                titleText: largeTitleText ?? '',
                leading: leading,
                actions: actions,
                backgroundColor: backgroundColor,
                elevation: elevation,
                showBackButton: showBackButton,
                onBack: onBack,
                toolbarHeight: toolbarHeight,
                titleSpacing: titleSpacing,
              )
            : MaterialExpressiveTopAppBar(
                title: title,
                leading: leading,
                actions: actions,
                centerTitle: centerTitle,
                backgroundColor: backgroundColor,
                elevation: elevation,
                showBackButton: showBackButton,
                onBack: onBack,
                toolbarHeight: toolbarHeight,
                titleSpacing: titleSpacing,
              ),
    };
  }
}
