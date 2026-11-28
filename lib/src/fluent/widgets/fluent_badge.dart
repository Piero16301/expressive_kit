import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:material_ui/material_ui.dart';

/// Badge icónico análogo de Microsoft Fluent 2 Web con fondo suavemente teñido
/// y borde sutil.
class FluentBadge extends StatelessWidget {
  const FluentBadge({
    required this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.size = 36,
    this.iconSize = 18,
    super.key,
  });

  final Widget icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final fluent = FluentColors.of(context);
    final bg = backgroundColor ?? fluent.brandBackgroundTint;
    final fg = foregroundColor ?? fluent.brandForeground;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(FluentTokens.radiusLarge),
        border: Border.all(color: fg.withValues(alpha: 0.18), width: 1),
      ),
      child: Center(
        child: IconTheme(
          data: IconThemeData(color: fg, size: iconSize),
          child: icon,
        ),
      ),
    );
  }
}
