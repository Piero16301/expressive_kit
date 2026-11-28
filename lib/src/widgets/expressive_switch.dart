import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Interruptor adaptativo que renderiza Material 3 Expressive o Microsoft
/// Fluent 2 según [designSystem].
class ExpressiveSwitch extends StatelessWidget {
  const ExpressiveSwitch({
    required this.value,
    required this.onChanged,
    this.activeThumbIcon,
    this.inactiveThumbIcon,
    this.activeTrackColor,
    this.inactiveTrackColor,
    this.activeThumbColor,
    this.inactiveThumbColor,
    this.showIcons = true,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final Widget? activeThumbIcon;
  final Widget? inactiveThumbIcon;
  final Color? activeTrackColor;
  final Color? inactiveTrackColor;
  final Color? activeThumbColor;
  final Color? inactiveThumbColor;
  final bool showIcons;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentSwitch(
        value: value,
        onChanged: onChanged,
        activeThumbIcon: activeThumbIcon,
        inactiveThumbIcon: inactiveThumbIcon,
        activeTrackColor: activeTrackColor,
        inactiveTrackColor: inactiveTrackColor,
        activeThumbColor: activeThumbColor,
        inactiveThumbColor: inactiveThumbColor,
        showIcons: showIcons,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveSwitch(
        value: value,
        onChanged: onChanged,
        activeThumbIcon: activeThumbIcon,
        inactiveThumbIcon: inactiveThumbIcon,
        activeTrackColor: activeTrackColor,
        inactiveTrackColor: inactiveTrackColor,
        activeThumbColor: activeThumbColor,
        inactiveThumbColor: inactiveThumbColor,
        showIcons: showIcons,
      ),
    };
  }
}
