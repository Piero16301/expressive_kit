import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Variantes semánticas de color e icono para [ExpressiveSnackBar].
enum ExpressiveSnackBarType { neutral, info, success, warning, error }

/// Muestra un [SnackBar] estilizado con Material 3 Expressive o Microsoft
/// Fluent 2 según [designSystem].
ScaffoldFeatureController<SnackBar, SnackBarClosedReason>
showExpressiveSnackBar({
  required BuildContext context,
  required String message,
  String? title,
  ExpressiveSnackBarType type = ExpressiveSnackBarType.neutral,
  Widget? icon,
  bool showIcon = true,
  String? actionLabel,
  VoidCallback? onAction,
  bool showCloseIcon = false,
  Duration duration = const Duration(seconds: 4),
  double maxWidth = 420,
  Color? backgroundColor,
  Color? foregroundColor,
  BorderRadius? borderRadius,
  bool replaceCurrent = true,
  ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
}) {
  final messenger = ScaffoldMessenger.of(context);
  if (replaceCurrent) {
    messenger.hideCurrentSnackBar();
  }

  return messenger.showSnackBar(
    ExpressiveSnackBar.build(
      context: context,
      message: message,
      title: title,
      type: type,
      icon: icon,
      showIcon: showIcon,
      actionLabel: actionLabel,
      onAction: onAction,
      showCloseIcon: showCloseIcon,
      duration: duration,
      maxWidth: maxWidth,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      borderRadius: borderRadius,
      designSystem: designSystem,
    ),
  );
}

/// Constructor de [SnackBar] con diseño Material 3 Expressive o Fluent 2.
abstract final class ExpressiveSnackBar {
  /// Construye un [SnackBar] listo para pasarse a `ScaffoldMessenger`.
  static SnackBar build({
    required BuildContext context,
    required String message,
    String? title,
    ExpressiveSnackBarType type = ExpressiveSnackBarType.neutral,
    Widget? icon,
    bool showIcon = true,
    String? actionLabel,
    VoidCallback? onAction,
    bool showCloseIcon = false,
    Duration duration = const Duration(seconds: 4),
    double maxWidth = 420,
    Color? backgroundColor,
    Color? foregroundColor,
    BorderRadius? borderRadius,
    ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
  }) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentSnackBar.build(
        context: context,
        message: message,
        title: title,
        type: type,
        icon: icon,
        showIcon: showIcon,
        actionLabel: actionLabel,
        onAction: onAction,
        showCloseIcon: showCloseIcon,
        duration: duration,
        maxWidth: maxWidth,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        borderRadius: borderRadius,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveSnackBar.build(
        context: context,
        message: message,
        title: title,
        type: type,
        icon: icon,
        showIcon: showIcon,
        actionLabel: actionLabel,
        onAction: onAction,
        showCloseIcon: showCloseIcon,
        duration: duration,
        maxWidth: maxWidth,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        borderRadius: borderRadius,
      ),
    };
  }
}
