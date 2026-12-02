import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:material_ui/material_ui.dart';

/// Interruptor análogo de Microsoft Fluent 2 Web: pista en cápsula de `40x20`,
/// borde `neutralStrokeAccessible` cuando está apagado y relleno sólido de
/// marca cuando está encendido.
class FluentSwitch extends StatefulWidget {
  const new({
    required this.value,
    required this.onChanged,
    this.activeThumbIcon,
    this.inactiveThumbIcon,
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.activeThumbColor,
    this.inactiveThumbColor,
    this.showIcons = false,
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
  State<FluentSwitch> createState() => _FluentSwitchState();
}

class _FluentSwitchState extends State<FluentSwitch>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _thumbPosition;

  static const double _trackWidth = 40;
  static const double _trackHeight = 20;
  static const double _thumbDiameter = 14;
  static const double _padding = 3;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: ExpressiveMotion.durationShort,
      value: widget.value ? 1.0 : 0.0,
    );
    _thumbPosition = CurvedAnimation(
      parent: _controller,
      curve: ExpressiveMotion.springGentle,
    );
  }

  @override
  void didUpdateWidget(FluentSwitch oldWidget) {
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

  @override
  Widget build(BuildContext context) {
    final fluent = FluentColors.of(context);
    final isEnabled = widget.onChanged != null;

    const maxOffset = _trackWidth - _thumbDiameter - (_padding * 2);

    return FluentPressable(
      enabled: isEnabled,
      onTap: isEnabled ? () => widget.onChanged!(!widget.value) : null,
      builder: (context, isHovered, {required isPressed}) {
        final activeTrack =
            widget.activeTrackColor ??
            (isPressed
                ? fluent.brandBackgroundPressed
                : isHovered
                ? fluent.brandBackgroundHover
                : fluent.brandBackground);
        final inactiveTrack =
            widget.inactiveTrackColor ?? activeTrack.withValues(alpha: 0);

        final activeThumb = widget.activeThumbColor ?? fluent.onBrand;
        final inactiveThumb =
            widget.inactiveThumbColor ?? fluent.neutralStrokeAccessible;
        final restBorderColor = isEnabled
            ? (isHovered
                  ? fluent.neutralForeground1
                  : fluent.neutralStrokeAccessible)
            : fluent.neutralStrokeDisabled;

        return AnimatedBuilder(
          animation: _thumbPosition,
          builder: (context, child) {
            final progress = _thumbPosition.value.clamp(0.0, 1.0);
            final trackColor = Color.lerp(
              inactiveTrack,
              activeTrack,
              progress,
            )!;
            final thumbColor = Color.lerp(
              inactiveThumb,
              activeThumb,
              progress,
            )!;
            final borderColor = Color.lerp(
              restBorderColor,
              restBorderColor.withValues(alpha: 0),
              progress,
            )!;

            final effectiveThumbSize = isHovered && isEnabled
                ? _thumbDiameter + 1.0
                : _thumbDiameter;

            return Container(
              width: _trackWidth,
              height: _trackHeight,
              padding: const EdgeInsets.all(_padding),
              decoration: BoxDecoration(
                color: isEnabled
                    ? trackColor
                    : (widget.value
                          ? fluent.neutralBackgroundDisabled
                          : Colors.transparent),
                borderRadius: BorderRadius.circular(_trackHeight / 2),
                border: borderColor.a > 0
                    ? Border.all(color: borderColor, width: 1)
                    : null,
              ),
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  Transform.translate(
                    offset: Offset(progress * maxOffset, 0),
                    child: Container(
                      width: effectiveThumbSize,
                      height: effectiveThumbSize,
                      decoration: BoxDecoration(
                        color: isEnabled
                            ? thumbColor
                            : fluent.neutralForegroundDisabled,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
