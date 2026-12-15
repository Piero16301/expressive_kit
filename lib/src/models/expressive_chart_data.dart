import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

/// Forma del marcador para puntos en una serie de gráfico.
enum ExpressiveChartMarkerShape {
  /// Marcador circular.
  circle,

  /// Marcador cuadrado.
  square,

  /// Marcador en forma de diamante.
  diamond,
}

/// Punto individual de datos para `ExpressiveBarChart` y `ExpressiveLineChart`.
class ExpressiveChartPoint extends Equatable {
  /// Crea un punto de datos para gráficos.
  const new({
    required this.label,
    required this.value,
    this.x,
    this.tooltipLabel,
    this.formattedValue,
    this.color,
    this.isHighlighted = false,
    this.metadata,
  });

  /// Etiqueta visible en el eje X (p. ej. `'L'`, `'03/07'`, `'40'`).
  final String label;

  /// Valor numérico en el eje Y.
  final double value;

  /// Coordenada X numérica opcional (si es `null`, se usa el índice del punto).
  final double? x;

  /// Etiqueta detallada para el encabezado del tooltip o scrubber.
  final String? tooltipLabel;

  /// Valor preformateado opcional para mostrar en tooltips o etiquetas.
  final String? formattedValue;

  /// Color personalizado opcional para este punto o barra individual.
  final Color? color;

  /// Indica si la etiqueta del eje X debe resaltarse (p. ej. día actual).
  final bool isHighlighted;

  /// Objeto de dominio arbitrario asociado al punto para callbacks.
  final Object? metadata;

