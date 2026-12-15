import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:expressive_kit/src/models/expressive_chart_data.dart';
import 'package:material_ui/material_ui.dart';

/// Gráfico de líneas adaptativo con soporte para múltiples series superpuestas
/// y barra vertical interactiva (hover en Web/Desktop y arrastre en móvil).
class ExpressiveLineChart extends StatelessWidget {
  /// Crea un gráfico de líneas adaptativo.
  const new({
    required this.series,
    this.unit,
    this.rangeBand,
    this.referenceLine,
    this.annotations = const [],
    this.minY,
    this.maxY,
    this.yAxisTicks = 4,
    this.height = 260,
    this.showGridLines,
    this.showLegend = true,
    this.showPoints,
    this.smoothCurves = false,
    this.interactive = true,
    this.yAxisFormatter,
    this.valueFormatter,
    this.emptyText,
    this.onSelectionChanged,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : assert(yAxisTicks >= 2, 'yAxisTicks must be at least 2'),
       assert(height > 0, 'height must be greater than 0');

  /// Lista de 1 a N series de líneas a superponer en el gráfico.
  final List<ExpressiveChartSeries> series;

  /// Unidad por defecto cuando una serie no especifica su propia unidad.
  final String? unit;

  /// Banda sombreada de intervalo de referencia opcional.
  final ExpressiveChartRangeBand? rangeBand;

  /// Línea horizontal de referencia u objetivo opcional.
  final ExpressiveChartReferenceLine? referenceLine;

  /// Anotaciones verticales de eventos sobre índices del eje X.
  final List<ExpressiveChartAnnotation> annotations;

  /// Límite inferior explícito del eje Y.
  final double? minY;

  /// Límite superior explícito del eje Y.
  final double? maxY;

  /// Cantidad de marcas en el eje Y.
  final int yAxisTicks;

  /// Altura total del gráfico en píxeles lógicos.
  final double height;

  /// Si se muestran líneas de cuadrícula horizontales; por defecto es `false`
  /// en Material y `true` en Fluent.
  final bool? showGridLines;

  /// Si se muestra la leyenda interactiva de series en la parte inferior.
  final bool showLegend;

  /// Si se muestran marcadores en todos los puntos; si es `null`, se usa el
  /// comportamiento por defecto de cada diseño y serie.
  final bool? showPoints;

  /// Si las líneas se suavizan mediante curvas cúbicas.
  final bool smoothCurves;

  /// Habilita la barra vertical interactiva al pasar el ratón o el dedo.
  final bool interactive;

  /// Formateador personalizado para las etiquetas del eje Y.
  final String Function(double value)? yAxisFormatter;

  /// Formateador personalizado para los valores en tooltips.
  final String Function(double value)? valueFormatter;

  /// Texto mostrado cuando [series] está vacío o no contiene puntos.
  final String? emptyText;

  /// Callback emitido cuando cambia la posición del scrubber vertical.
  final ValueChanged<ExpressiveChartSelection?>? onSelectionChanged;

  /// Sistema de diseño a utilizar.
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentLineChart(chart: this),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveLineChart(chart: this),
    };
  }
}
