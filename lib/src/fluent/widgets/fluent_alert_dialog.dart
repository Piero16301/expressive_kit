import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_badge.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_button.dart';
import 'package:expressive_kit/src/widgets/expressive_alert_dialog.dart';
import 'package:material_ui/material_ui.dart';

/// Diálogo de alerta análogo de Microsoft Fluent 2 Web con esquinas de 8px,
/// sombra `shadow64`, título alineado a la izquierda y botones alineados a la
/// derecha.
class FluentAlertDialog extends StatelessWidget {
  const FluentAlertDialog({required this.dialog, super.key});

  final ExpressiveAlertDialog dialog;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final l10n = MaterialLocalizations.of(context);

    final effectiveConfirmLabel = dialog.confirmLabel ?? l10n.okButtonLabel;
    final effectiveCancelLabel = dialog.cancelLabel ?? l10n.cancelButtonLabel;
    final effectiveRadius =
        dialog.borderRadius ?? BorderRadius.circular(FluentTokens.radiusLarge);
    final effectiveMaxWidth =
        dialog.maxWidth ?? (dialog.isForm ? 520.0 : 440.0);

    final Widget? bodyContent =
        dialog.child ??
        (dialog.content != null
            ? Text(
                dialog.content!,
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
            color: dialog.backgroundColor ?? fluent.neutralBackground1,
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
                  if (dialog.icon != null) ...[
                    FluentBadge(
                      icon: dialog.icon!,
                      size: 36,
                      iconSize: 18,
                      backgroundColor: dialog.isDestructive
                          ? fluent.dangerBackground.withValues(alpha: 0.14)
                          : fluent.brandBackgroundTint,
                      foregroundColor: dialog.isDestructive
                          ? fluent.dangerBackground
                          : fluent.brandForeground,
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: Text(
                      dialog.title,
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
                  if (dialog.showCancelButton) ...[
                    ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 96),
                      child: FluentButton(
                        variant: dialog.cancelVariant,
                        onPressed:
                            dialog.onCancel ??
                            () => Navigator.of(context).maybePop(),
                        label: effectiveCancelLabel,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 96),
                    child: FluentButton(
                      variant: dialog.confirmVariant,
                      isLoading: dialog.isConfirmLoading,
                      backgroundColor: dialog.isDestructive
                          ? fluent.dangerBackground
                          : null,
                      foregroundColor: dialog.isDestructive
                          ? fluent.dangerForeground
                          : null,
                      onPressed: dialog.onConfirm,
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
