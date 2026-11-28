import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveCarousel].
class MaterialExpressiveCarousel extends StatelessWidget {
  const MaterialExpressiveCarousel({
    required this.items,
    this.itemExtent = 220,
    this.height = 180,
    this.spacing = 8,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.borderRadius,
    super.key,
  });

  final List<ExpressiveCarouselItem> items;
  final double itemExtent;
  final double height;
  final double spacing;
  final EdgeInsetsGeometry padding;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final effectiveRadius = borderRadius ?? BorderRadius.circular(28);

    return SizedBox(
      height: height,
      child: ListView.separated(
        padding: padding,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: spacing),
        itemBuilder: (context, index) {
          final item = items[index];

          final card = Container(
            width: itemExtent,
            decoration: BoxDecoration(borderRadius: effectiveRadius),
            clipBehavior: Clip.antiAlias,
            child: item.child,
          );

          if (item.onTap != null) {
            return ExpressivePressable(
              onTap: item.onTap,
              borderRadius: effectiveRadius,
              child: card,
            );
          }

          return card;
        },
      ),
    );
  }
}
