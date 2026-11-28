import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Slider adaptativo que renderiza Material 3 Expressive o Microsoft Fluent 2
/// según [designSystem].
class ExpressiveSlider extends StatelessWidget {
  const ExpressiveSlider({
    required this.value,
    required this.onChanged,
    this.onChangeStart,
    this.onChangeEnd,
    this.min = 0.0,
    this.max = 1.0,
    this.divisions,
    this.step,
    this.title,
    this.subtitle,
    this.showSteppers = true,
    this.activeColor,
    this.inactiveColor,
    this.thumbColor,
    this.trackHeight = 16.0,
    this.thumbWidth = 4.0,
    this.thumbHeight = 44.0,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  }) : assert(min <= max, 'min must be less than or equal to max'),
       assert(
         value >= min && value <= max,
         'value must be between min and max',
       ),
       assert(step == null || step > 0, 'step must be greater than 0'),
       assert(
         divisions != null || step == null,
         'step cannot be provided when divisions is null',
       );

  final double value;
  final ValueChanged<double>? onChanged;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;
  final double min;
  final double max;
  final int? divisions;
  final double? step;
  final String? title;
  final String? subtitle;
  final bool showSteppers;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? thumbColor;
  final double trackHeight;
  final double thumbWidth;
  final double thumbHeight;
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentSlider(
        value: value,
        onChanged: onChanged,
        onChangeStart: onChangeStart,
        onChangeEnd: onChangeEnd,
        min: min,
        max: max,
        divisions: divisions,
        step: step,
        title: title,
        subtitle: subtitle,
        showSteppers: showSteppers,
        activeColor: activeColor,
        inactiveColor: inactiveColor,
        thumbColor: thumbColor,
        trackHeight: trackHeight,
        thumbWidth: thumbWidth,
        thumbHeight: thumbHeight,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveSlider(
        value: value,
        onChanged: onChanged,
        onChangeStart: onChangeStart,
        onChangeEnd: onChangeEnd,
        min: min,
        max: max,
        divisions: divisions,
        step: step,
        title: title,
        subtitle: subtitle,
        showSteppers: showSteppers,
        activeColor: activeColor,
        inactiveColor: inactiveColor,
        thumbColor: thumbColor,
        trackHeight: trackHeight,
        thumbWidth: thumbWidth,
        thumbHeight: thumbHeight,
      ),
    };
  }
}
