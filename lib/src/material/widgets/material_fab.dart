import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveFab].
class MaterialExpressiveFab extends StatelessWidget {
  const MaterialExpressiveFab({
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEnabled = onPressed != null;

    final bg =
        backgroundColor ??
        (isEnabled
            ? colorScheme.primaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.12));
    final fg =
        foregroundColor ??
        (isEnabled
            ? colorScheme.onPrimaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.38));

    final button = Material(
      color: Colors.transparent,
      child: Container(
        width: size.size,
        height: size.size,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(size.borderRadius),
          boxShadow: elevation > 0 && isEnabled
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: elevation * 2,
                    offset: Offset(0, elevation),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: IconTheme(
            data: IconThemeData(color: fg, size: size.iconSize),
            child: icon,
          ),
        ),
      ),
    );

    final interactive = ExpressivePressable(
      enabled: isEnabled,
      onTap: onPressed,
      child: button,
    );

    return tooltip != null
        ? Tooltip(message: tooltip, child: interactive)
        : interactive;
  }
}

/// Implementación Material 3 Expressive de [ExpressiveExtendedFab].
class MaterialExpressiveExtendedFab extends StatelessWidget {
  const MaterialExpressiveExtendedFab({
    required this.label,
    required this.icon,
    this.onPressed,
    this.height = 56,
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
    final colorScheme = theme.colorScheme;
    final isEnabled = onPressed != null;

    final bg =
        backgroundColor ??
        (isEnabled
            ? colorScheme.primaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.12));
    final fg =
        foregroundColor ??
        (isEnabled
            ? colorScheme.onPrimaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.38));

    final isMediumOrLarger = height >= 72;
    final effectiveRadius = isMediumOrLarger ? 20.0 : 16.0;
    final horizontalPadding = isMediumOrLarger ? 26.0 : 16.0;
    final iconSize = isMediumOrLarger ? 28.0 : 24.0;
    final gap = isMediumOrLarger ? 12.0 : 8.0;

    final button = Container(
      height: height,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(effectiveRadius),
        boxShadow: elevation > 0 && isEnabled
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: elevation * 2,
                  offset: Offset(0, elevation),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconTheme(
            data: IconThemeData(color: fg, size: iconSize),
            child: icon,
          ),
          SizedBox(width: gap),
          Text(
            label,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: fg,
            ),
          ),
        ],
      ),
    );

    final interactive = ExpressivePressable(
      enabled: isEnabled,
      onTap: onPressed,
      child: button,
    );

    return tooltip != null
        ? Tooltip(message: tooltip, child: interactive)
        : interactive;
  }
}
