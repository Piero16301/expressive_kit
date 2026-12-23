import 'dart:math' as math;

import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:material_ui/material_ui.dart';

/// Barra de progreso lineal (ProgressBar) análoga de Microsoft Fluent 2 Web:
/// pista recta delgada con relleno de marca en modos determinado e
/// indeterminado.
class FluentLinearProgressIndicator extends StatefulWidget {
  const new({
    this.value,
    this.width,
    this.height = 4,
    this.strokeWidth = 4,
    this.color,
    this.backgroundColor,
    this.stopDotColor,
    this.wavelength = 22,
    this.amplitude = 2.0,
    this.borderRadius,
    super.key,
  });

  final double? value;
  final double? width;
  final double height;
  final double strokeWidth;
  final Color? color;
  final Color? backgroundColor;
  final Color? stopDotColor;
  final double wavelength;
  final double amplitude;
  final BorderRadius? borderRadius;

  @override
  State<FluentLinearProgressIndicator> createState() =>
      _FluentLinearProgressIndicatorState();
}

class _FluentLinearProgressIndicatorState
    extends State<FluentLinearProgressIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    if (widget.value == null) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant FluentLinearProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value == null && !_controller.isAnimating) {
      _controller.repeat();
    } else if (widget.value != null && _controller.isAnimating) {
      _controller.stop();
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
    final activeColor = widget.color ?? fluent.brandBackground;
    final trackColor = widget.backgroundColor ?? fluent.neutralStroke2;
    final barHeight = widget.strokeWidth == 8 ? 2.0 : widget.strokeWidth;
    final radius =
        widget.borderRadius ?? BorderRadius.circular(FluentTokens.radiusSmall);

    return Semantics(
      value: widget.value != null
          ? '${(widget.value!.clamp(0.0, 1.0) * 100).round()}%'
          : null,
      child: SizedBox(
        width: widget.width ?? double.infinity,
        height: math.max(barHeight, 4),
        child: Center(
          child: ClipRRect(
            borderRadius: radius,
            child: Container(
              height: barHeight,
              color: trackColor,
              child: widget.value != null
                  ? TweenAnimationBuilder<double>(
                      tween: Tween<double>(end: widget.value!.clamp(0.0, 1.0)),
                      duration: ExpressiveMotion.durationMedium,
                      curve: ExpressiveMotion.springGentle,
                      builder: (context, animatedValue, child) {
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: animatedValue,
                            child: child,
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: activeColor,
                          borderRadius: radius,
                        ),
                      ),
                    )
                  : AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return LayoutBuilder(
                          builder: (context, constraints) {
                            final w = constraints.maxWidth;
                            final t = _controller.value;
                            final segW = w * 0.35;
                            final left = -segW + (w + segW) * t;

                            return Stack(
                              children: [
                                Positioned(
                                  left: left,
                                  width: segW,
                                  top: 0,
                                  bottom: 0,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: activeColor,
                                      borderRadius: radius,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Indicador circular (Spinner) análogo de Microsoft Fluent 2 Web con anillo
/// limpio continuo en modos determinado e indeterminado.
class FluentCircularProgressIndicator extends StatefulWidget {
  const new({
    this.value,
    this.size = 36,
    this.strokeWidth = 3,
    this.color,
    this.backgroundColor,
    this.stopDotColor,
    this.waveCount = 8,
    this.amplitude = 1.8,
    super.key,
  });

  final double? value;
  final double size;
  final double strokeWidth;
  final Color? color;
  final Color? backgroundColor;
  final Color? stopDotColor;
  final int waveCount;
  final double amplitude;

  @override
  State<FluentCircularProgressIndicator> createState() =>
      _FluentCircularProgressIndicatorState();
}

class _FluentCircularProgressIndicatorState
    extends State<FluentCircularProgressIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    if (widget.value == null) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant FluentCircularProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value == null && !_controller.isAnimating) {
      _controller.repeat();
    } else if (widget.value != null && _controller.isAnimating) {
      _controller.stop();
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
    final activeColor = widget.color ?? fluent.brandBackground;
    final trackColor =
        widget.backgroundColor ?? fluent.brandBackground.withValues(alpha: 0.2);
    final effectiveStroke = widget.strokeWidth == 8 ? 3.5 : widget.strokeWidth;

    final targetValue = widget.value;

    return Semantics(
      value: targetValue != null
          ? '${(targetValue.clamp(0.0, 1.0) * 100).round()}%'
          : null,
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: targetValue == null
            ? AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(
                    painter: _FluentSpinnerPainter(
                      value: null,
                      rotation: _controller.value * 2 * math.pi,
                      activeColor: activeColor,
                      trackColor: trackColor,
                      strokeWidth: effectiveStroke,
                    ),
                  );
                },
              )
            : TweenAnimationBuilder<double>(
                tween: Tween<double>(end: targetValue.clamp(0.0, 1.0)),
                duration: ExpressiveMotion.durationMedium,
                curve: ExpressiveMotion.springGentle,
                builder: (context, animatedValue, child) {
                  return CustomPaint(
                    painter: _FluentSpinnerPainter(
                      value: animatedValue,
                      rotation: _controller.value * 2 * math.pi,
                      activeColor: activeColor,
                      trackColor: trackColor,
                      strokeWidth: effectiveStroke,
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class _FluentSpinnerPainter extends CustomPainter {
  new({
    required this.value,
    required this.rotation,
    required this.activeColor,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double? value;
  final double rotation;
  final Color activeColor;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    if (radius <= 0) return;

    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, trackPaint);

    if (value == null) {
      canvas.drawArc(
        rect,
        -math.pi / 2 + rotation,
        math.pi * 0.65,
        false,
        activePaint,
      );
    } else {
      final sweep = 2 * math.pi * value!.clamp(0.0, 1.0);
      if (sweep > 0) {
        canvas.drawArc(rect, -math.pi / 2, sweep, false, activePaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _FluentSpinnerPainter oldDelegate) => true;
}