  /// Crea una copia de este [ExpressiveChartPoint] con campos actualizados.
  ExpressiveChartPoint copyWith({
    String? label,
    double? value,
    double? x,
    String? tooltipLabel,
    String? formattedValue,
    Color? color,
    bool? isHighlighted,
    Object? metadata,
  }) {
    return ExpressiveChartPoint(
      label: label ?? this.label,
      value: value ?? this.value,
      x: x ?? this.x,
      tooltipLabel: tooltipLabel ?? this.tooltipLabel,
      formattedValue: formattedValue ?? this.formattedValue,
      color: color ?? this.color,
      isHighlighted: isHighlighted ?? this.isHighlighted,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  List<Object?> get props => [
    label,
    value,
    x,
    tooltipLabel,
    formattedValue,
    color,
    isHighlighted,
    metadata,
  ];
}

/// Serie de datos para gráficos de líneas múltiples superpuestas.
class ExpressiveChartSeries extends Equatable {
  /// Crea una serie de datos para `ExpressiveLineChart`.
  const new({
    required this.id,
    required this.name,
    required this.points,
    this.color,
    this.unit,
    this.strokeWidth,
    this.isDashed = false,
    this.showPoints = true,
    this.markerShape = ExpressiveChartMarkerShape.circle,
  });

  /// Identificador único de la serie.
  final String id;

  /// Nombre visible de la serie en leyendas y tooltips.
  final String name;

  /// Lista ordenada de puntos de la serie.
  final List<ExpressiveChartPoint> points;

  /// Color personalizado de la serie; si es `null`, se asigna desde la paleta.
  final Color? color;

  /// Unidad opcional de la serie (p. ej. `'ppm'`, `'km'`).
  final String? unit;

  /// Grosor de línea opcional.
  final double? strokeWidth;

  /// Indica si la línea se dibuja con trazo discontinuo.
  final bool isDashed;

  /// Indica si se muestran marcadores en los puntos de la serie.
  final bool showPoints;

  /// Forma del marcador en los puntos y leyenda.
  final ExpressiveChartMarkerShape markerShape;

  /// Crea una copia de esta [ExpressiveChartSeries] con campos actualizados.
  ExpressiveChartSeries copyWith({
    String? id,
    String? name,
    List<ExpressiveChartPoint>? points,
    Color? color,
    String? unit,
    double? strokeWidth,
    bool? isDashed,
    bool? showPoints,
    ExpressiveChartMarkerShape? markerShape,
  }) {
    return ExpressiveChartSeries(
      id: id ?? this.id,
      name: name ?? this.name,
      points: points ?? this.points,
      color: color ?? this.color,
      unit: unit ?? this.unit,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      isDashed: isDashed ?? this.isDashed,
      showPoints: showPoints ?? this.showPoints,
      markerShape: markerShape ?? this.markerShape,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    points,
    color,
    unit,
    strokeWidth,
    isDashed,
    showPoints,
    markerShape,
  ];
}

/// Línea de referencia horizontal (objetivo o umbral) en un gráfico.
class ExpressiveChartReferenceLine extends Equatable {
  /// Crea una línea de referencia horizontal.
  const new({
    required this.value,
    this.label,
    this.color,
    this.isDashed = false,
  });

  /// Valor numérico en el eje Y donde se dibuja la línea.
  final double value;

  /// Etiqueta opcional mostrada junto a la línea de referencia.
  final String? label;

  /// Color opcional de la línea y etiqueta.
  final Color? color;

  /// Indica si la línea se dibuja con trazo discontinuo.
  final bool isDashed;

  /// Crea una copia de esta [ExpressiveChartReferenceLine] actualizada.
  ExpressiveChartReferenceLine copyWith({
    double? value,
    String? label,
    Color? color,
    bool? isDashed,
  }) {
    return ExpressiveChartReferenceLine(
      value: value ?? this.value,
      label: label ?? this.label,
      color: color ?? this.color,
      isDashed: isDashed ?? this.isDashed,
    );
  }

  @override
  List<Object?> get props => [value, label, color, isDashed];
}

/// Rango mínimo-máximo por punto para una banda escalonada.
class ExpressiveChartRangePoint extends Equatable {
  /// Crea un rango mínimo-máximo puntual.
  const new({required this.min, required this.max})
    : assert(min <= max, 'min must be less than or equal to max');

  /// Límite inferior del rango.
  final double min;

  /// Límite superior del rango.
  final double max;

  @override
  List<Object?> get props => [min, max];
}

/// Banda sombreada de intervalo de referencia en `ExpressiveLineChart`.
class ExpressiveChartRangeBand extends Equatable {
  /// Crea una banda de rango sombreada.
  const new({
    required this.min,
    required this.max,
    this.perPointRanges,
    this.label,
    this.color,
  }) : assert(min <= max, 'min must be less than or equal to max');

  /// Límite inferior global de la banda.
  final double min;

  /// Límite superior global de la banda.
  final double max;

  /// Rangos por punto opcionales para dibujar una banda escalonada.
  final List<ExpressiveChartRangePoint>? perPointRanges;

  /// Etiqueta opcional mostrada en la leyenda.
  final String? label;

  /// Color base opcional de la banda.
  final Color? color;

  /// Crea una copia de esta [ExpressiveChartRangeBand] con campos actualizados.
  ExpressiveChartRangeBand copyWith({
    double? min,
    double? max,
    List<ExpressiveChartRangePoint>? perPointRanges,
    String? label,
    Color? color,
  }) {
    return ExpressiveChartRangeBand(
      min: min ?? this.min,
      max: max ?? this.max,
      perPointRanges: perPointRanges ?? this.perPointRanges,
      label: label ?? this.label,
      color: color ?? this.color,
    );
  }

  @override
  List<Object?> get props => [min, max, perPointRanges, label, color];
}

/// Anotación vertical de evento asociada a un índice en `ExpressiveLineChart`.
class ExpressiveChartAnnotation extends Equatable {
  /// Crea una anotación vertical de evento.
  const new({
    required this.pointIndex,
    required this.label,
    this.color,
    this.isDashed = true,
  }) : assert(pointIndex >= 0, 'pointIndex must be non-negative');

  /// Índice del punto en el eje X donde se dibuja la línea vertical.
  final int pointIndex;

  /// Texto de la anotación mostrado en la parte superior.
  final String label;

  /// Color opcional de la línea y texto de anotación.
  final Color? color;

  /// Indica si la línea vertical es discontinua.
  final bool isDashed;

  /// Crea una copia de esta [ExpressiveChartAnnotation] actualizada.
  ExpressiveChartAnnotation copyWith({
    int? pointIndex,
    String? label,
    Color? color,
    bool? isDashed,
  }) {
    return ExpressiveChartAnnotation(
      pointIndex: pointIndex ?? this.pointIndex,
      label: label ?? this.label,
      color: color ?? this.color,
      isDashed: isDashed ?? this.isDashed,
    );
  }

  @override
  List<Object?> get props => [pointIndex, label, color, isDashed];
}

/// Entrada individual dentro de una selección activa del gráfico.
class ExpressiveChartSelectionEntry extends Equatable {
  /// Crea una entrada de selección para una serie específica.
  const new({
    required this.seriesId,
    required this.seriesName,
    required this.point,
    required this.color,
    this.unit,
  });

  /// Identificador de la serie correspondiente.
  final String seriesId;

  /// Nombre visible de la serie correspondiente.
  final String seriesName;

  /// Punto seleccionado en la serie.
  final ExpressiveChartPoint point;

  /// Color efectivo usado para renderizar la serie o barra.
  final Color color;

  /// Unidad efectiva de la serie o gráfico.
  final String? unit;

  @override
  List<Object?> get props => [seriesId, seriesName, point, color, unit];
}

/// Estado de selección emitido cuando el usuario interactúa con un gráfico.
class ExpressiveChartSelection extends Equatable {
  /// Crea un estado de selección de gráfico.
  const new({
    required this.index,
    required this.label,
    required this.entries,
    this.tooltipLabel,
  });

  /// Índice seleccionado en el eje X.
  final int index;

  /// Etiqueta del eje X en el índice seleccionado.
  final String label;

  /// Entradas de cada serie visible (o barra) en el índice seleccionado.
  final List<ExpressiveChartSelectionEntry> entries;

  /// Etiqueta detallada opcional para el encabezado del tooltip.
  final String? tooltipLabel;

  @override
  List<Object?> get props => [index, label, entries, tooltipLabel];
}
