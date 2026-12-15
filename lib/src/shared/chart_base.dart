import 'dart:math' as math;

import 'package:expressive_kit/src/models/expressive_chart_data.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

/// Escala calculada para el eje Y de un gráfico.
class ChartYScale {
  const new({required this.min, required this.max, required this.ticks});

  /// Valor mínimo de la escala.
  final double min;

  /// Valor máximo de la escala.
  final double max;

  /// Marcas ordenadas de menor a mayor en el eje Y.
  final List<double> ticks;

  /// Normaliza [value] en el rango `[0.0, 1.0]` dentro de esta escala.
  double normalize(double value) {
    final span = max - min;
    if (span <= 0) return 0;
    return ((value - min) / span).clamp(0.0, 1.0);
  }
}

/// Utilidades matemáticas, de formato y posicionamiento compartidas entre
/// gráficos Material y Fluent.
abstract final class ChartMath {
  /// Calcula una escala Y con marcas limpias (`1`, `2`, `2.5`, `5`, `10`).
  static ChartYScale computeYScale({
    required Iterable<double> values,
    double? minY,
    double? maxY,
    int tickCount = 4,
    bool includeZero = false,
  }) {
    final effectiveTickCount = math.max(2, tickCount);
    final valueList = values.toList();

    var dataMin =
        minY ?? (valueList.isEmpty ? 0.0 : valueList.reduce(math.min));
    var dataMax =
        maxY ?? (valueList.isEmpty ? 1.0 : valueList.reduce(math.max));

    if (includeZero) {
      if (minY == null && dataMin > 0) dataMin = 0;
      if (maxY == null && dataMax < 0) dataMax = 0;
    }

    if (dataMin > dataMax) {
      final tmp = dataMin;
      dataMin = dataMax;
      dataMax = tmp;
    }

    if ((dataMax - dataMin).abs() < 1e-9) {
      if (dataMax == 0) {
        dataMin = 0;
        dataMax = 1;
      } else {
        final pad = (dataMax.abs() * 0.2).clamp(0.5, double.infinity);
        if (minY == null) {
          dataMin = includeZero && dataMin > 0 ? 0 : dataMin - pad;
        }
        if (maxY == null) {
          dataMax = dataMax + pad;
        }
      }
    }

    final rawRange = dataMax - dataMin;
    final rawStep = rawRange / (effectiveTickCount - 1);
    final step = _niceStep(rawStep);

    final niceMin = minY ?? (dataMin / step).floor() * step;
    var niceMax = maxY ?? (dataMax / step).ceil() * step;
    if (niceMax <= niceMin) {
      niceMax = niceMin + step * (effectiveTickCount - 1);
    }

    final ticks = <double>[];
    final actualStep = (niceMax - niceMin) / (effectiveTickCount - 1);
    for (var i = 0; i < effectiveTickCount; i++) {
      final raw = niceMin + actualStep * i;
      final rounded = (raw * 1e6).round() / 1e6;
      ticks.add(rounded == 0 ? 0.0 : rounded);
    }

    return ChartYScale(min: niceMin, max: niceMax, ticks: ticks);
  }

  static double _niceStep(double rawStep) {
    if (rawStep <= 0) return 1;
    final exponent = (math.log(rawStep) / math.ln10).floor();
    final magnitude = math.pow(10, exponent).toDouble();
    final fraction = rawStep / magnitude;

    final double niceFraction;
    if (fraction <= 1) {
      niceFraction = 1;
    } else if (fraction <= 2) {
      niceFraction = 2;
    } else if (fraction <= 2.5) {
      niceFraction = 2.5;
    } else if (fraction <= 5) {
      niceFraction = 5;
    } else {
      niceFraction = 10;
    }
    return niceFraction * magnitude;
  }

  /// Formatea un valor numérico limpiamente para ejes y tooltips.
  static String formatValue(
    double value, {
    String? unit,
    String Function(double)? formatter,
  }) {
    final base = formatter != null ? formatter(value) : _defaultFormat(value);
    if (unit == null || unit.isEmpty) return base;
    return '$base $unit';
  }

