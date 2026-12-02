import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:expressive_kit/src/widgets/expressive_fab_menu.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Menú flotante análogo de Microsoft Fluent 2 Web con esquinas de 8px,
/// flyout con borde `neutralStroke2` y sombra `shadow16`.
class FluentFabMenu extends StatefulWidget {
  const new({
    required this.items,
    this.mainIcon = const HugeIcon(icon: HugeIcons.strokeRoundedAdd01),
    this.closeIcon = const HugeIcon(icon: HugeIcons.strokeRoundedCancel01),
    this.backgroundColor,
    this.foregroundColor,
    this.overlayColor,
    super.key,
  });

  final List<ExpressiveFabMenuItem> items;
  final Widget mainIcon;
  final Widget closeIcon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? overlayColor;

  @override
  State<FluentFabMenu> createState() => _FluentFabMenuState();
}

class _FluentFabMenuState extends State<FluentFabMenu>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _expandAnimation;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: ExpressiveMotion.durationShort,
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: ExpressiveMotion.emphasized,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);

    return Stack(
      alignment: Alignment.bottomRight,
      clipBehavior: Clip.none,
      children: [
        if (_isOpen)
          Positioned.fill(
            child: GestureDetector(
              onTap: _toggle,
              behavior: HitTestBehavior.translucent,
              child: Container(
                color: widget.overlayColor ?? Colors.transparent,
              ),
            ),
          ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (_isOpen) ...[
              for (var i = 0; i < widget.items.length; i++) ...[
                _buildMenuItem(widget.items[i], fluent, theme),
                const SizedBox(height: 8),
              ],
            ],
            FluentPressable(
              onTap: _toggle,
              builder: (context, isHovered, {required isPressed}) {
                final bg =
                    widget.backgroundColor ??
                    (isPressed
                        ? fluent.brandBackgroundPressed
                        : isHovered
                        ? fluent.brandBackgroundHover
                        : fluent.brandBackground);
                return Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(
                      FluentTokens.radiusLarge,
                    ),
                    boxShadow: FluentTokens.shadow16(fluent.brightness),
                  ),
                  child: Center(
                    child: IconTheme(
                      data: IconThemeData(
                        color: widget.foregroundColor ?? fluent.onBrand,
                        size: 22,
                      ),
                      child: _isOpen ? widget.closeIcon : widget.mainIcon,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMenuItem(
    ExpressiveFabMenuItem item,
    FluentColors fluent,
    ThemeData theme,
  ) {
    return FadeTransition(
      opacity: _expandAnimation,
      child: FluentPressable(
        onTap: () {
          _toggle();
          item.onTap();
        },
        builder: (context, isHovered, {required isPressed}) {
          final bg = isPressed
              ? fluent.neutralBackground1Pressed
              : isHovered
              ? fluent.neutralBackground1Hover
              : (item.backgroundColor ?? fluent.neutralBackground1);
          final fg = item.foregroundColor ?? fluent.neutralForeground1;

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(FluentTokens.radiusLarge),
              border: Border.all(color: fluent.neutralStroke2, width: 1),
              boxShadow: FluentTokens.shadow16(fluent.brightness),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconTheme(
                  data: IconThemeData(color: fg, size: 18),
                  child: item.icon,
                ),
                const SizedBox(width: 8),
                Text(
                  item.label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: fg,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
