import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveSplitButton].
class MaterialExpressiveSplitButton extends StatelessWidget {
  const MaterialExpressiveSplitButton({
    required this.label,
    required this.onPressed,
    required this.onTrailingPressed,
    required this.variant,
    required this.size,
    required this.leadingIcon,
    required this.trailingIcon,
    required this.borderRadius,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final VoidCallback? onTrailingPressed;
  final ExpressiveButtonVariant variant;
  final ExpressiveButtonSize size;
  final Widget? leadingIcon;
  final Widget trailingIcon;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEnabled = onPressed != null || onTrailingPressed != null;

    Color bg;
    Color fg;
    var border = BorderSide.none;
    double elevation = 0;

    switch (variant) {
      case ExpressiveButtonVariant.filled:
        bg = isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.12);
        fg = isEnabled
            ? colorScheme.onPrimary
            : colorScheme.onSurface.withValues(alpha: 0.38);
      case ExpressiveButtonVariant.tonal:
        bg = isEnabled
            ? colorScheme.secondaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.12);
        fg = isEnabled
            ? colorScheme.onSecondaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.38);
      case ExpressiveButtonVariant.elevated:
        bg = isEnabled
            ? colorScheme.surfaceContainerLow
            : colorScheme.onSurface.withValues(alpha: 0.12);
        fg = isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.38);
        elevation = isEnabled ? 1 : 0;
      case ExpressiveButtonVariant.outlined:
        bg = Colors.transparent;
        fg = isEnabled
            ? colorScheme.onSurfaceVariant
            : colorScheme.onSurface.withValues(alpha: 0.38);
        border = BorderSide(
          color: isEnabled
              ? colorScheme.outlineVariant
              : colorScheme.onSurface.withValues(alpha: 0.12),
        );
      case ExpressiveButtonVariant.text:
        bg = Colors.transparent;
        fg = isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.38);
    }

    final outerR = borderRadius != null
        ? borderRadius!.topLeft.x
        : size.height / 2;
    final innerR =
        (size == ExpressiveButtonSize.extraSmall ||
            size == ExpressiveButtonSize.small)
        ? 4.0
        : 8.0;

    final leadingRadius = BorderRadius.only(
      topLeft: Radius.circular(outerR),
      bottomLeft: Radius.circular(outerR),
      topRight: Radius.circular(innerR),
      bottomRight: Radius.circular(innerR),
    );
    final trailingRestRadius = BorderRadius.only(
      topLeft: Radius.circular(innerR),
      bottomLeft: Radius.circular(innerR),
      topRight: Radius.circular(outerR),
      bottomRight: Radius.circular(outerR),
    );
    final trailingWidth = switch (size) {
      ExpressiveButtonSize.extraSmall => 32.0,
      ExpressiveButtonSize.small => 48.0,
      _ => size.height,
    };
    final fontWeight =
        (size == ExpressiveButtonSize.large ||
            size == ExpressiveButtonSize.extraLarge)
        ? FontWeight.w400
        : FontWeight.w500;
    final boxShadow = elevation > 0
        ? [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ]
        : null;

    return Material(
      color: Colors.transparent,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExpressivePressable(
            enabled: onPressed != null,
            onTap: onPressed,
            borderRadius: leadingRadius,
            child: Container(
              height: size.height,
              padding: EdgeInsets.symmetric(horizontal: size.horizontalPadding),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: leadingRadius,
                border: border != BorderSide.none
                    ? Border.fromBorderSide(border)
                    : null,
                boxShadow: boxShadow,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (leadingIcon != null) ...[
                    IconTheme(
                      data: IconThemeData(color: fg, size: size.iconSize),
                      child: leadingIcon!,
                    ),
                    SizedBox(width: size.gap),
                  ],
                  Text(
                    label,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontSize: size.fontSize,
                      fontWeight: fontWeight,
                      color: fg,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 2),
          _SplitTrailingSegment(
            width: trailingWidth,
            height: size.height,
            restRadius: trailingRestRadius,
            pressedRadius: BorderRadius.circular(outerR),
            backgroundColor: bg,
            foregroundColor: fg,
            iconSize: size.iconSize,
            border: border,
            boxShadow: boxShadow,
            onTap: onTrailingPressed,
            trailingIcon: trailingIcon,
          ),
        ],
      ),
    );
  }
}

class _SplitTrailingSegment extends StatefulWidget {
  const _SplitTrailingSegment({
    required this.width,
    required this.height,
    required this.restRadius,
    required this.pressedRadius,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.iconSize,
    required this.border,
    required this.boxShadow,
    required this.onTap,
    required this.trailingIcon,
  });

  final double width;
  final double height;
  final BorderRadius restRadius;
  final BorderRadius pressedRadius;
  final Color backgroundColor;
  final Color foregroundColor;
  final double iconSize;
  final BorderSide border;
  final List<BoxShadow>? boxShadow;
  final VoidCallback? onTap;
  final Widget trailingIcon;

  @override
  State<_SplitTrailingSegment> createState() => _SplitTrailingSegmentState();
}

class _SplitTrailingSegmentState extends State<_SplitTrailingSegment> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final activeRadius = _isPressed ? widget.pressedRadius : widget.restRadius;
    return Listener(
      onPointerDown: widget.onTap != null
          ? (_) => setState(() => _isPressed = true)
          : null,
      onPointerUp: (_) {
        if (_isPressed) setState(() => _isPressed = false);
      },
      onPointerCancel: (_) {
        if (_isPressed) setState(() => _isPressed = false);
      },
      child: ExpressivePressable(
        enabled: widget.onTap != null,
        onTap: widget.onTap,
        borderRadius: activeRadius,
        child: AnimatedContainer(
          duration: ExpressiveMotion.durationShort,
          curve: ExpressiveMotion.springGentle,
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: activeRadius,
            border: widget.border != BorderSide.none
                ? Border.fromBorderSide(widget.border)
                : null,
            boxShadow: widget.boxShadow,
          ),
          child: Center(
            child: IconTheme(
              data: IconThemeData(
                color: widget.foregroundColor,
                size: widget.iconSize,
              ),
              child: widget.trailingIcon,
            ),
          ),
        ),
      ),
    );
  }
}
