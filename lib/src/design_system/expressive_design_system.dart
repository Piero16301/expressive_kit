import 'package:material_ui/material_ui.dart';

/// Sistemas de diseño disponibles en [expressive_kit].
///
/// Por defecto ([auto]), cada componente detecta automáticamente el sistema
/// operativo en ejecución: usa [fluent] (Microsoft Fluent 2) en Windows y
/// [material] (Material 3 Expressive) en el resto de plataformas.
enum ExpressiveDesignSystem {
  /// Detección automática según el sistema operativo (`TargetPlatform.windows`
  /// usa [fluent]; el resto usa [material]).
  auto,

  /// Material 3 Expressive.
  material,

  /// Microsoft Fluent 2 para Windows / Web.
  fluent,
}

/// Proveedor heredado para configurar el [ExpressiveDesignSystem] de todo un
/// subárbol de widgets (útil para pruebas o vistas específicas).
class ExpressiveDesignSystemScope extends InheritedWidget {
  const ExpressiveDesignSystemScope({
    required this.designSystem,
    required super.child,
    super.key,
  });

  /// Sistema de diseño a aplicar en este subárbol.
  final ExpressiveDesignSystem designSystem;

  /// Obtiene el [ExpressiveDesignSystem] del ancestro más cercano, o `null` si
  /// no existe un [ExpressiveDesignSystemScope].
  static ExpressiveDesignSystem? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ExpressiveDesignSystemScope>()
        ?.designSystem;
  }

  /// Obtiene el [ExpressiveDesignSystem] del ancestro más cercano o retorna
  /// [ExpressiveDesignSystem.auto] si no existe.
  static ExpressiveDesignSystem of(BuildContext context) {
    return maybeOf(context) ?? ExpressiveDesignSystem.auto;
  }

  @override
  bool updateShouldNotify(ExpressiveDesignSystemScope oldWidget) {
    return designSystem != oldWidget.designSystem;
  }
}

/// Resuelve el sistema de diseño efectivo para un widget:
/// 1. Si [designSystem] es distinto de [ExpressiveDesignSystem.auto], lo usa.
/// 2. Si existe un [ExpressiveDesignSystemScope] distinto de `auto`, lo usa.
/// 3. Si `Theme.of(context).platform == TargetPlatform.windows`, usa [ExpressiveDesignSystem.fluent];
///    en caso contrario usa [ExpressiveDesignSystem.material].
ExpressiveDesignSystem resolveDesignSystem(
  BuildContext context, [
  ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
]) {
  if (designSystem != ExpressiveDesignSystem.auto) {
    return designSystem;
  }

  final scoped = ExpressiveDesignSystemScope.maybeOf(context);
  if (scoped != null && scoped != ExpressiveDesignSystem.auto) {
    return scoped;
  }

  return Theme.of(context).platform == TargetPlatform.windows
      ? ExpressiveDesignSystem.fluent
      : ExpressiveDesignSystem.material;
}
