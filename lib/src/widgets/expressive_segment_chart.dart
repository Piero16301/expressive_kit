import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:expressive_kit/src/models/expressive_chart_data.dart';
import 'package:material_ui/material_ui.dart';

/// Gráfico de segmentos proporcionales con resumen total, detalle de elemento
/// seleccionado y lista o chips interactivos.
class ExpressiveSegmentChart extends StatelessWidget {
  /// Crea un gráfico de segmentos adaptativo.
  const new({
    required this.points,
    this.selectedIndex = 0,
    this.isExpanded = false,
    this.totalLabel,
    this.actionLabel,
    this.unit,
    this.emptyText,
    this.valueFormatter,
    this.itemIconBuilder,
    this.onSelectionChanged,
    this.onActionPressed,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  /// Lista de puntos/segmentos a representar.
  final List<ExpressiveChartPoint> points;

  /// Índice del segmento actualmente seleccionado.
  final int selectedIndex;

  /// Si es `true`, muestra la lista vertical expandida con barras de progreso;
  /// si es `false`, muestra chips horizontales compactos.
  final bool isExpanded;

  /// Etiqueta del encabezado total (por defecto `'Total'`).
  final String? totalLabel;

  /// Texto del botón de acción mostrado cuando [onActionPressed] no es `null`.
  final String? actionLabel;

  /// Unidad opcional aplicada a los valores formateados.
  final String? unit;

  /// Texto mostrado cuando [points] está vacío.
  final String? emptyText;

  /// Formateador personalizado para valores numéricos.
  final String Function(double value)? valueFormatter;

  /// Constructor opcional de icono personalizado para cada elemento.
  final Widget? Function(
    BuildContext context,
    ExpressiveChartPoint point,
    int index,
    bool isSelected,
  )?
  itemIconBuilder;

  /// Callback emitido cuando el usuario selecciona un segmento o elemento.
  final ValueChanged<ExpressiveChartSelection?>? onSelectionChanged;

  /// Callback emitido al pulsar el botón de acción del elemento seleccionado.
  final void Function(ExpressiveChartPoint point, int index)? onActionPressed;

  /// Sistema de diseño a utilizar.
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentSegmentChart(chart: this),
      ExpressiveDesignSystem.material || ExpressiveDesignSystem.auto =>
        MaterialExpressiveSegmentChart(chart: this),
    };
  }
}
