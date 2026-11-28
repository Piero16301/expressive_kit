import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Componente Split Button adaptativo que renderiza Material 3 Expressive o
/// Microsoft Fluent 2 según [designSystem].
class ExpressiveSplitButton extends StatelessWidget {
  const ExpressiveSplitButton({
    required this.label,
    required this.onPressed,
    required this.onTrailingPressed,
    this.variant = ExpressiveButtonVariant.filled,
    this.size = ExpressiveButtonSize.medium,
    this.leadingIcon,
    this.trailingIcon = const HugeIcon(
      icon: HugeIcons.strokeRoundedArrowDown01,
    ),
    this.borderRadius,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final VoidCallback? onTrailingPressed;
  final ExpressiveButtonVariant variant;
  final ExpressiveButtonSize size;
  final Widget? leadingIcon;
  final Widget trailingIcon;
  final BorderRadius? borderRadius;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentSplitButton(
        label: label,
        onPressed: onPressed,
        onTrailingPressed: onTrailingPressed,
        variant: variant,
        size: size,
        leadingIcon: leadingIcon,
        trailingIcon: trailingIcon,
        borderRadius: borderRadius,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveSplitButton(
        label: label,
        onPressed: onPressed,
        onTrailingPressed: onTrailingPressed,
        variant: variant,
        size: size,
        leadingIcon: leadingIcon,
        trailingIcon: trailingIcon,
        borderRadius: borderRadius,
      ),
    };
  }
}
