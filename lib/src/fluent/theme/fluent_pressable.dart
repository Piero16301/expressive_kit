import 'package:material_ui/material_ui.dart';

/// Primitiva interactiva de Microsoft Fluent 2 que provee estados `hover` y
/// `pressed` precisos para escritorio y web, sin rebote elástico.
class FluentPressable extends StatefulWidget {
  const new({
    required this.builder,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.cursor,
    super.key,
  });

  final Widget Function(
    BuildContext context,
    bool isHovered, {
    required bool isPressed,
  })
  builder;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool enabled;
  final MouseCursor? cursor;

  @override
  State<FluentPressable> createState() => _FluentPressableState();
}

class _FluentPressableState extends State<FluentPressable> {
  bool _isHovered = false;
  bool _isPressed = false;

  bool get _isInteractive =>
      widget.enabled && (widget.onTap != null || widget.onLongPress != null);

  @override
  void didUpdateWidget(FluentPressable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isInteractive && (_isHovered || _isPressed)) {
      _isHovered = false;
      _isPressed = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor:
          widget.cursor ??
          (_isInteractive
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic),
      onEnter: _isInteractive ? (_) => setState(() => _isHovered = true) : null,
      onExit: _isInteractive
          ? (_) => setState(() {
              _isHovered = false;
              _isPressed = false;
            })
          : null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: _isInteractive
            ? (_) => setState(() => _isPressed = true)
            : null,
        onTapUp: _isInteractive
            ? (_) => setState(() => _isPressed = false)
            : null,
        onTapCancel: _isInteractive
            ? () => setState(() => _isPressed = false)
            : null,
        onTap: widget.enabled ? widget.onTap : null,
        onLongPress: widget.enabled ? widget.onLongPress : null,
        child: widget.builder(
          context,
          _isInteractive && _isHovered,
          isPressed: _isInteractive && _isPressed,
        ),
      ),
    );
  }
}
