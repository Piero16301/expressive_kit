import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/widgets/expressive_card_group.dart';
import 'package:material_ui/material_ui.dart';

/// Tarjeta individual análoga de Microsoft Fluent 2 Web con esquinas de 8px
/// (`radiusLarge`), borde sutil y sombra `shadow4` (elevada a `shadow8` al
/// pasar el cursor si es interactiva).
class FluentCard extends StatelessWidget {
  const FluentCard({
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
    final fluent = FluentColors.of(context);
    final isDark = fluent.brightness == Brightness.dark;
    final radius =
        borderRadius ?? BorderRadius.circular(FluentTokens.radiusMedium);
    final baseBg = backgroundColor ?? fluent.neutralBackground1;
    final restBorder = isDark ? fluent.neutralStroke2 : Colors.transparent;

    if (onTap == null) {
      return Container(
        margin: margin,
        decoration: BoxDecoration(
          color: baseBg,
          borderRadius: radius,
          border: Border.all(color: restBorder, width: 1),
          boxShadow: FluentTokens.shadow4(fluent.brightness),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(padding: padding, child: child),
      );
    }

    return Padding(
      padding: margin,
      child: FluentPressable(
        onTap: onTap,
        builder: (context, isHovered, isPressed) {
          final bg = isPressed
              ? fluent.neutralBackground1Pressed
              : isHovered
              ? fluent.neutralBackground1Hover
              : baseBg;

          return Container(
            decoration: BoxDecoration(
              color: bg,
              borderRadius: radius,
              border: Border.all(
                color: isHovered ? fluent.neutralStroke1Hover : restBorder,
                width: 1,
              ),
              boxShadow: isHovered && !isPressed
                  ? FluentTokens.shadow8(fluent.brightness)
                  : FluentTokens.shadow4(fluent.brightness),
            ),
            clipBehavior: Clip.antiAlias,
            child: Padding(padding: padding, child: child),
          );
        },
      ),
    );
  }
}

/// Grupo de tarjetas o lista segmentada de Microsoft Fluent 2 Web con esquinas
/// de 8px, borde sutil `neutralStroke2` y divisores horizontales de 1px.
class FluentCardGroup extends StatelessWidget {
  const FluentCardGroup({required this.card, super.key});

  final ExpressiveCardGroup card;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final radius =
        card.borderRadius ?? BorderRadius.circular(FluentTokens.radiusMedium);
    final bg = card.backgroundColor ?? fluent.neutralBackground1;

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
            color: fluent.neutralStroke2,
          ),
        );
      }
    }

    final container = Container(
      margin: card.margin,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: radius,
        border: Border.all(color: fluent.neutralStroke2, width: 1),
        boxShadow: FluentTokens.shadow2(fluent.brightness),
      ),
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
              const EdgeInsets.only(left: 20, top: 14, bottom: 8, right: 16),
          child: Text(
            card.title!,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: fluent.neutralForeground2,
            ),
          ),
        ),
        container,
      ],
    );
  }
}