  static String _defaultFormat(double value) {
    final clean = value.abs() < 1e-9 ? 0.0 : value;
    if ((clean - clean.roundToDouble()).abs() < 1e-6) {
      return clean.round().toString();
    }
    final fixed = clean.toStringAsFixed(2);
    return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
  }

  /// Calcula el índice más cercano a [localDx] dentro del área de trazado.
  static int nearestIndexForX(
    double localDx,
    double plotLeft,
    double plotWidth,
    int itemCount, {
    bool isBar = false,
  }) {
    if (itemCount <= 1 || plotWidth <= 0) return 0;

    final clampedDx = (localDx - plotLeft).clamp(0.0, plotWidth);
    if (isBar) {
      final slotWidth = plotWidth / itemCount;
      final index = (clampedDx / slotWidth).floor();
      return index.clamp(0, itemCount - 1);
    }

    final fraction = clampedDx / plotWidth;
    return (fraction * (itemCount - 1)).round().clamp(0, itemCount - 1);
  }

  /// Calcula la coordenada X de un punto de índice [index].
  static double xForIndex(
    int index,
    int itemCount,
    double plotLeft,
    double plotWidth, {
    bool isBar = false,
  }) {
    if (itemCount <= 0) return plotLeft;
    if (isBar) {
      final slotWidth = plotWidth / itemCount;
      return plotLeft + slotWidth * (index + 0.5);
    }
    if (itemCount == 1) return plotLeft + plotWidth / 2;
    return plotLeft + (index / (itemCount - 1)) * plotWidth;
  }

  /// Calcula el posicionamiento seguro de un tooltip dentro de [chartSize].
  static Offset computeTooltipPosition({
    required double anchorX,
    required double anchorY,
    required Size chartSize,
    required Size tooltipSize,
    double gap = 12,
  }) {
    const padding = 4.0;
    final maxX = math.max(
      padding,
      chartSize.width - tooltipSize.width - padding,
    );
    final maxY = math.max(
      padding,
      chartSize.height - tooltipSize.height - padding,
    );

    final fitsRight =
        anchorX + gap + tooltipSize.width <= chartSize.width - padding;
    final rawX = fitsRight ? anchorX + gap : anchorX - gap - tooltipSize.width;
    final rawY = anchorY - tooltipSize.height / 2;

    return Offset(rawX.clamp(padding, maxX), rawY.clamp(padding, maxY));
  }
}

/// Paletas categóricas predeterminadas para gráficos Material y Fluent.
abstract final class ChartPalettes {
  /// Colores de serie para Material 3 Expressive.
  static List<Color> materialSeriesColors(ColorScheme scheme) {
    return <Color>[
      scheme.primary,
      scheme.tertiary,
      scheme.secondary,
      const Color(0xFF4CAF50),
      const Color(0xFFFF9800),
      const Color(0xFFE91E63),
    ];
  }

  /// Colores de serie para Microsoft Fluent 2.
  static List<Color> fluentSeriesColors(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return <Color>[
      if (isDark) const Color(0xFF637CEF) else const Color(0xFF4F6BED),
      if (isDark) const Color(0xFF6BB700) else const Color(0xFF57811B),
      if (isDark) const Color(0xFFEAA300) else const Color(0xFFC19C00),
      const Color(0xFFE3008C),
      const Color(0xFF886CE4),
      const Color(0xFF4F6D8A),
      const Color(0xFF0099BC),
      const Color(0xFFD83B01),
    ];
  }
}

/// Utilidades compartidas de dibujo en [Canvas] para gráficos.
abstract final class ChartCanvasUtils {
  /// Dibuja una línea discontinua entre [start] y [end].
  static void drawDashedLine(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint paint, {
    double dashLength = 5,
    double gapLength = 4,
  }) {
    final delta = end - start;
    final totalLength = delta.distance;
    if (totalLength <= 0) return;

    final direction = delta / totalLength;
    var distance = 0.0;
    while (distance < totalLength) {
      final next = math.min(distance + dashLength, totalLength);
      canvas.drawLine(
        start + direction * distance,
        start + direction * next,
        paint,
      );
      distance += dashLength + gapLength;
    }
  }

