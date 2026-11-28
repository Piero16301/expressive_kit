import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveFabMenu].
class MaterialExpressiveFabMenu extends StatefulWidget {
  const MaterialExpressiveFabMenu({
    required this.items,
    required this.mainIcon,
    required this.closeIcon,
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
  State<MaterialExpressiveFabMenu> createState() =>
      _MaterialExpressiveFabMenuState();
}

class _MaterialExpressiveFabMenuState extends State<MaterialExpressiveFabMenu>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _expandAnimation;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: ExpressiveMotion.durationMedium,
      reverseDuration: ExpressiveMotion.durationShort,
    );

    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: ExpressiveMotion.springBouncy,
      reverseCurve: Curves.easeInCubic,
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
    final colorScheme = theme.colorScheme;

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
                _buildMenuItem(widget.items[i], i, colorScheme, theme),
                if (i < widget.items.length - 1) const SizedBox(height: 4),
              ],
              const SizedBox(height: 8),
            ],
            ExpressivePressable(
              onTap: _toggle,
              borderRadius: BorderRadius.circular(_isOpen ? 28 : 16),
              child: AnimatedContainer(
                duration: ExpressiveMotion.durationShort,
                curve: ExpressiveMotion.springGentle,
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: _isOpen
                      ? (widget.backgroundColor ?? colorScheme.primary)
                      : (widget.backgroundColor ??
                            colorScheme.primaryContainer),
                  borderRadius: BorderRadius.circular(_isOpen ? 28 : 16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: RotationTransition(
                    turns: Tween<double>(
                      begin: 0,
                      end: 0.25,
                    ).animate(_expandAnimation),
                    child: IconTheme(
                      data: IconThemeData(
                        color: _isOpen
                            ? (widget.foregroundColor ?? colorScheme.onPrimary)
                            : (widget.foregroundColor ??
                                  colorScheme.onPrimaryContainer),
                        size: _isOpen ? 20 : 24,
                      ),
                      child: _isOpen ? widget.closeIcon : widget.mainIcon,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMenuItem(
    ExpressiveFabMenuItem item,
    int index,
    ColorScheme colorScheme,
    ThemeData theme,
  ) {
    final bg = item.backgroundColor ?? colorScheme.primaryContainer;
    final fg = item.foregroundColor ?? colorScheme.onPrimaryContainer;

    return ScaleTransition(
      scale: _expandAnimation,
      child: FadeTransition(
        opacity: _expandAnimation,
        child: ExpressivePressable(
          onTap: () {
            _toggle();
            item.onTap();
          },
          borderRadius: BorderRadius.circular(28),
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.14),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconTheme(
                  data: IconThemeData(color: fg, size: 24),
                  child: item.icon,
                ),
                const SizedBox(width: 8),
                Text(
                  item.label,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: fg,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
