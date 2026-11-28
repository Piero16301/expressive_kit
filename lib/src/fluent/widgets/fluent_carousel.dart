import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_icon_button.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:expressive_kit/src/widgets/expressive_carousel.dart';
import 'package:expressive_kit/src/widgets/expressive_icon_button.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Carrusel análogo de Microsoft Fluent 2 Web con tarjetas de esquinas de 4px
/// (`radiusMedium`), borde `neutralStroke2`, sombra `shadow4` y barra de
/// navegación inferior (`CarouselNavContainer` con botones Prev/Next y puntos
/// de paginación interactivos).
class FluentCarousel extends StatefulWidget {
  const FluentCarousel({
    required this.items,
    this.itemExtent = 220,
    this.height = 180,
    this.spacing = 12,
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
  State<FluentCarousel> createState() => _FluentCarouselState();
}

class _FluentCarouselState extends State<FluentCarousel> {
  final ScrollController _scrollController = ScrollController();
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  double get _stride => widget.itemExtent + widget.spacing;

  void _onScroll() {
    if (!_scrollController.hasClients || widget.items.isEmpty) return;
    final offset = _scrollController.offset;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final int nextIndex;
    if (maxScroll > 0 && offset >= maxScroll - 2) {
      nextIndex = widget.items.length - 1;
    } else {
      nextIndex = (offset / _stride).round().clamp(0, widget.items.length - 1);
    }
    if (nextIndex != _activeIndex) {
      setState(() => _activeIndex = nextIndex);
    }
  }

  Future<void> _animateToIndex(int index) async {
    if (!_scrollController.hasClients || widget.items.isEmpty) return;
    final clamped = index.clamp(0, widget.items.length - 1);
    final maxScroll = _scrollController.position.maxScrollExtent;
    final target = (clamped * _stride).clamp(0.0, maxScroll);
    setState(() => _activeIndex = clamped);
    await _scrollController.animateTo(
      target,
      duration: ExpressiveMotion.durationMedium,
      curve: ExpressiveMotion.emphasized,
    );
  }

  @override
  Widget build(BuildContext context) {
    final fluent = FluentColors.of(context);
    final effectiveRadius =
        widget.borderRadius ?? BorderRadius.circular(FluentTokens.radiusMedium);
    final itemCount = widget.items.length;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: widget.height,
          child: ListView.separated(
            controller: _scrollController,
            padding: widget.padding,
            scrollDirection: Axis.horizontal,
            physics: const ClampingScrollPhysics(),
            itemCount: itemCount,
            separatorBuilder: (_, _) => SizedBox(width: widget.spacing),
            itemBuilder: (context, index) {
              final item = widget.items[index];

              if (item.onTap == null) {
                return Container(
                  width: widget.itemExtent,
                  decoration: BoxDecoration(
                    borderRadius: effectiveRadius,
                    boxShadow: FluentTokens.shadow4(fluent.brightness),
                  ),
                  foregroundDecoration: BoxDecoration(
                    borderRadius: effectiveRadius,
                    border: Border.all(color: fluent.neutralStroke2, width: 1),
                  ),
                  child: ClipRRect(
                    borderRadius: effectiveRadius,
                    child: item.child,
                  ),
                );
              }

              return FluentPressable(
                onTap: item.onTap,
                builder: (context, isHovered, isPressed) => Container(
                  width: widget.itemExtent,
                  decoration: BoxDecoration(
                    borderRadius: effectiveRadius,
                    boxShadow: isHovered && !isPressed
                        ? FluentTokens.shadow8(fluent.brightness)
                        : FluentTokens.shadow4(fluent.brightness),
                  ),
                  foregroundDecoration: BoxDecoration(
                    borderRadius: effectiveRadius,
                    border: Border.all(
                      color: isHovered
                          ? fluent.neutralStroke1Hover
                          : fluent.neutralStroke2,
                      width: 1,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: effectiveRadius,
                    child: item.child,
                  ),
                ),
              );
            },
          ),
        ),
        if (itemCount > 1) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: fluent.neutralBackground1,
              borderRadius: BorderRadius.circular(FluentTokens.radiusCircular),
              border: Border.all(color: fluent.neutralStroke2, width: 1),
              boxShadow: FluentTokens.shadow2(fluent.brightness),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FluentIconButton(
                  icon: const HugeIcon(
                    icon: HugeIcons.strokeRoundedArrowLeft01,
                  ),
                  size: ExpressiveIconButtonSize.small,
                  variant: ExpressiveIconButtonVariant.standard,
                  shape: ExpressiveIconButtonShape.circle,
                  onPressed: _activeIndex > 0
                      ? () => _animateToIndex(_activeIndex - 1)
                      : null,
                ),
                const SizedBox(width: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(itemCount, (index) {
                    final isActive = index == _activeIndex;
                    return FluentPressable(
                      onTap: () => _animateToIndex(index),
                      builder: (context, isHovered, isPressed) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 3,
                            vertical: 6,
                          ),
                          child: AnimatedContainer(
                            duration: ExpressiveMotion.durationShort,
                            curve: ExpressiveMotion.springGentle,
                            width: isActive ? 16 : 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? fluent.brandBackground
                                  : isHovered
                                  ? fluent.neutralStrokeAccessible
                                  : fluent.neutralStrokeAccessible.withValues(
                                      alpha: 0.45,
                                    ),
                              borderRadius: BorderRadius.circular(
                                FluentTokens.radiusCircular,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),
                ),
                const SizedBox(width: 4),
                FluentIconButton(
                  icon: const HugeIcon(
                    icon: HugeIcons.strokeRoundedArrowRight01,
                  ),
                  size: ExpressiveIconButtonSize.small,
                  variant: ExpressiveIconButtonVariant.standard,
                  shape: ExpressiveIconButtonShape.circle,
                  onPressed: _activeIndex < itemCount - 1
                      ? () => _animateToIndex(_activeIndex + 1)
                      : null,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
