import 'dart:math' as math;

import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de `ExpressiveLinearProgressIndicator`.
class MaterialExpressiveLinearProgressIndicator extends StatefulWidget {
  const new({
    this.value,
    this.width,
    this.height = 20,
    this.strokeWidth = 8,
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
  State<MaterialExpressiveLinearProgressIndicator> createState() =>
      _MaterialExpressiveLinearProgressIndicatorState();
}

class _MaterialExpressiveLinearProgressIndicatorState
    extends State<MaterialExpressiveLinearProgressIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1389),
    );
    if (widget.value == null) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(
    covariant MaterialExpressiveLinearProgressIndicator oldWidget,
  ) {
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
    final colorScheme = Theme.of(context).colorScheme;
    final activeColor = widget.color ?? colorScheme.primary;
    final trackColor = widget.backgroundColor ?? colorScheme.secondaryContainer;
    final stopColor = widget.stopDotColor ?? activeColor;

    final targetValue = widget.value;

    Widget indicator = SizedBox(
      width: widget.width ?? double.infinity,
      height: widget.height,
      child: targetValue == null
          ? AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: _LinearWavyPainter(
                    value: null,
                    animationValue: _controller.value,
                    activeColor: activeColor,
                    trackColor: trackColor,
                    stopDotColor: stopColor,
                    strokeWidth: widget.strokeWidth,
                    wavelength: widget.wavelength,
                    amplitude: widget.amplitude,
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
                  painter: _LinearWavyPainter(
                    value: animatedValue,
                    animationValue: _controller.value,
                    activeColor: activeColor,
                    trackColor: trackColor,
                    stopDotColor: stopColor,
                    strokeWidth: widget.strokeWidth,
                    wavelength: widget.wavelength,
                    amplitude: widget.amplitude,
                  ),
                );
              },
            ),
    );

    if (widget.borderRadius != null) {
      indicator = ClipRRect(
        borderRadius: widget.borderRadius!,
        child: indicator,
      );
    }

    return Semantics(
      value: widget.value != null
          ? '${(widget.value!.clamp(0.0, 1.0) * 100).round()}%'
          : null,
      child: indicator,
    );
  }
}

class _LinearWavyPainter extends CustomPainter {
  new({
    required this.value,
    required this.animationValue,
    required this.activeColor,
    required this.trackColor,
    required this.stopDotColor,
    required this.strokeWidth,
    required this.wavelength,
    required this.amplitude,
  });

  final double? value;
  final double animationValue;
  final Color activeColor;
  final Color trackColor;
  final Color stopDotColor;
  final double strokeWidth;
  final double wavelength;
  final double amplitude;

