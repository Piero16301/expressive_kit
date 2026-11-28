import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Elemento para [ExpressiveCarousel].
class ExpressiveCarouselItem {
  const ExpressiveCarouselItem({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;
}

/// Carrusel adaptativo que renderiza Material 3 Expressive o Microsoft Fluent 2
/// según [designSystem].
class ExpressiveCarousel extends StatelessWidget {
  const ExpressiveCarousel({
    required this.items,
    this.itemExtent = 220,
    this.height = 180,
    this.spacing = 8,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.borderRadius,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  final List<ExpressiveCarouselItem> items;
  final double itemExtent;
  final double height;
  final double spacing;
  final EdgeInsetsGeometry padding;
  final BorderRadius? borderRadius;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentCarousel(
        items: items,
        itemExtent: itemExtent,
        height: height,
        spacing: spacing,
        padding: padding,
        borderRadius: borderRadius,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveCarousel(
        items: items,
        itemExtent: itemExtent,
        height: height,
        spacing: spacing,
        padding: padding,
        borderRadius: borderRadius,
      ),
    };
  }
}
