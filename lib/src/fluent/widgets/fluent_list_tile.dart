import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_modal_bottom_sheet.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_switch.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Elemento de lista análogo de Microsoft Fluent 2 Web con resaltado hover
/// sutil, tipografía limpia y soporte para modal o switch integrado.
class FluentListTile extends StatelessWidget {
  const new({
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.secondaryTrailing,
    this.showSplitDivider = false,
    this.onTap,
    this.onSecondaryTap,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 10,
    ),
    this.enabled = true,
    super.key,
  }) : _modalTitle = null,
       _modalItemsBuilder = null,
       _modalBuilder = null,
       _modalMaxHeightFraction = 0.65,
       _modalBackgroundColor = null,
       _showModalDragHandle = true,
       _showChevron = false;

  const new modal({
    required this.title,
    this._modalTitle,
    List<Widget> Function(BuildContext modalContext)? modalItemsBuilder,
    WidgetBuilder? modalBuilder,
    this.subtitle,
    this.leading,
    this.trailing,
    this._showChevron = true,
    double maxHeightFraction = 0.65,
    this._modalBackgroundColor,
    bool showDragHandle = true,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 10,
    ),
    this.enabled = true,
    super.key,
  }) : assert(
         modalItemsBuilder != null || modalBuilder != null,
         'Must provide either modalItemsBuilder or modalBuilder.',
       ),
       assert(
         maxHeightFraction > 0 && maxHeightFraction <= 1,
         'maxHeightFraction must be between 0 (exclusive) and 1 (inclusive).',
       ),
       secondaryTrailing = null,
       showSplitDivider = false,
       onTap = null,
       onSecondaryTap = null,
       _modalItemsBuilder = modalItemsBuilder,
       _modalBuilder = modalBuilder,
       _modalMaxHeightFraction = maxHeightFraction,
       _showModalDragHandle = showDragHandle;

  factory switchTile({
    required Widget title,
    required bool value,
    required ValueChanged<bool>? onChanged,
    Widget? subtitle,
    Widget? leading,
    VoidCallback? onTap,
    bool showChevronWithSwitch = false,
    EdgeInsetsGeometry contentPadding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 10,
    ),
    Key? key,
  }) {
    if (showChevronWithSwitch) {
      return FluentListTile(
        key: key,
        title: title,
        subtitle: subtitle,
        leading: leading,
        contentPadding: contentPadding,
        onTap: onTap,
        showSplitDivider: true,
        trailing: const HugeIcon(
          icon: HugeIcons.strokeRoundedArrowRight01,
          size: 18,
        ),
        secondaryTrailing: FluentSwitch(value: value, onChanged: onChanged),
      );
    }

    return FluentListTile(
      key: key,
      title: title,
      subtitle: subtitle,
      leading: leading,
      contentPadding: contentPadding,
      onTap: onChanged != null ? () => onChanged(!value) : null,
      trailing: FluentSwitch(value: value, onChanged: onChanged),
    );
  }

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
  final String? _modalTitle;
  final List<Widget> Function(BuildContext modalContext)? _modalItemsBuilder;
  final WidgetBuilder? _modalBuilder;
  final double _modalMaxHeightFraction;
  final Color? _modalBackgroundColor;
  final bool _showModalDragHandle;
  final bool _showChevron;

  bool get _hasModal => _modalItemsBuilder != null || _modalBuilder != null;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);

    final effectiveOnTap = _hasModal
        ? () => showFluentModalBottomSheet<void>(
            context: context,
            title: _modalTitle,
            itemsBuilder: _modalItemsBuilder,
            builder: _modalBuilder,
            maxHeightFraction: _modalMaxHeightFraction,
            backgroundColor: _modalBackgroundColor,
            showDragHandle: _showModalDragHandle,
          )
        : onTap;

    final Widget? effectiveTrailing;
    if (_showChevron) {
      final chevron = HugeIcon(
        icon: HugeIcons.strokeRoundedArrowRight01,
        size: 18,
        color: enabled
            ? fluent.neutralForeground2
            : fluent.neutralForegroundDisabled,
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

    Widget buildTileBody({required bool isHovered, required bool isPressed}) {
      final bg = isPressed
          ? fluent.subtleBackgroundPressed
          : isHovered
          ? fluent.subtleBackgroundHover
          : Colors.transparent;

      return Container(
        color: bg,
        padding: contentPadding,
        child: Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 14)],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultTextStyle(
                    style:
                        theme.textTheme.bodyLarge?.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: enabled
                              ? fluent.neutralForeground1
                              : fluent.neutralForegroundDisabled,
                        ) ??
                        const TextStyle(),
                    child: title,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    DefaultTextStyle(
                      style:
                          theme.textTheme.bodySmall?.copyWith(
                            fontSize: 12,
                            color: enabled
                                ? fluent.neutralForeground2
                                : fluent.neutralForegroundDisabled,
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
      );
    }

    final mainTile = effectiveOnTap != null && enabled
        ? FluentPressable(
            onTap: effectiveOnTap,
            builder: (context, isHovered, {required isPressed}) =>
                buildTileBody(isHovered: isHovered, isPressed: isPressed),
          )
        : buildTileBody(isHovered: false, isPressed: false);

    if (showSplitDivider && trailing != null && secondaryTrailing != null) {
      return IntrinsicHeight(
        child: Row(
          children: [
            Expanded(child: mainTile),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: trailing,
            ),
            VerticalDivider(
              width: 16,
              thickness: 1,
              indent: 10,
              endIndent: 10,
              color: fluent.neutralStroke2,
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
