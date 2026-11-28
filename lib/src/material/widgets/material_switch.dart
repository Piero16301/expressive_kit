import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveSwitch].
class MaterialExpressiveSwitch extends StatefulWidget {
  const MaterialExpressiveSwitch({
    required this.value,
    required this.onChanged,
    this.activeThumbIcon,
    this.inactiveThumbIcon,
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.activeThumbColor,
    this.inactiveThumbColor,
    this.showIcons = true,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final Widget? activeThumbIcon;
  final Widget? inactiveThumbIcon;
  final Color? activeTrackColor;
  final Color? inactiveTrackColor;
  final Color? activeThumbColor;
  final Color? inactiveThumbColor;
  final bool showIcons;

  @override
  State<MaterialExpressiveSwitch> createState() =>
      _MaterialExpressiveSwitchState();
}

class _MaterialExpressiveSwitchState extends State<MaterialExpressiveSwitch>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _thumbPosition;
  bool _isPressed = false;

  static const double _trackWidth = 52;
  static const double _trackHeight = 32;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: ExpressiveMotion.durationMedium,
      value: widget.value ? 1.0 : 0.0,
    );

    _thumbPosition = CurvedAnimation(
      parent: _controller,
      curve: ExpressiveMotion.springBouncy,
      reverseCurve: Curves.easeOutCubic,
    );
  }

  @override
  void didUpdateWidget(MaterialExpressiveSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      if (widget.value) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.onChanged == null) return;
    widget.onChanged!(!widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isEnabled = widget.onChanged != null;

    final activeTrack = widget.activeTrackColor ?? colorScheme.primary;
    final inactiveTrack =
        widget.inactiveTrackColor ?? colorScheme.surfaceContainerHighest;

    final activeThumb = widget.activeThumbColor ?? colorScheme.onPrimary;
    final inactiveThumb = widget.inactiveThumbColor ?? colorScheme.outline;

    final thumbSize = _isPressed
        ? 28.0
        : (widget.value || widget.showIcons ? 24.0 : 16.0);
    final edgePadding = (_trackHeight - thumbSize) / 2;
    final maxOffset = _trackWidth - thumbSize - (edgePadding * 2);

    return MouseRegion(
      cursor: isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: isEnabled ? (_) => setState(() => _isPressed = true) : null,
        onTapUp: (_) {
          if (_isPressed) setState(() => _isPressed = false);
        },
        onTapCancel: () {
          if (_isPressed) setState(() => _isPressed = false);
        },
        onTap: isEnabled ? _handleTap : null,
        child: AnimatedBuilder(
          animation: _thumbPosition,
          builder: (context, child) {
            final progress = _thumbPosition.value.clamp(0.0, 1.0);
            final currentTrackColor = Color.lerp(
              inactiveTrack,
              activeTrack,
              progress,
            )!;
            final currentThumbColor = Color.lerp(
              inactiveThumb,
              activeThumb,
              progress,
            )!;

            final hasOutline = progress < 0.2;

            return Container(
              width: _trackWidth,
              height: _trackHeight,
              padding: EdgeInsets.symmetric(horizontal: edgePadding),
              decoration: BoxDecoration(
                color: isEnabled
                    ? currentTrackColor
                    : colorScheme.onSurface.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(_trackHeight / 2),
                border: hasOutline
                    ? Border.all(
                        color: isEnabled
                            ? colorScheme.outline
                            : colorScheme.onSurface.withValues(alpha: 0.12),
                        width: 2,
                      )
                    : null,
              ),
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  Transform.translate(
                    offset: Offset(progress * maxOffset, 0),
                    child: AnimatedContainer(
                      duration: ExpressiveMotion.durationShort,
                      curve: ExpressiveMotion.springGentle,
                      width: thumbSize,
                      height: thumbSize,
                      decoration: BoxDecoration(
                        color: isEnabled
                            ? currentThumbColor
                            : colorScheme.onSurface.withValues(alpha: 0.38),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: widget.showIcons
                            ? (progress > 0.5
                                  ? (widget.activeThumbIcon ??
                                        HugeIcon(
                                          icon: HugeIcons.strokeRoundedTick01,
                                          size: 16,
                                          color: colorScheme.onPrimaryContainer,
                                        ))
                                  : (widget.inactiveThumbIcon ??
                                        HugeIcon(
                                          icon: HugeIcons.strokeRoundedCancel01,
                                          size: 16,
                                          color: inactiveTrack,
                                        )))
                            : null,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