  static const double visibleGap = 8;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= strokeWidth * 2) return;

    final y0 = size.height / 2;
    final rStop = strokeWidth / 2;
    final xMin = rStop;
    final xMax = size.width - rStop;
    final centerOffset = strokeWidth + visibleGap;

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final stopDotPaint = Paint()
      ..color = stopDotColor
      ..style = PaintingStyle.fill;

    if (value == null) {
      final t = animationValue;
      final center = size.width * (-0.12 + 1.24 * t);
      final segLen =
          size.width * (0.12 + 0.30 * (0.5 - 0.5 * math.cos(2 * math.pi * t)));
      final x1 = center - segLen / 2;
      final x2 = center + segLen / 2;

      if (x1 - centerOffset > xMin) {
        canvas.drawLine(
          Offset(xMin, y0),
          Offset(math.max(xMin, x1 - centerOffset), y0),
          trackPaint,
        );
      }
      if (x2 + centerOffset < xMax) {
        canvas.drawLine(
          Offset(math.min(xMax, x2 + centerOffset), y0),
          Offset(xMax, y0),
          trackPaint,
        );
      }
      if (x2 <= xMin || x1 >= xMax) {
        canvas.drawLine(Offset(xMin, y0), Offset(xMax, y0), trackPaint);
      }

      final activeStart = x1.clamp(xMin, xMax);
      final activeEnd = x2.clamp(xMin, xMax);

      if (activeEnd - activeStart > 1.0) {
        final path = Path();
        final phase = t * 4 * math.pi;
        const dx = 1.0;
        var isFirst = true;

        for (var x = activeStart; x <= activeEnd; x += dx) {
          final y =
              y0 + amplitude * math.sin((2 * math.pi * x / wavelength) - phase);
          if (isFirst) {
            path.moveTo(x, y);
            isFirst = false;
          } else {
            path.lineTo(x, y);
          }
        }
        canvas.drawPath(path, activePaint);
      }
    } else {
      final v = value!.clamp(0.0, 1.0);

      if (v <= 0.0) {
        canvas.drawCircle(Offset(xMin, y0), rStop, stopDotPaint);

        final trackStart = xMin + centerOffset;
        final trackEnd = xMax - centerOffset;
        if (trackStart < trackEnd) {
          canvas.drawLine(
            Offset(trackStart, y0),
            Offset(trackEnd, y0),
            trackPaint,
          );
        }

        canvas.drawCircle(Offset(xMax, y0), rStop, stopDotPaint);
      } else if (v >= 1.0) {
        canvas.drawLine(Offset(xMin, y0), Offset(xMax, y0), activePaint);
      } else {
        final xActive = xMin + (xMax - xMin) * v;

        canvas.drawCircle(Offset(xMax, y0), rStop, stopDotPaint);

        final trackStart = xActive + centerOffset;
        final trackEnd = xMax - centerOffset;
        if (trackStart < trackEnd) {
          canvas.drawLine(
            Offset(trackStart, y0),
            Offset(trackEnd, y0),
            trackPaint,
          );
        }

        final flattening = v >= 0.85 ? ((1.0 - v) / 0.15).clamp(0.0, 1.0) : 1.0;
        final ramp = (v / 0.04).clamp(0.0, 1.0);
        final effAmp = amplitude * flattening * ramp;

        if (xActive - xMin < 2.0) {
          canvas.drawCircle(Offset(xMin, y0), rStop, stopDotPaint);
        } else {
          final path = Path();
          const dx = 1.0;
          var isFirst = true;

          for (var x = xMin; x <= xActive; x += dx) {
            final y =
                y0 + effAmp * math.sin(2 * math.pi * (x - xMin) / wavelength);
            if (isFirst) {
              path.moveTo(x, y);
              isFirst = false;
            } else {
              path.lineTo(x, y);
            }
          }
          canvas.drawPath(path, activePaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _LinearWavyPainter oldDelegate) => true;
}

/// Implementación Material 3 Expressive de
/// `ExpressiveCircularProgressIndicator`.
class MaterialExpressiveCircularProgressIndicator extends StatefulWidget {
  const new({
    this.value,
    this.size = 64,
    this.strokeWidth = 8,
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
  State<MaterialExpressiveCircularProgressIndicator> createState() =>
      _MaterialExpressiveCircularProgressIndicatorState();
}

class _MaterialExpressiveCircularProgressIndicatorState
    extends State<MaterialExpressiveCircularProgressIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4167),
    );
    if (widget.value == null) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(
    covariant MaterialExpressiveCircularProgressIndicator oldWidget,
  ) {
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
    final colorScheme = Theme.of(context).colorScheme;
    final activeColor = widget.color ?? colorScheme.primary;
    final trackColor = widget.backgroundColor ?? colorScheme.secondaryContainer;
    final stopColor = widget.stopDotColor ?? activeColor;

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
                    painter: _CircularWavyPainter(
                      value: null,
                      animationValue: _controller.value,
                      activeColor: activeColor,
                      trackColor: trackColor,
                      stopDotColor: stopColor,
                      strokeWidth: widget.strokeWidth,
                      waveCount: widget.waveCount,
                      amplitude: widget.amplitude,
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
                    painter: _CircularWavyPainter(
                      value: animatedValue,
                      animationValue: _controller.value,
                      activeColor: activeColor,
                      trackColor: trackColor,
                      stopDotColor: stopColor,
                      strokeWidth: widget.strokeWidth,
                      waveCount: widget.waveCount,
                      amplitude: widget.amplitude,
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class _CircularWavyPainter extends CustomPainter {
  new({
    required this.value,
    required this.animationValue,
    required this.activeColor,
    required this.trackColor,
    required this.stopDotColor,
    required this.strokeWidth,
    required this.waveCount,
    required this.amplitude,
  });

  final double? value;
  final double animationValue;
  final Color activeColor;
  final Color trackColor;
  final Color stopDotColor;
  final double strokeWidth;
  final int waveCount;
  final double amplitude;

  static const double visibleGap = 8;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 2 * amplitude - strokeWidth) / 2;
    if (radius <= 0) return;

    final gapAngle = (strokeWidth + visibleGap) / radius;
    final rStop = strokeWidth / 2;
    final trackRect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final stopDotPaint = Paint()
      ..color = stopDotColor
      ..style = PaintingStyle.fill;

    if (value == null) {
      final t = animationValue;
      final sweep =
          math.pi * (0.25 + 0.60 * (0.5 - 0.5 * math.cos(2 * math.pi * t * 2)));
      final centerAngle = -math.pi / 2 + 2 * math.pi * t * 3;
      final theta1 = centerAngle - sweep / 2;
      final theta2 = centerAngle + sweep / 2;

      final trackSweep = 2 * math.pi - sweep - 2 * gapAngle;
      if (trackSweep > 0.05) {
        canvas.drawArc(
          trackRect,
          theta2 + gapAngle,
          trackSweep,
          false,
          trackPaint,
        );
      }

      final path = Path();
      final phase = t * 12 * math.pi;
      const dTheta = 0.03;
      var isFirst = true;
      var lastTh = theta1;

      for (var th = theta1; th <= theta2; th += dTheta) {
        lastTh = th;
        final r = radius + amplitude * math.sin(waveCount * th - phase);
        final x = center.dx + r * math.cos(th);
        final y = center.dy + r * math.sin(th);
        if (isFirst) {
          path.moveTo(x, y);
          isFirst = false;
        } else {
          path.lineTo(x, y);
        }
      }
      if (lastTh < theta2) {
        final r = radius + amplitude * math.sin(waveCount * theta2 - phase);
        path.lineTo(
          center.dx + r * math.cos(theta2),
          center.dy + r * math.sin(theta2),
        );
      }
      canvas.drawPath(path, activePaint);
    } else {
      final v = value!.clamp(0.0, 1.0);
      const thetaStart = -math.pi / 2;

      if (v <= 0.0) {
        final dotCenter = Offset(center.dx, center.dy - radius);
        canvas.drawCircle(dotCenter, rStop, stopDotPaint);

        final trackSweep = 2 * math.pi - 2 * gapAngle;
        if (trackSweep > 0.05) {
          canvas.drawArc(
            trackRect,
            thetaStart + gapAngle,
            trackSweep,
            false,
            trackPaint,
          );
        }
      } else if (v >= 1.0) {
        canvas.drawCircle(center, radius, activePaint);
      } else {
        final sweep = 2 * math.pi * v;
        final thetaEnd = thetaStart + sweep;

        final trackSweep = 2 * math.pi - sweep - 2 * gapAngle;
        if (trackSweep > 0.05) {
          canvas.drawArc(
            trackRect,
            thetaEnd + gapAngle,
            trackSweep,
            false,
            trackPaint,
          );
        }

        final flattening = v >= 0.88 ? ((1.0 - v) / 0.12).clamp(0.0, 1.0) : 1.0;
        final ramp = (v / 0.04).clamp(0.0, 1.0);
        final effAmp = amplitude * flattening * ramp;

        if (sweep < 0.08) {
          final dotCenter = Offset(center.dx, center.dy - radius);
          canvas.drawCircle(dotCenter, rStop, stopDotPaint);
        } else {
          final path = Path();
          const dTheta = 0.03;
          var isFirst = true;

          for (var th = thetaStart; th <= thetaEnd; th += dTheta) {
            final r = radius + effAmp * math.sin(waveCount * (th - thetaStart));
            final x = center.dx + r * math.cos(th);
            final y = center.dy + r * math.sin(th);
            if (isFirst) {
              path.moveTo(x, y);
              isFirst = false;
            } else {
              path.lineTo(x, y);
            }
          }
          canvas.drawPath(path, activePaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CircularWavyPainter oldDelegate) => true;
}
