import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/widgets/expressive_snack_bar.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Muestra un [SnackBar] estilizado con Microsoft Fluent 2 Web (Toast /
/// MessageBar).
ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showFluentSnackBar({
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
}) {
  final messenger = ScaffoldMessenger.of(context);
  if (replaceCurrent) {
    messenger.hideCurrentSnackBar();
  }

  return messenger.showSnackBar(
    FluentSnackBar.build(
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
  );
}

/// Constructor de [SnackBar] análogo de Microsoft Fluent 2 Web (Toast):
/// esquinas de 8px (`radiusLarge`), borde de 1px y sombra `shadow16`.
abstract final class FluentSnackBar {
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
    final fluent = FluentColors.of(context);
    final isWideScreen = MediaQuery.sizeOf(context).width >= 600;
    final isDark = fluent.brightness == Brightness.dark;

    final (defaultBg, borderCol, accentCol, defaultIconData) = switch (type) {
      ExpressiveSnackBarType.neutral => (
        fluent.neutralBackground1,
        isDark ? fluent.neutralStroke2 : Colors.transparent,
        fluent.neutralForeground1,
        null,
      ),
      ExpressiveSnackBarType.info => (
        fluent.neutralBackground1,
        isDark ? fluent.neutralStroke2 : Colors.transparent,
        fluent.brandForeground,
        HugeIcons.strokeRoundedInformationCircle,
      ),
      ExpressiveSnackBarType.success => (
        isDark ? const Color(0xFF1A2E1A) : const Color(0xFFF1FAF1),
        isDark ? const Color(0xFF2E5C2E) : const Color(0xFF9FD89F),
        isDark ? const Color(0xFF6CCB5F) : const Color(0xFF107C10),
        HugeIcons.strokeRoundedCheckmarkCircle02,
      ),
      ExpressiveSnackBarType.warning => (
        isDark ? const Color(0xFF2E2514) : const Color(0xFFFFF9F0),
        isDark ? const Color(0xFF664E23) : const Color(0xFFF7D19C),
        isDark ? const Color(0xFFFCE100) : const Color(0xFF9D5D00),
        HugeIcons.strokeRoundedNotification01,
      ),
      ExpressiveSnackBarType.error => (
        isDark ? const Color(0xFF331A1D) : const Color(0xFFFDF3F4),
        isDark ? const Color(0xFF753037) : const Color(0xFFF1BBBC),
        fluent.dangerBackground,
        HugeIcons.strokeRoundedAlertCircle,
      ),
    };

    final effectiveBg = backgroundColor ?? defaultBg;
    final effectiveFg = foregroundColor ?? fluent.neutralForeground1;
    final effectiveRadius =
        borderRadius ?? BorderRadius.circular(FluentTokens.radiusMedium);

    final leadingIcon = !showIcon
        ? null
        : icon ??
              (defaultIconData != null
                  ? HugeIcon(
                      icon: defaultIconData,
                      color: foregroundColor ?? accentCol,
                      size: 20,
                    )
                  : null);

    final actionColor =
        foregroundColor ??
        (type == ExpressiveSnackBarType.neutral ||
                type == ExpressiveSnackBarType.info
            ? fluent.brandForeground
            : accentCol);
    final closeColor =
        foregroundColor ??
        (type == ExpressiveSnackBarType.neutral ||
                type == ExpressiveSnackBarType.info
            ? fluent.neutralForeground2
            : accentCol);

    return SnackBar(
      behavior: SnackBarBehavior.floating,
      showCloseIcon: false,
      duration: duration,
      elevation: 0,
      backgroundColor: Colors.transparent,
      clipBehavior: Clip.none,
      shape: RoundedRectangleBorder(borderRadius: effectiveRadius),
      width: isWideScreen ? maxWidth : null,
      margin: isWideScreen ? null : const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: EdgeInsets.zero,
      content: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: effectiveBg,
          borderRadius: effectiveRadius,
          border: borderCol == Colors.transparent
              ? null
              : Border.all(color: borderCol, width: 1),
          boxShadow: FluentTokens.shadow8(fluent.brightness),
        ),
        child: Row(
          children: [
            if (leadingIcon != null) ...[
              IconTheme(
                data: IconThemeData(
                  color: foregroundColor ?? accentCol,
                  size: 20,
                ),
                child: leadingIcon,
              ),
              const SizedBox(width: 10),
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
                        fontSize: 14,
                        color: effectiveFg,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                  ],
                  Text(
                    message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      color: effectiveFg,
                    ),
                  ),
                ],
              ),
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(width: 8),
              FluentPressable(
                onTap: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  onAction();
                },
                builder: (context, isHovered, {required isPressed}) =>
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: actionColor.withValues(
                          alpha: isPressed
                              ? (isDark ? 0.30 : 0.24)
                              : isHovered
                              ? (isDark ? 0.22 : 0.16)
                              : (isDark ? 0.14 : 0.08),
                        ),
                        borderRadius: BorderRadius.circular(
                          FluentTokens.radiusMedium,
                        ),
                      ),
                      child: Text(
                        actionLabel,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontSize: 13,
                          color: actionColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
              ),
            ],
            if (showCloseIcon) ...[
              const SizedBox(width: 6),
              Semantics(
                button: true,
                label: MaterialLocalizations.of(context).closeButtonTooltip,
                child: FluentPressable(
                  onTap: () =>
                      ScaffoldMessenger.of(context).hideCurrentSnackBar(),
                  builder: (context, isHovered, {required isPressed}) =>
                      Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: closeColor.withValues(
                            alpha: isPressed
                                ? (isDark ? 0.28 : 0.20)
                                : isHovered
                                ? (isDark ? 0.20 : 0.14)
                                : (isDark ? 0.12 : 0.06),
                          ),
                          borderRadius: BorderRadius.circular(
                            FluentTokens.radiusMedium,
                          ),
                        ),
                        child: Center(
                          child: HugeIcon(
                            icon: HugeIcons.strokeRoundedCancel01,
                            color: closeColor,
                            size: 14,
                          ),
                        ),
                      ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
