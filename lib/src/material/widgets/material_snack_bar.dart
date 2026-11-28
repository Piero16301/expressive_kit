import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveSnackBar].
abstract final class MaterialExpressiveSnackBar {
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
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isWideScreen = MediaQuery.sizeOf(context).width >= 600;

    final (defaultBg, defaultFg, defaultIconData) = switch (type) {
      ExpressiveSnackBarType.neutral => (
        colorScheme.inverseSurface,
        colorScheme.onInverseSurface,
        null,
      ),
      ExpressiveSnackBarType.info => (
        colorScheme.primaryContainer,
        colorScheme.onPrimaryContainer,
        HugeIcons.strokeRoundedInformationCircle,
      ),
      ExpressiveSnackBarType.success => (
        colorScheme.secondaryContainer,
        colorScheme.onSecondaryContainer,
        HugeIcons.strokeRoundedCheckmarkCircle02,
      ),
      ExpressiveSnackBarType.warning => (
        colorScheme.tertiaryContainer,
        colorScheme.onTertiaryContainer,
        HugeIcons.strokeRoundedNotification01,
      ),
      ExpressiveSnackBarType.error => (
        colorScheme.errorContainer,
        colorScheme.onErrorContainer,
        HugeIcons.strokeRoundedAlertCircle,
      ),
    };

    final effectiveBg = backgroundColor ?? defaultBg;
    final effectiveFg = foregroundColor ?? defaultFg;
    final effectiveActionColor =
        type == ExpressiveSnackBarType.neutral && foregroundColor == null
        ? colorScheme.inversePrimary
        : effectiveFg;
    final effectiveRadius = borderRadius ?? BorderRadius.circular(4);
    final hasTrailingAction =
        (actionLabel != null && onAction != null) || showCloseIcon;

    final Widget? leadingIcon = !showIcon
        ? null
        : icon ??
              (defaultIconData != null
                  ? HugeIcon(
                      icon: defaultIconData,
                      color: effectiveFg,
                      size: 22,
                    )
                  : null);

    return SnackBar(
      behavior: SnackBarBehavior.floating,
      showCloseIcon: false,
      duration: duration,
      elevation: 2,
      backgroundColor: effectiveBg,
      width: isWideScreen ? maxWidth : null,
      margin: isWideScreen ? null : const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: EdgeInsets.fromLTRB(16, 12, hasTrailingAction ? 8 : 16, 12),
      shape: RoundedRectangleBorder(borderRadius: effectiveRadius),
      content: Row(
        children: [
          if (leadingIcon != null) ...[
            IconTheme(
              data: IconThemeData(color: effectiveFg, size: 22),
              child: leadingIcon,
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null && title.isNotEmpty) ...[
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: effectiveFg,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                ],
                Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: effectiveFg,
                  ),
                ),
              ],
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(width: 8),
            ExpressivePressable(
              onTap: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                onAction();
              },
              borderRadius: BorderRadius.circular(999),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: Text(
                  actionLabel,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: effectiveActionColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
          if (showCloseIcon) ...[
            const SizedBox(width: 4),
            Semantics(
              button: true,
              label: MaterialLocalizations.of(context).closeButtonTooltip,
              child: ExpressivePressable(
                onTap: () =>
                    ScaffoldMessenger.of(context).hideCurrentSnackBar(),
                borderRadius: BorderRadius.circular(999),
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: HugeIcon(
                    icon: HugeIcons.strokeRoundedCancel01,
                    color: effectiveFg,
                    size: 18,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
