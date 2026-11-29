import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de `ExpressiveCard`.
class MaterialExpressiveCard extends StatelessWidget {
  const MaterialExpressiveCard({
    required this.child,
    this.backgroundColor,
    this.borderRadius,
    this.padding = const EdgeInsets.all(16),
    this.margin = const EdgeInsets.symmetric(horizontal: 16),
    this.onTap,
    super.key,
  });

  final Widget child;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final radius = borderRadius ?? BorderRadius.circular(12);
    final bg = backgroundColor ?? colorScheme.surfaceContainerLow;

    final card = Container(
      margin: margin,
      decoration: BoxDecoration(color: bg, borderRadius: radius),
      clipBehavior: Clip.antiAlias,
      child: Padding(padding: padding, child: child),
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: card,
      );
    }

    return card;
  }
}

/// Implementación Material 3 Expressive de `ExpressiveCardGroup`.
class MaterialExpressiveCardGroup extends StatelessWidget {
  const MaterialExpressiveCardGroup({required this.card, super.key});

  final ExpressiveCardGroup card;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final radius = card.borderRadius ?? BorderRadius.circular(24);
    final bg = card.backgroundColor ?? colorScheme.surfaceContainerLow;

    final dividedChildren = <Widget>[];
    for (var i = 0; i < card.children.length; i++) {
      dividedChildren.add(card.children[i]);
      if (card.showDividers && i < card.children.length - 1) {
        dividedChildren.add(
          Divider(
            height: 1,
            thickness: 1,
            indent: card.dividerIndent,
            endIndent: card.dividerEndIndent,
            color: colorScheme.outlineVariant.withValues(alpha: 0.25),
          ),
        );
      }
    }

    final container = Container(
      margin: card.margin,
      decoration: BoxDecoration(color: bg, borderRadius: radius),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: dividedChildren,
      ),
    );

    if (card.title == null) {
      return container;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding:
              card.titlePadding ??
              const EdgeInsets.only(left: 24, top: 14, bottom: 8, right: 16),
          child: Text(
            card.title!,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: colorScheme.primary,
            ),
          ),
        ),
        container,
      ],
    );
  }
}
