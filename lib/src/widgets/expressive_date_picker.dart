import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Modos de selección disponibles para [ExpressiveDatePickerDialog].
enum ExpressiveDatePickerMode {
  /// Selección de un día específico en un calendario mensual.
  day,

  /// Selección de un único mes dentro de un año.
  month,

  /// Selección de un rango de meses (inicio y fin).
  monthRange,

  /// Selección de un rango de años (inicio y fin).
  yearRange,
}

/// Selectores de fecha, mes y rango adaptativos que renderizan Material 3
/// Expressive o Microsoft Fluent 2 según `designSystem`.
abstract final class ExpressiveDatePicker {
  /// Abre un diálogo para seleccionar un día específico.
  static Future<DateTime?> showDayPicker({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    Locale? locale,
    String? helpText,
    String? cancelLabel,
    String? confirmLabel,
    ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
  }) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentDatePicker.showDayPicker(
        context: context,
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveDatePicker.showDayPicker(
        context: context,
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
    };
  }

  /// Abre un diálogo para seleccionar un mes en particular.
  static Future<DateTime?> showMonthPicker({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    Locale? locale,
    String? helpText,
    String? cancelLabel,
    String? confirmLabel,
    ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
  }) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentDatePicker.showMonthPicker(
        context: context,
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
      ExpressiveDesignSystem.material || ExpressiveDesignSystem.auto =>
        MaterialExpressiveDatePicker.showMonthPicker(
          context: context,
          initialDate: initialDate,
          firstDate: firstDate,
          lastDate: lastDate,
          locale: locale,
          helpText: helpText,
          cancelLabel: cancelLabel,
          confirmLabel: confirmLabel,
        ),
    };
  }

  /// Abre un diálogo para seleccionar un rango de meses.
  static Future<DateTimeRange?> showMonthRangePicker({
    required BuildContext context,
    DateTime? initialStartDate,
    DateTime? initialEndDate,
    DateTime? firstDate,
    DateTime? lastDate,
    Locale? locale,
    String? helpText,
    String? cancelLabel,
    String? confirmLabel,
    ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
  }) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentDatePicker.showMonthRangePicker(
        context: context,
        initialStartDate: initialStartDate,
        initialEndDate: initialEndDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
      ExpressiveDesignSystem.material || ExpressiveDesignSystem.auto =>
        MaterialExpressiveDatePicker.showMonthRangePicker(
          context: context,
          initialStartDate: initialStartDate,
          initialEndDate: initialEndDate,
          firstDate: firstDate,
          lastDate: lastDate,
          locale: locale,
          helpText: helpText,
          cancelLabel: cancelLabel,
          confirmLabel: confirmLabel,
        ),
    };
  }

  /// Abre un diálogo para seleccionar un rango de años.
  static Future<DateTimeRange?> showYearRangePicker({
    required BuildContext context,
    DateTime? initialStartDate,
    DateTime? initialEndDate,
    DateTime? firstDate,
    DateTime? lastDate,
    Locale? locale,
    String? helpText,
    String? cancelLabel,
    String? confirmLabel,
    ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
  }) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentDatePicker.showYearRangePicker(
        context: context,
        initialStartDate: initialStartDate,
        initialEndDate: initialEndDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
      ExpressiveDesignSystem.material || ExpressiveDesignSystem.auto =>
        MaterialExpressiveDatePicker.showYearRangePicker(
          context: context,
          initialStartDate: initialStartDate,
          initialEndDate: initialEndDate,
          firstDate: firstDate,
          lastDate: lastDate,
          locale: locale,
          helpText: helpText,
          cancelLabel: cancelLabel,
          confirmLabel: confirmLabel,
        ),
    };
  }
}

/// Diálogo de selección de día, mes, rango de meses o rango de años adaptativo
/// que renderiza Material 3 Expressive o Microsoft Fluent 2 según [designSystem].
class ExpressiveDatePickerDialog extends StatelessWidget {
  const ExpressiveDatePickerDialog({
    this.mode = ExpressiveDatePickerMode.day,
    this.initialDate,
    this.initialStartDate,
    this.initialEndDate,
    this.firstDate,
    this.lastDate,
    this.locale,
    this.helpText,
    this.cancelLabel,
    this.confirmLabel,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  /// Modo de selección del calendario.
  final ExpressiveDatePickerMode mode;

  /// Fecha inicial seleccionada para los modos [ExpressiveDatePickerMode.day]
  /// y [ExpressiveDatePickerMode.month].
  final DateTime? initialDate;

  /// Fecha de inicio inicial para los modos de rango.
  final DateTime? initialStartDate;

  /// Fecha de fin inicial para los modos de rango.
  final DateTime? initialEndDate;

  /// Fecha mínima permitida.
  final DateTime? firstDate;

  /// Fecha máxima permitida.
  final DateTime? lastDate;

  /// Locale opcional para el formato de meses y días. Si es nulo, usa
  /// `Localizations.maybeLocaleOf(context)`.
  final Locale? locale;

  /// Texto de ayuda superior del encabezado.
  final String? helpText;

  /// Etiqueta del botón de cancelar.
  final String? cancelLabel;

  /// Etiqueta del botón de confirmar.
  final String? confirmLabel;

  /// Sistema de diseño a utilizar. Por defecto detecta el SO automáticamente.
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentDatePickerDialog(
        mode: mode,
        initialDate: initialDate,
        initialStartDate: initialStartDate,
        initialEndDate: initialEndDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveDatePickerDialog(
        mode: mode,
        initialDate: initialDate,
        initialStartDate: initialStartDate,
        initialEndDate: initialEndDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
    };
  }
}
