import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de `ExpressiveBadge`.
class MaterialExpressiveBadge extends StatelessWidget {
  const MaterialExpressiveBadge({
    required this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.size = 40,
    this.iconSize = 20,
    super.key,
  });

  final Widget icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bg = backgroundColor ?? colorScheme.primaryContainer;
    final fg = foregroundColor ?? colorScheme.onPrimaryContainer;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Center(
        child: IconTheme(
          data: IconThemeData(color: fg, size: iconSize),
          child: icon,
        ),
      ),
    );
  }
}
