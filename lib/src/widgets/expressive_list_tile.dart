import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Badge circular icónico adaptativo que renderiza Material 3 Expressive o
/// Microsoft Fluent 2 según [designSystem].
class ExpressiveBadge extends StatelessWidget {
  const ExpressiveBadge({
    required this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.size = 40,
    this.iconSize = 20,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  final Widget icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double size;
  final double iconSize;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentBadge(
        icon: icon,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        size: size,
        iconSize: iconSize,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveBadge(
        icon: icon,
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        size: size,
        iconSize: iconSize,
      ),
    };
  }
}

/// Elemento de lista (ListTile) adaptativo que renderiza Material 3 Expressive
/// o Microsoft Fluent 2 según [designSystem].
class ExpressiveListTile extends StatelessWidget {
  const ExpressiveListTile({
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
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : _modalTitle = null,
       _modalItemsBuilder = null,
       _modalBuilder = null,
       _modalMaxHeightFraction = 0.65,
       _modalBackgroundColor = null,
       _showModalDragHandle = true,
       _showChevron = false;

  /// Constructor que abre automáticamente un [showExpressiveModalBottomSheet]
  /// al tocar el elemento. Ideal para filas de configuración agrupadas dentro
  /// de un [ExpressiveCardGroup].
  const ExpressiveListTile.modal({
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
    this.contentPadding = const EdgeInsets.fromLTRB(16, 8, 24, 8),
    this.enabled = true,
    this.designSystem = ExpressiveDesignSystem.auto,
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

  /// Constructor con switch integrado en la posición trailing.
  factory ExpressiveListTile.switchTile({
    required Widget title,
    required bool value,
    required ValueChanged<bool>? onChanged,
    Widget? subtitle,
    Widget? leading,
    VoidCallback? onTap,
    bool showChevronWithSwitch = false,
    EdgeInsetsGeometry contentPadding = const EdgeInsets.fromLTRB(16, 8, 24, 8),
    ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
    Key? key,
  }) {
    if (showChevronWithSwitch) {
      return ExpressiveListTile(
        key: key,
        title: title,
        subtitle: subtitle,
        leading: leading,
        contentPadding: contentPadding,
        onTap: onTap,
        showSplitDivider: true,
        designSystem: designSystem,
        trailing: const HugeIcon(
          icon: HugeIcons.strokeRoundedArrowRight01,
          size: 20,
        ),
        secondaryTrailing: ExpressiveSwitch(
          value: value,
          onChanged: onChanged,
          designSystem: designSystem,
        ),
      );
    }

    return ExpressiveListTile(
      key: key,
      title: title,
      subtitle: subtitle,
      leading: leading,
      contentPadding: contentPadding,
      designSystem: designSystem,
      onTap: onChanged != null ? () => onChanged(!value) : null,
      trailing: ExpressiveSwitch(
        value: value,
        onChanged: onChanged,
        designSystem: designSystem,
      ),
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
  final ExpressiveDesignSystem designSystem;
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
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent =>
        _hasModal
            ? FluentListTile.modal(
                title: title,
                modalTitle: _modalTitle,
                modalItemsBuilder: _modalItemsBuilder,
                modalBuilder: _modalBuilder,
                subtitle: subtitle,
                leading: leading,
                trailing: trailing,
                showChevron: _showChevron,
                maxHeightFraction: _modalMaxHeightFraction,
                modalBackgroundColor: _modalBackgroundColor,
                showDragHandle: _showModalDragHandle,
                contentPadding: contentPadding,
                enabled: enabled,
              )
            : FluentListTile(
                title: title,
                subtitle: subtitle,
                leading: leading,
                trailing: trailing,
                secondaryTrailing: secondaryTrailing,
                showSplitDivider: showSplitDivider,
                onTap: onTap,
                onSecondaryTap: onSecondaryTap,
                contentPadding: contentPadding,
                enabled: enabled,
              ),
      ExpressiveDesignSystem.material || ExpressiveDesignSystem.auto =>
        _hasModal
            ? MaterialExpressiveListTile.modal(
                title: title,
                modalTitle: _modalTitle,
                modalItemsBuilder: _modalItemsBuilder,
                modalBuilder: _modalBuilder,
                subtitle: subtitle,
                leading: leading,
                trailing: trailing,
                showChevron: _showChevron,
                maxHeightFraction: _modalMaxHeightFraction,
                modalBackgroundColor: _modalBackgroundColor,
                showDragHandle: _showModalDragHandle,
                contentPadding: contentPadding,
                enabled: enabled,
              )
            : MaterialExpressiveListTile(
                title: title,
                subtitle: subtitle,
                leading: leading,
                trailing: trailing,
                secondaryTrailing: secondaryTrailing,
                showSplitDivider: showSplitDivider,
                onTap: onTap,
                onSecondaryTap: onSecondaryTap,
                contentPadding: contentPadding,
                enabled: enabled,
              ),
    };
  }
}
