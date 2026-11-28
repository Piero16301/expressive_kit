import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Contenedor individual redondeado adaptativo que renderiza Material 3
/// Expressive o Microsoft Fluent 2 según [designSystem].
class ExpressiveCard extends StatelessWidget {
  const ExpressiveCard({
    required this.child,
    this.backgroundColor,
    this.borderRadius,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.symmetric(horizontal: 16),
    this.onTap,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  final Widget child;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final VoidCallback? onTap;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentCard(
        backgroundColor: backgroundColor,
        borderRadius: borderRadius,
        padding: padding,
        margin: margin,
        onTap: onTap,
        child: child,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveCard(
        backgroundColor: backgroundColor,
        borderRadius: borderRadius,
        padding: padding,
        margin: margin,
        onTap: onTap,
        child: child,
      ),
    };
  }
}

/// Grupo de tarjetas o lista segmentada adaptativa que renderiza Material 3
/// Expressive o Microsoft Fluent 2 según [designSystem].
class ExpressiveCardGroup extends StatelessWidget {
  const ExpressiveCardGroup({
    required this.children,
    this.title,
    this.backgroundColor,
    this.borderRadius,
    this.margin = const EdgeInsets.symmetric(horizontal: 16),
    this.titlePadding,
    this.showDividers = true,
    this.dividerIndent = 16,
    this.dividerEndIndent = 16,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  final List<Widget> children;
  final String? title;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry? titlePadding;
  final bool showDividers;
  final double dividerIndent;
  final double dividerEndIndent;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentCardGroup(
        title: title,
        backgroundColor: backgroundColor,
        borderRadius: borderRadius,
        margin: margin,
        titlePadding: titlePadding,
        showDividers: showDividers,
        dividerIndent: dividerIndent,
        dividerEndIndent: dividerEndIndent,
        children: children,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveCardGroup(
        title: title,
        backgroundColor: backgroundColor,
        borderRadius: borderRadius,
        margin: margin,
        titlePadding: titlePadding,
        showDividers: showDividers,
        dividerIndent: dividerIndent,
        dividerEndIndent: dividerEndIndent,
        children: children,
      ),
    };
  }
}
