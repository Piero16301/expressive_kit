import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Muestra una hoja modal inferior de Material 3 Expressive (28dp) o
/// Microsoft Fluent 2 según [designSystem].
Future<T?> showExpressiveModalBottomSheet<T>({
  required BuildContext context,
  String? title,
  List<Widget> Function(BuildContext modalContext)? itemsBuilder,
  WidgetBuilder? builder,
  bool showDragHandle = true,
  double maxHeightFraction = 0.65,
  Color? backgroundColor,
  EdgeInsetsGeometry padding = const EdgeInsets.symmetric(vertical: 20),
  ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
}) {
  return switch (resolveDesignSystem(context, designSystem)) {
    ExpressiveDesignSystem.fluent => showFluentModalBottomSheet<T>(
      context: context,
      title: title,
      itemsBuilder: itemsBuilder,
      builder: builder,
      showDragHandle: showDragHandle,
      maxHeightFraction: maxHeightFraction,
      backgroundColor: backgroundColor,
      padding: padding,
    ),
    ExpressiveDesignSystem.material ||
    ExpressiveDesignSystem.auto => showMaterialExpressiveModalBottomSheet<T>(
      context: context,
      title: title,
      itemsBuilder: itemsBuilder,
      builder: builder,
      showDragHandle: showDragHandle,
      maxHeightFraction: maxHeightFraction,
      backgroundColor: backgroundColor,
      padding: padding,
    ),
  };
}
