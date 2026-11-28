import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveButton].
class MaterialExpressiveButton extends StatefulWidget {
  const MaterialExpressiveButton({
    required this.label,
    required this.onPressed,
    required this.variant,
    required this.size,
    required this.icon,
    required this.trailingIcon,
    required this.isLoading,
    required this.isExpanded,
    required this.borderRadius,
    required this.backgroundColor,
    required this.foregroundColor,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final ExpressiveButtonVariant variant;
  final ExpressiveButtonSize size;
  final Widget? icon;
  final Widget? trailingIcon;
  final bool isLoading;
  final bool isExpanded;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  State<MaterialExpressiveButton> createState() =>
      _MaterialExpressiveButtonState();
}

class _MaterialExpressiveButtonState extends State<MaterialExpressiveButton> {
  bool _isPressed = false;
  bool _isHovered = false;

  bool get _isEnabled => widget.onPressed != null && !widget.isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    Color defaultBg;
    Color defaultFg;
    var border = BorderSide.none;
    double elevation = 0;

    switch (widget.variant) {
      case ExpressiveButtonVariant.filled:
        defaultBg = _isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.12);
        defaultFg = _isEnabled
            ? colorScheme.onPrimary
            : colorScheme.onSurface.withValues(alpha: 0.38);
      case ExpressiveButtonVariant.tonal:
        defaultBg = _isEnabled
            ? colorScheme.secondaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.12);
        defaultFg = _isEnabled
            ? colorScheme.onSecondaryContainer
            : colorScheme.onSurface.withValues(alpha: 0.38);
      case ExpressiveButtonVariant.elevated:
        defaultBg = _isEnabled
            ? colorScheme.surfaceContainerLow
            : colorScheme.onSurface.withValues(alpha: 0.12);
        defaultFg = _isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.38);
        elevation = _isEnabled ? 1 : 0;
      case ExpressiveButtonVariant.outlined:
        defaultBg = Colors.transparent;
        defaultFg = _isEnabled
            ? colorScheme.onSurfaceVariant
            : colorScheme.onSurface.withValues(alpha: 0.38);
        border = BorderSide(
          color: _isEnabled
              ? colorScheme.outlineVariant
              : colorScheme.onSurface.withValues(alpha: 0.12),
        );
      case ExpressiveButtonVariant.text:
        defaultBg = Colors.transparent;
        defaultFg = _isEnabled
            ? colorScheme.primary
            : colorScheme.onSurface.withValues(alpha: 0.38);
    }

    final effectiveBg = widget.backgroundColor ?? defaultBg;
    final effectiveFg = widget.foregroundColor ?? defaultFg;
    final effectiveRadius =
        widget.borderRadius ??
        BorderRadius.circular(
          _isPressed && _isEnabled
              ? widget.size.pressedRadius
              : widget.size.height / 2,
        );
    final stateLayerAlpha = !_isEnabled
        ? 0.0
        : _isPressed
        ? 0.10
        : _isHovered
        ? 0.08
        : 0.0;
    final fontWeight =
        (widget.size == ExpressiveButtonSize.large ||
            widget.size == ExpressiveButtonSize.extraLarge)
        ? FontWeight.w400
        : FontWeight.w500;

    final content = AnimatedContainer(
      duration: ExpressiveMotion.durationShort,
      curve: ExpressiveMotion.springGentle,
      height: widget.size.height,
      padding: EdgeInsets.symmetric(horizontal: widget.size.horizontalPadding),
      decoration: BoxDecoration(
        color: effectiveBg,
        borderRadius: effectiveRadius,
        border: border != BorderSide.none
            ? Border.fromBorderSide(border)
            : null,
        boxShadow: elevation > 0
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ]
            : null,
      ),
      foregroundDecoration: stateLayerAlpha > 0
          ? BoxDecoration(
              color: effectiveFg.withValues(alpha: stateLayerAlpha),
              borderRadius: effectiveRadius,
            )
          : null,
      child: Row(
        mainAxisSize: widget.isExpanded ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (widget.isLoading) ...[
            SizedBox(
              width: widget.size.iconSize,
              height: widget.size.iconSize,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: effectiveFg,
              ),
            ),
            SizedBox(width: widget.size.gap),
          ] else if (widget.icon != null) ...[
            IconTheme(
              data: IconThemeData(
                color: effectiveFg,
                size: widget.size.iconSize,
              ),
              child: widget.icon!,
            ),
            SizedBox(width: widget.size.gap),
          ],
          Flexible(
            child: Text(
              widget.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelLarge?.copyWith(
                fontSize: widget.size.fontSize,
                fontWeight: fontWeight,
                color: effectiveFg,
              ),
            ),
          ),
          if (widget.trailingIcon != null && !widget.isLoading) ...[
            SizedBox(width: widget.size.gap),
            IconTheme(
              data: IconThemeData(
                color: effectiveFg,
                size: widget.size.iconSize,
              ),
              child: widget.trailingIcon!,
            ),
          ],
        ],
      ),
    );

    return MouseRegion(
      onEnter: _isEnabled ? (_) => setState(() => _isHovered = true) : null,
      onExit: (_) {
        if (_isHovered) setState(() => _isHovered = false);
      },
      child: Listener(
        onPointerDown: _isEnabled
            ? (_) => setState(() => _isPressed = true)
            : null,
        onPointerUp: (_) {
          if (_isPressed) setState(() => _isPressed = false);
        },
        onPointerCancel: (_) {
          if (_isPressed) setState(() => _isPressed = false);
        },
        child: ExpressivePressable(
          enabled: _isEnabled,
          onTap: widget.onPressed,
          borderRadius: effectiveRadius,
          child: widget.isExpanded
              ? SizedBox(width: double.infinity, child: content)
              : content,
        ),
      ),
    );
  }
}
