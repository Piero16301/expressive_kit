import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/widgets/expressive_fab.dart';
import 'package:material_ui/material_ui.dart';

/// Botón flotante análogo de Microsoft Fluent 2 Web con esquinas de 8px
/// (`radiusLarge`), sombra `shadow16` y estados hover/pressed de marca.
class FluentFab extends StatelessWidget {
  const new({
    required this.icon,
    this.onPressed,
    this.size = ExpressiveFabSize.regular,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 3,
    this.tooltip,
    super.key,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final ExpressiveFabSize size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final String? tooltip;

  (double boxSize, double iconSize) get _metrics => switch (size) {
    ExpressiveFabSize.small => (40.0, 18.0),
    ExpressiveFabSize.regular => (48.0, 22.0),
    ExpressiveFabSize.large => (64.0, 28.0),
  };

  @override
  Widget build(BuildContext context) {
    final fluent = FluentColors.of(context);
    final isEnabled = onPressed != null;
    final (boxSize, iconSize) = _metrics;

    final widgetTree = FluentPressable(
      enabled: isEnabled,
      onTap: onPressed,
      builder: (context, isHovered, {required isPressed}) {
        final bg =
            backgroundColor ??
            (!isEnabled
                ? fluent.neutralBackgroundDisabled
                : isPressed
                ? fluent.brandBackgroundPressed
                : isHovered
                ? fluent.brandBackgroundHover
                : fluent.brandBackground);
        final fg =
            foregroundColor ??
            (isEnabled ? fluent.onBrand : fluent.neutralForegroundDisabled);

        return Container(
          width: boxSize,
          height: boxSize,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(FluentTokens.radiusLarge),
            boxShadow: elevation > 0 && isEnabled
                ? FluentTokens.shadow16(fluent.brightness)
                : null,
          ),
          child: Center(
            child: IconTheme(
              data: IconThemeData(color: fg, size: iconSize),
              child: icon,
            ),
          ),
        );
      },
    );

    return tooltip != null
        ? Tooltip(message: tooltip, child: widgetTree)
        : widgetTree;
  }
}

/// Extended Floating Action Button análogo de Microsoft Fluent 2 Web con
/// esquinas de 8px (`radiusLarge`), etiqueta SemiBold y sombra `shadow16`.
class FluentExtendedFab extends StatelessWidget {
  const new({
    required this.label,
    required this.icon,
    this.onPressed,
    this.height = 44,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation = 3,
    this.tooltip,
    super.key,
  });

  final String label;
  final Widget icon;
  final VoidCallback? onPressed;
  final double height;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double elevation;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final isEnabled = onPressed != null;
    final effectiveHeight = height == 56 ? 44.0 : height;

    final widgetTree = FluentPressable(
      enabled: isEnabled,
      onTap: onPressed,
      builder: (context, isHovered, {required isPressed}) {
        final bg =
            backgroundColor ??
            (!isEnabled
                ? fluent.neutralBackgroundDisabled
                : isPressed
                ? fluent.brandBackgroundPressed
                : isHovered
                ? fluent.brandBackgroundHover
                : fluent.brandBackground);
        final fg =
            foregroundColor ??
            (isEnabled ? fluent.onBrand : fluent.neutralForegroundDisabled);

        return Container(
          height: effectiveHeight,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(FluentTokens.radiusLarge),
            boxShadow: elevation > 0 && isEnabled
                ? FluentTokens.shadow16(fluent.brightness)
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconTheme(
                data: IconThemeData(color: fg, size: 20),
                child: icon,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: fg,
                ),
              ),
            ],
          ),
        );
      },
    );

    return tooltip != null
        ? Tooltip(message: tooltip, child: widgetTree)
        : widgetTree;
  }
}
