import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Botón de opción (Radio Button) adaptativo que renderiza Material 3
/// Expressive o Microsoft Fluent 2 según [designSystem].
class ExpressiveRadioButton<T> extends StatelessWidget {
  const ExpressiveRadioButton({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.label,
    this.subtitle,
    this.activeColor,
    this.inactiveColor,
    this.toggleable = false,
    this.isError = false,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  /// Valor que representa esta opción.
  final T value;

  /// Valor actualmente seleccionado en el grupo.
  final T? groupValue;

  /// Callback invocado al seleccionar la opción. Si es nulo, se muestra
  /// deshabilitado.
  final ValueChanged<T?>? onChanged;

  /// Etiqueta de texto opcional a la derecha del indicador.
  final String? label;

  /// Subtítulo descriptivo opcional debajo de [label].
  final String? subtitle;

  /// Color personalizado cuando está seleccionado.
  final Color? activeColor;

  /// Color personalizado del borde cuando no está seleccionado.
  final Color? inactiveColor;

  /// Permite deseleccionar el elemento tocándolo nuevamente cuando ya está
  /// activo.
  final bool toggleable;

  /// Muestra el estado de error (`colorScheme.error`).
  final bool isError;

  /// Sistema de diseño a utilizar. Por defecto detecta el SO automáticamente.
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentRadioButton<T>(
        value: value,
        groupValue: groupValue,
        onChanged: onChanged,
        label: label,
        subtitle: subtitle,
        activeColor: activeColor,
        inactiveColor: inactiveColor,
        toggleable: toggleable,
        isError: isError,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveRadioButton<T>(
        value: value,
        groupValue: groupValue,
        onChanged: onChanged,
        label: label,
        subtitle: subtitle,
        activeColor: activeColor,
        inactiveColor: inactiveColor,
        toggleable: toggleable,
        isError: isError,
      ),
    };
  }
}
