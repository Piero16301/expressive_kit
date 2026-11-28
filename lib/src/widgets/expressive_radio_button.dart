import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Botón de opción (Radio Button) de Material 3 Expressive con anillo de
/// `20dp` (trazo `2dp`), punto interior de `10dp` animado con física de
/// resorte, capa de estado de `40dp` y etiqueta/subtítulo opcionales.
///
/// En Windows (o cuando [designSystem] es [ExpressiveDesignSystem.fluent])
/// renderiza automáticamente su análogo de Microsoft Fluent 2 Web.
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

  bool get _isSelected => value == groupValue;
  bool get _isEnabled => onChanged != null;

  void _handleTap() {
    if (!_isEnabled) return;
    if (_isSelected) {
      if (toggleable) {
        onChanged!(null);
      }
    } else {
      onChanged!(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (resolveDesignSystem(context, designSystem) ==
        ExpressiveDesignSystem.fluent) {
      return FluentRadioButton<T>(
        value: value,
        groupValue: groupValue,
        onChanged: onChanged,
        label: label,
        subtitle: subtitle,
        activeColor: activeColor,
        inactiveColor: inactiveColor,
        toggleable: toggleable,
        isError: isError,
      );
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final selectedColor = isError
        ? colorScheme.error
        : (activeColor ?? colorScheme.primary);
    final unselectedColor = isError
        ? colorScheme.error
        : (inactiveColor ?? colorScheme.onSurfaceVariant);

    final effectiveRingColor = !_isEnabled
        ? colorScheme.onSurface.withValues(alpha: 0.38)
        : _isSelected
        ? selectedColor
        : unselectedColor;

    final effectiveDotColor = !_isEnabled
        ? colorScheme.onSurface.withValues(alpha: 0.38)
        : selectedColor;

    final stateLayerColor = _isEnabled
        ? (_isSelected
              ? selectedColor.withValues(alpha: 0.08)
              : Colors.transparent)
        : Colors.transparent;

    final radioIndicator = Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(shape: BoxShape.circle, color: stateLayerColor),
      child: Center(
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: effectiveRingColor, width: 2),
          ),
          child: Center(
            child: AnimatedScale(
              scale: _isSelected ? 1.0 : 0.0,
              duration: ExpressiveMotion.durationShort,
              curve: Curves.easeOutCubic,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: effectiveDotColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );

    final content = (label == null && subtitle == null)
        ? radioIndicator
        : Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: subtitle != null
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              radioIndicator,
              const SizedBox(width: 6),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(top: subtitle != null ? 8 : 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (label != null)
                        Text(
                          label!,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: _isEnabled
                                ? colorScheme.onSurface
                                : colorScheme.onSurface.withValues(alpha: 0.38),
                          ),
                        ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: _isEnabled
                                ? colorScheme.onSurfaceVariant
                                : colorScheme.onSurface.withValues(alpha: 0.38),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: _isSelected,
      enabled: _isEnabled,
      label: label,
      child: MouseRegion(
        cursor: _isEnabled
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _isEnabled ? _handleTap : null,
          child: content,
        ),
      ),
    );
  }
}