  /// Dibuja un trazado discontinuo siguiendo [path].
  static void drawDashedPath(
    Canvas canvas,
    Path path,
    Paint paint, {
    double dashLength = 6,
    double gapLength = 4,
  }) {
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = math.min(distance + dashLength, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashLength + gapLength;
      }
    }
  }

  /// Dibuja un marcador de serie en [center] según [shape].
  static void drawMarker(
    Canvas canvas,
    Offset center,
    double radius,
    ExpressiveChartMarkerShape shape,
    Paint fillPaint, [
    Paint? strokePaint,
  ]) {
    switch (shape) {
      case ExpressiveChartMarkerShape.circle:
        canvas.drawCircle(center, radius, fillPaint);
        if (strokePaint != null) {
          canvas.drawCircle(center, radius, strokePaint);
        }
      case ExpressiveChartMarkerShape.square:
        final rect = Rect.fromCenter(
          center: center,
          width: radius * 2,
          height: radius * 2,
        );
        canvas.drawRect(rect, fillPaint);
        if (strokePaint != null) {
          canvas.drawRect(rect, strokePaint);
        }
      case ExpressiveChartMarkerShape.diamond:
        final path = Path()
          ..moveTo(center.dx, center.dy - radius * 1.15)
          ..lineTo(center.dx + radius * 1.15, center.dy)
          ..lineTo(center.dx, center.dy + radius * 1.15)
          ..lineTo(center.dx - radius * 1.15, center.dy)
          ..close();
        canvas.drawPath(path, fillPaint);
        if (strokePaint != null) {
          canvas.drawPath(path, strokePaint);
        }
    }
  }

  /// Construye un [Path] suavizado con curvas cúbicas o recto para [points].
  static Path buildLinePath(List<Offset> points, {bool smooth = false}) {
    final path = Path();
    if (points.isEmpty) return path;

    path.moveTo(points.first.dx, points.first.dy);
    if (points.length == 1 || !smooth) {
      for (var i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
      return path;
    }

    for (var i = 0; i < points.length - 1; i++) {
      final p0 = points[i];
      final p1 = points[i + 1];
      final midX = (p0.dx + p1.dx) / 2;
      path.cubicTo(midX, p0.dy, midX, p1.dy, p1.dx, p1.dy);
    }
    return path;
  }
}

/// Superficie interactiva unificada para ratón (Web/Desktop) y toque
/// (Mobile/Tablet) sobre gráficos.
class ChartInteractionOverlay extends StatelessWidget {
  const new({
    required this.enabled,
    required this.onPointerMove,
    required this.onPointerExit,
    required this.child,
    super.key,
  });

  /// Si es `false`, desactiva la captura de puntero y deja pasar el gesto.
  final bool enabled;

  /// Callback emitido cuando el puntero se mueve, toca o arrastra sobre el
  /// área.
  final ValueChanged<Offset> onPointerMove;

  /// Callback emitido cuando el puntero sale del área (hover exit).
  final VoidCallback onPointerExit;

  /// Contenido del lienzo del gráfico.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    return MouseRegion(
      cursor: SystemMouseCursors.precise,
      onHover: (event) => onPointerMove(event.localPosition),
      onExit: (_) => onPointerExit(),
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: (event) {
          if (event.kind != PointerDeviceKind.mouse) {
            onPointerMove(event.localPosition);
          }
        },
        onPointerMove: (event) {
          if (event.kind != PointerDeviceKind.mouse) {
            onPointerMove(event.localPosition);
          }
        },
        onPointerUp: (event) {
          if (event.kind != PointerDeviceKind.mouse) {
            onPointerExit();
          }
        },
        onPointerCancel: (event) {
          if (event.kind != PointerDeviceKind.mouse) {
            onPointerExit();
          }
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragStart: (details) =>
              onPointerMove(details.localPosition),
          onHorizontalDragUpdate: (details) =>
              onPointerMove(details.localPosition),
          onHorizontalDragEnd: (_) => onPointerExit(),
          onHorizontalDragCancel: onPointerExit,
          child: child,
        ),
      ),
    );
  }
}
