import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveListTile].
class MaterialExpressiveListTile extends StatelessWidget {
  const MaterialExpressiveListTile({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.secondaryTrailing,
    this.showSplitDivider = false,
    this.onTap,
    this.onSecondaryTap,
    this.contentPadding = const EdgeInsets.fromLTRB(16, 8, 24, 8),
    this.enabled = true,
    super.key,
  }) : modalTitle = null,
       modalItemsBuilder = null,
       modalBuilder = null,
       modalMaxHeightFraction = 0.65,
       modalBackgroundColor = null,
       showModalDragHandle = true,
       showChevron = false;

  const MaterialExpressiveListTile.modal({
    required this.title,
    this.modalTitle,
    this.modalItemsBuilder,
    this.modalBuilder,
    this.subtitle,
    this.leading,
    this.trailing,
    this.showChevron = true,
    double maxHeightFraction = 0.65,
    this.modalBackgroundColor,
    bool showDragHandle = true,
    this.contentPadding = const EdgeInsets.fromLTRB(16, 8, 24, 8),
    this.enabled = true,
    super.key,
  }) : secondaryTrailing = null,
       showSplitDivider = false,
       onTap = null,
       onSecondaryTap = null,
       modalMaxHeightFraction = maxHeightFraction,
       showModalDragHandle = showDragHandle;

  final Widget title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final Widget? secondaryTrailing;
  final bool showSplitDivider;
  final VoidCallback? onTap;
  final VoidCallback? onSecondaryTap;
  final EdgeInsetsGeometry contentPadding;
  final bool enabled;
  final String? modalTitle;
  final List<Widget> Function(BuildContext modalContext)? modalItemsBuilder;
  final WidgetBuilder? modalBuilder;
  final double modalMaxHeightFraction;
  final Color? modalBackgroundColor;
  final bool showModalDragHandle;
  final bool showChevron;

  bool get _hasModal => modalItemsBuilder != null || modalBuilder != null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final effectiveOnTap = _hasModal
        ? () => showExpressiveModalBottomSheet<void>(
            context: context,
            title: modalTitle,
            itemsBuilder: modalItemsBuilder,
            builder: modalBuilder,
            maxHeightFraction: modalMaxHeightFraction,
            backgroundColor: modalBackgroundColor,
            showDragHandle: showModalDragHandle,
            designSystem: ExpressiveDesignSystem.material,
          )
        : onTap;

    final Widget? effectiveTrailing;
    if (showChevron) {
      final chevron = HugeIcon(
        icon: HugeIcons.strokeRoundedArrowRight01,
        size: 24,
        color: enabled
            ? colorScheme.onSurfaceVariant
            : colorScheme.onSurface.withValues(alpha: 0.38),
      );
      effectiveTrailing = trailing != null
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [trailing!, const SizedBox(width: 8), chevron],
            )
          : chevron;
    } else {
      effectiveTrailing = trailing;
    }

    Widget mainTile = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Padding(
        padding: contentPadding,
        child: Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 16)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultTextStyle(
                    style:
                        theme.textTheme.bodyLarge?.copyWith(
                          color: enabled
                              ? colorScheme.onSurface
                              : colorScheme.onSurface.withValues(alpha: 0.38),
                        ) ??
                        const TextStyle(),
                    child: title,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 3),
                    DefaultTextStyle(
                      style:
                          theme.textTheme.bodyMedium?.copyWith(
                            color: enabled
                                ? colorScheme.onSurfaceVariant
                                : colorScheme.onSurface.withValues(alpha: 0.38),
                          ) ??
                          const TextStyle(),
                      child: subtitle!,
                    ),
                  ],
                ],
              ),
            ),
            if (effectiveTrailing != null && !showSplitDivider) ...[
              const SizedBox(width: 12),
              effectiveTrailing,
            ],
          ],
        ),
      ),
    );

    if (effectiveOnTap != null && enabled) {
      mainTile = ExpressivePressable(onTap: effectiveOnTap, child: mainTile);
    }

    if (showSplitDivider && trailing != null && secondaryTrailing != null) {
      return IntrinsicHeight(
        child: Row(
          children: [
            Expanded(child: mainTile),
            if (trailing != null) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: trailing,
              ),
            ],
            VerticalDivider(
              width: 16,
              thickness: 1,
              indent: 12,
              endIndent: 12,
              color: colorScheme.outlineVariant.withValues(alpha: 0.4),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16, left: 4),
              child: Center(child: secondaryTrailing),
            ),
          ],
        ),
      );
    }

    return mainTile;
  }
}
