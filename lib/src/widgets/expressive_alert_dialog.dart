import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Muestra un [ExpressiveAlertDialog] con estilos Material 3 Expressive
/// (esquinas de 28dp, ancho adaptable para móvil/web/escritorio y botones
/// [ExpressiveButton]) o Microsoft Fluent 2 según [designSystem].
Future<T?> showExpressiveAlertDialog<T>({
  required BuildContext context,
  required String title,
  String? content,
  Widget? child,
  Widget? icon,
  VoidCallback? onConfirm,
  VoidCallback? onCancel,
  String? confirmLabel,
  String? cancelLabel,
  bool showCancelButton = true,
  bool isForm = false,
  bool isDestructive = false,
  bool isConfirmLoading = false,
  ExpressiveButtonVariant confirmVariant = ExpressiveButtonVariant.filled,
  ExpressiveButtonVariant cancelVariant = ExpressiveButtonVariant.outlined,
  double? maxWidth,
  Color? backgroundColor,
  BorderRadius? borderRadius,
  bool barrierDismissible = true,
  bool useRootNavigator = true,
  ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
}) {
  return switch (resolveDesignSystem(context, designSystem)) {
    ExpressiveDesignSystem.fluent => showFluentAlertDialog<T>(
      context: context,
      title: title,
      content: content,
      child: child,
      icon: icon,
      onConfirm: onConfirm,
      onCancel: onCancel,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      showCancelButton: showCancelButton,
      isForm: isForm,
      isDestructive: isDestructive,
      isConfirmLoading: isConfirmLoading,
      confirmVariant: confirmVariant,
      cancelVariant: cancelVariant,
      maxWidth: maxWidth,
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      barrierDismissible: barrierDismissible,
      useRootNavigator: useRootNavigator,
    ),
    ExpressiveDesignSystem.material ||
    ExpressiveDesignSystem.auto => showMaterialExpressiveAlertDialog<T>(
      context: context,
      title: title,
      content: content,
      child: child,
      icon: icon,
      onConfirm: onConfirm,
      onCancel: onCancel,
      confirmLabel: confirmLabel,
      cancelLabel: cancelLabel,
      showCancelButton: showCancelButton,
      isForm: isForm,
      isDestructive: isDestructive,
      isConfirmLoading: isConfirmLoading,
      confirmVariant: confirmVariant,
      cancelVariant: cancelVariant,
      maxWidth: maxWidth,
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      barrierDismissible: barrierDismissible,
      useRootNavigator: useRootNavigator,
    ),
  };
}

/// Diálogo de alerta adaptativo que renderiza Material 3 Expressive o
/// Microsoft Fluent 2 según [designSystem].
class ExpressiveAlertDialog extends StatelessWidget {
  const ExpressiveAlertDialog({
    required this.title,
    this.content,
    this.child,
    this.icon,
    this.onConfirm,
    this.onCancel,
    this.confirmLabel,
    this.cancelLabel,
    this.showCancelButton = true,
    this.isForm = false,
    this.isDestructive = false,
    this.isConfirmLoading = false,
    this.confirmVariant = ExpressiveButtonVariant.filled,
    this.cancelVariant = ExpressiveButtonVariant.outlined,
    this.maxWidth,
    this.backgroundColor,
    this.borderRadius,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  /// Título principal del diálogo.
  final String title;

  /// Texto descriptivo opcional cuando no se provee [child].
  final String? content;

  /// Contenido personalizado (por ejemplo un `Form` con
  /// [ExpressiveTextFormField]). Tiene prioridad sobre [content].
  final Widget? child;

  /// Icono opcional (se recomienda `HugeIcon`) mostrado arriba del título
  /// dentro de un [ExpressiveBadge].
  final Widget? icon;

  /// Callback de confirmación. Si es nulo, el botón de confirmación se muestra
  /// deshabilitado.
  final VoidCallback? onConfirm;

  /// Callback de cancelación. Si [onCancel] es nulo y [showCancelButton] es
  /// `true`, cierra el diálogo actual con `Navigator.maybePop`.
  final VoidCallback? onCancel;

  /// Etiqueta del botón de confirmación. Por defecto usa
  /// `MaterialLocalizations.of(context).okButtonLabel`.
  final String? confirmLabel;

  /// Etiqueta del botón de cancelación. Por defecto usa
  /// `MaterialLocalizations.of(context).cancelButtonLabel`.
  final String? cancelLabel;

  /// Si muestra el botón secundario de cancelación.
  final bool showCancelButton;

  /// Amplía el ancho máximo del contenido a `480dp` para acomodar formularios.
  final bool isForm;

  /// Aplica la paleta de error (`colorScheme.error`) a la acción principal y
  /// al badge del icono.
  final bool isDestructive;

  /// Muestra un indicador de carga dentro del botón de confirmación.
  final bool isConfirmLoading;

  /// Variante visual del botón de confirmación.
  final ExpressiveButtonVariant confirmVariant;

  /// Variante visual del botón de cancelación.
  final ExpressiveButtonVariant cancelVariant;

  /// Ancho máximo personalizado para pantallas grandes (web/escritorio).
  final double? maxWidth;

  /// Color de fondo personalizado del diálogo.
  final Color? backgroundColor;

  /// Radio de esquinas personalizado. Por defecto `28dp`.
  final BorderRadius? borderRadius;

  /// Sistema de diseño a utilizar. Por defecto detecta el SO automáticamente.
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentAlertDialog(
        title: title,
        content: content,
        icon: icon,
        onConfirm: onConfirm,
        onCancel: onCancel,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        showCancelButton: showCancelButton,
        isForm: isForm,
        isDestructive: isDestructive,
        isConfirmLoading: isConfirmLoading,
        confirmVariant: confirmVariant,
        cancelVariant: cancelVariant,
        maxWidth: maxWidth,
        backgroundColor: backgroundColor,
        borderRadius: borderRadius,
        child: child,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveAlertDialog(
        title: title,
        content: content,
        icon: icon,
        onConfirm: onConfirm,
        onCancel: onCancel,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        showCancelButton: showCancelButton,
        isForm: isForm,
        isDestructive: isDestructive,
        isConfirmLoading: isConfirmLoading,
        confirmVariant: confirmVariant,
        cancelVariant: cancelVariant,
        maxWidth: maxWidth,
        backgroundColor: backgroundColor,
        borderRadius: borderRadius,
        child: child,
      ),
    };
  }
}
