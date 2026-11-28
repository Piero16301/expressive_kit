import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_badge.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_button.dart';
import 'package:expressive_kit/src/widgets/expressive_button.dart';
import 'package:material_ui/material_ui.dart';

/// Muestra un [FluentAlertDialog] con estilos Microsoft Fluent 2 Web
/// (esquinas de 8px, sombra `shadow64`, borde `neutralStroke2` y botones
/// [FluentButton]).
Future<T?> showFluentAlertDialog<T>({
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
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    useRootNavigator: useRootNavigator,
    builder: (dialogContext) => FluentAlertDialog(
      title: title,
      content: content,
      icon: icon,
      onConfirm: onConfirm ?? () => Navigator.of(dialogContext).pop(true),
      onCancel: onCancel ?? () => Navigator.of(dialogContext).pop(false),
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
    ),
  );
}

/// Diálogo de alerta análogo de Microsoft Fluent 2 Web con esquinas de 8px,
/// sombra `shadow64`, título alineado a la izquierda y botones alineados a la
/// derecha.
class FluentAlertDialog extends StatelessWidget {
  const FluentAlertDialog({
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
    super.key,
  });

  final String title;
  final String? content;
  final Widget? child;
  final Widget? icon;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final String? confirmLabel;
  final String? cancelLabel;
  final bool showCancelButton;
  final bool isForm;
  final bool isDestructive;
  final bool isConfirmLoading;
  final ExpressiveButtonVariant confirmVariant;
  final ExpressiveButtonVariant cancelVariant;
  final double? maxWidth;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final l10n = MaterialLocalizations.of(context);

    final effectiveConfirmLabel = confirmLabel ?? l10n.okButtonLabel;
    final effectiveCancelLabel = cancelLabel ?? l10n.cancelButtonLabel;
    final effectiveRadius =
        borderRadius ?? BorderRadius.circular(FluentTokens.radiusLarge);
    final effectiveMaxWidth = maxWidth ?? (isForm ? 520.0 : 440.0);

    final Widget? bodyContent =
        child ??
        (content != null
            ? Text(
                content!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  height: 20 / 14,
                  color: fluent.neutralForeground1,
                ),
              )
            : null);

    final isDark = fluent.brightness == Brightness.dark;

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: effectiveMaxWidth),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: backgroundColor ?? fluent.neutralBackground1,
            borderRadius: effectiveRadius,
            border: isDark
                ? Border.all(color: fluent.neutralStroke2, width: 1)
                : null,
            boxShadow: FluentTokens.shadow64(fluent.brightness),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  if (icon != null) ...[
                    FluentBadge(
                      icon: icon!,
                      size: 36,
                      iconSize: 18,
                      backgroundColor: isDestructive
                          ? fluent.dangerBackground.withValues(alpha: 0.14)
                          : fluent.brandBackgroundTint,
                      foregroundColor: isDestructive
                          ? fluent.dangerBackground
                          : fluent.brandForeground,
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: fluent.neutralForeground1,
                      ),
                    ),
                  ),
                ],
              ),
              if (bodyContent != null) ...[
                const SizedBox(height: 12),
                Flexible(child: SingleChildScrollView(child: bodyContent)),
              ],
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (showCancelButton) ...[
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 96),
                      child: FluentButton(
                        variant: cancelVariant,
                        onPressed:
                            onCancel ?? () => Navigator.of(context).maybePop(),
                        label: effectiveCancelLabel,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 96),
                    child: FluentButton(
                      variant: confirmVariant,
                      isLoading: isConfirmLoading,
                      backgroundColor: isDestructive
                          ? fluent.dangerBackground
                          : null,
                      foregroundColor: isDestructive
                          ? fluent.dangerForeground
                          : null,
                      onPressed: onConfirm,
                      label: effectiveConfirmLabel,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
