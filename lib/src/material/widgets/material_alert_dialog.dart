import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de `showExpressiveAlertDialog`.
Future<T?> showMaterialExpressiveAlertDialog<T>({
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
    builder: (dialogContext) => MaterialExpressiveAlertDialog(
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
      child: child,
    ),
  );
}

/// Implementación Material 3 Expressive de [ExpressiveAlertDialog].
class MaterialExpressiveAlertDialog extends StatelessWidget {
  const MaterialExpressiveAlertDialog({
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
    final colorScheme = theme.colorScheme;
    final l10n = MaterialLocalizations.of(context);

    final effectiveConfirmLabel = confirmLabel ?? l10n.okButtonLabel;
    final effectiveCancelLabel = cancelLabel ?? l10n.cancelButtonLabel;
    final effectiveRadius = borderRadius ?? BorderRadius.circular(28);
    final effectiveMaxWidth = maxWidth ?? (isForm ? 480.0 : 400.0);

    final Widget? bodyContent =
        child ??
        (content != null
            ? Text(
                content!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              )
            : null);

    return AlertDialog(
      backgroundColor: backgroundColor ?? colorScheme.surfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: effectiveRadius),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      icon: icon != null
          ? Center(
              child: ExpressiveBadge(
                icon: icon!,
                size: 48,
                iconSize: 24,
                designSystem: ExpressiveDesignSystem.material,
                backgroundColor: isDestructive
                    ? colorScheme.errorContainer
                    : colorScheme.primaryContainer,
                foregroundColor: isDestructive
                    ? colorScheme.onErrorContainer
                    : colorScheme.onPrimaryContainer,
              ),
            )
          : null,
      title: Text(
        title,
        textAlign: icon != null ? TextAlign.center : TextAlign.start,
        style: theme.textTheme.headlineSmall?.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
      content: bodyContent != null
          ? ConstrainedBox(
              constraints: BoxConstraints(maxWidth: effectiveMaxWidth),
              child: SizedBox(
                width: isForm ? double.maxFinite : null,
                child: SingleChildScrollView(child: bodyContent),
              ),
            )
          : null,
      actions: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: effectiveMaxWidth),
          child: Row(
            spacing: 8,
            children: [
              if (showCancelButton)
                Expanded(
                  child: ExpressiveButton(
                    size: ExpressiveButtonSize.small,
                    variant: cancelVariant,
                    designSystem: ExpressiveDesignSystem.material,
                    onPressed:
                        onCancel ?? () => Navigator.of(context).maybePop(),
                    label: effectiveCancelLabel,
                  ),
                ),
              Expanded(
                child: ExpressiveButton(
                  size: ExpressiveButtonSize.small,
                  variant: confirmVariant,
                  isLoading: isConfirmLoading,
                  designSystem: ExpressiveDesignSystem.material,
                  backgroundColor: isDestructive ? colorScheme.error : null,
                  foregroundColor: isDestructive ? colorScheme.onError : null,
                  onPressed: onConfirm,
                  label: effectiveConfirmLabel,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
