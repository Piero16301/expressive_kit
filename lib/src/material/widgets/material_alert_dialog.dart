import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveAlertDialog].
class MaterialExpressiveAlertDialog extends StatelessWidget {
  const MaterialExpressiveAlertDialog({required this.dialog, super.key});

  final ExpressiveAlertDialog dialog;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = MaterialLocalizations.of(context);

    final effectiveConfirmLabel = dialog.confirmLabel ?? l10n.okButtonLabel;
    final effectiveCancelLabel = dialog.cancelLabel ?? l10n.cancelButtonLabel;
    final effectiveRadius = dialog.borderRadius ?? BorderRadius.circular(28);
    final effectiveMaxWidth =
        dialog.maxWidth ?? (dialog.isForm ? 480.0 : 400.0);

    final Widget? bodyContent =
        dialog.child ??
        (dialog.content != null
            ? Text(
                dialog.content!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              )
            : null);

    return AlertDialog(
      backgroundColor:
          dialog.backgroundColor ?? colorScheme.surfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: effectiveRadius),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      icon: dialog.icon != null
          ? Center(
              child: ExpressiveBadge(
                icon: dialog.icon!,
                size: 48,
                iconSize: 24,
                designSystem: ExpressiveDesignSystem.material,
                backgroundColor: dialog.isDestructive
                    ? colorScheme.errorContainer
                    : colorScheme.primaryContainer,
                foregroundColor: dialog.isDestructive
                    ? colorScheme.onErrorContainer
                    : colorScheme.onPrimaryContainer,
              ),
            )
          : null,
      title: Text(
        dialog.title,
        textAlign: dialog.icon != null ? TextAlign.center : TextAlign.start,
        style: theme.textTheme.headlineSmall?.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
      content: bodyContent != null
          ? ConstrainedBox(
              constraints: BoxConstraints(maxWidth: effectiveMaxWidth),
              child: SizedBox(
                width: dialog.isForm ? double.maxFinite : null,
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
              if (dialog.showCancelButton)
                Expanded(
                  child: ExpressiveButton(
                    size: ExpressiveButtonSize.small,
                    variant: dialog.cancelVariant,
                    designSystem: ExpressiveDesignSystem.material,
                    onPressed:
                        dialog.onCancel ??
                        () => Navigator.of(context).maybePop(),
                    label: effectiveCancelLabel,
                  ),
                ),
              Expanded(
                child: ExpressiveButton(
                  size: ExpressiveButtonSize.small,
                  variant: dialog.confirmVariant,
                  isLoading: dialog.isConfirmLoading,
                  designSystem: ExpressiveDesignSystem.material,
                  backgroundColor: dialog.isDestructive
                      ? colorScheme.error
                      : null,
                  foregroundColor: dialog.isDestructive
                      ? colorScheme.onError
                      : null,
                  onPressed: dialog.onConfirm,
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
