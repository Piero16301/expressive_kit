import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:expressive_kit/src/models/expressive_chart_data.dart';
import 'package:material_ui/material_ui.dart';

/// Gráfico de barras adaptativo que renderiza Material 3 Expressive o
/// Microsoft Fluent 2 según [designSystem].
class ExpressiveBarChart extends StatelessWidget {
  /// Crea un gráfico de barras adaptativo.
  const new({
    required this.points,
    this.unit,
    this.barColor,
    this.referenceLine,
    this.minY,
    this.maxY,
    this.yAxisTicks = 4,
    this.height = 240,
    this.showGridLines,
    this.showValueLabels,
    this.showXAxisTicks,
    this.interactive = true,
    this.yAxisFormatter,
    this.valueFormatter,
    this.emptyText,
    this.onSelectionChanged,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : assert(yAxisTicks >= 2, 'yAxisTicks must be at least 2'),
       assert(height > 0, 'height must be greater than 0');

  /// Lista de puntos/barras a representar.
  final List<ExpressiveChartPoint> points;

  /// Unidad opcional aplicada a los valores en tooltips (p. ej. `'km'`).
  final String? unit;

  /// Color predeterminado de las barras cuando [ExpressiveChartPoint.color] es
  /// `null`.
  final Color? barColor;

  /// Línea horizontal de referencia u objetivo opcional.
  final ExpressiveChartReferenceLine? referenceLine;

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

  /// Si se muestran etiquetas numéricas encima de cada barra; por defecto es
  /// `false` en Material y `true` en Fluent.
  final bool? showValueLabels;

  /// Si se muestran marcas pequeñas de graduación en el eje X.
  final bool? showXAxisTicks;

  /// Habilita la interacción con puntero/ratón y toque/arrastre.
  final bool interactive;

  /// Formateador personalizado para las etiquetas del eje Y.
  final String Function(double value)? yAxisFormatter;

  /// Formateador personalizado para los valores en tooltips y etiquetas.
  final String Function(double value)? valueFormatter;

  /// Texto mostrado cuando [points] está vacío.
  final String? emptyText;

  /// Callback emitido cuando cambia la barra seleccionada o se limpia.
  final ValueChanged<ExpressiveChartSelection?>? onSelectionChanged;

  /// Sistema de diseño a utilizar.
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentBarChart(chart: this),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveBarChart(chart: this),
    };
  }
}
