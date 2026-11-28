import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveIconButton].
class MaterialExpressiveIconButton extends StatelessWidget {
  const MaterialExpressiveIconButton({
    required this.icon,
    this.onPressed,
    this.shape = ExpressiveIconButtonShape.circle,
    this.variant = ExpressiveIconButtonVariant.standard,
    this.size = ExpressiveIconButtonSize.medium,
    this.backgroundColor,
    this.foregroundColor,
    this.tooltip,
    this.badgeText,
    this.showBadgeDot = false,
    super.key,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final ExpressiveIconButtonShape shape;
  final ExpressiveIconButtonVariant variant;
  final ExpressiveIconButtonSize size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final String? tooltip;
  final String? badgeText;
  final bool showBadgeDot;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEnabled = onPressed != null;

    Color defaultBg;
    Color defaultFg;
    var border = BorderSide.none;

    switch (variant) {
      case ExpressiveIconButtonVariant.standard:
        defaultBg = Colors.transparent;
        defaultFg = isEnabled
            ? colorScheme.onSurfaceVariant
            : colorScheme.onSurface.withValues(alpha: 0.38);
      case ExpressiveIconButtonVariant.tonal:
        defaultBg = isEnabled
            ? colorScheme.secondaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.12);
        defaultFg = isEnabled
            ? colorScheme.onSecondaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.38);
      case ExpressiveIconButtonVariant.filled:
        defaultBg = isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.12);
        defaultFg = isEnabled
            ? colorScheme.onPrimary
            : colorScheme.onSurface.withValues(alpha: 0.38);
      case ExpressiveIconButtonVariant.outlined:
        defaultBg = Colors.transparent;
        defaultFg = isEnabled
            ? colorScheme.onSurfaceVariant
            : colorScheme.onSurface.withValues(alpha: 0.38);
        border = BorderSide(
          color: isEnabled
              ? colorScheme.outlineVariant
              : colorScheme.onSurface.withValues(alpha: 0.12),
        );
    }

    final bg = backgroundColor ?? defaultBg;
    final fg = foregroundColor ?? defaultFg;

    final OutlinedBorder restingShape;
    switch (shape) {
      case ExpressiveIconButtonShape.circle:
        restingShape = const CircleBorder();
      case ExpressiveIconButtonShape.squircle:
        restingShape = RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            size == ExpressiveIconButtonSize.large ? 16 : 12,
          ),
        );
      case ExpressiveIconButtonShape.roundedRectangle:
        restingShape = RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        );
    }

    final pressedShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(
        size == ExpressiveIconButtonSize.large ? 12 : 8,
      ),
    );

    Widget button = IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      iconSize: size.iconSize,
      style:
          IconButton.styleFrom(
            backgroundColor: bg,
            foregroundColor: fg,
            disabledBackgroundColor:
                variant == ExpressiveIconButtonVariant.filled ||
                    variant == ExpressiveIconButtonVariant.tonal
                ? colorScheme.onSurface.withValues(alpha: 0.12)
                : Colors.transparent,
            disabledForegroundColor: colorScheme.onSurface.withValues(
              alpha: 0.38,
            ),
            side: border != BorderSide.none ? border : null,
            minimumSize: Size.square(size.diameter),
            fixedSize: Size.square(size.diameter),
            maximumSize: Size.square(size.diameter),
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ).copyWith(
            shape: WidgetStateProperty.resolveWith<OutlinedBorder?>((states) {
              if (states.contains(WidgetState.pressed)) {
                return pressedShape;
              }
              return restingShape;
            }),
          ),
      icon: icon,
    );

    if (showBadgeDot || badgeText != null) {
      button = Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          Positioned(
            top: 2,
            right: 2,
            child: showBadgeDot
                ? Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: colorScheme.error,
                      shape: BoxShape.circle,
                    ),
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.error,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      badgeText!,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colorScheme.onError,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
          ),
        ],
      );
    }

    return button;
  }
}
