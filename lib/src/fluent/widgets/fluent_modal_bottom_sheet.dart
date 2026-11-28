import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_icon_button.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Muestra una hoja modal inferior / panel análogo de Microsoft Fluent 2 Web
/// con esquinas superiores de 12px (`radiusXLarge`), borde `neutralStroke2`,
/// sombra `shadow64` y botón de cierre en el encabezado.
Future<T?> showFluentModalBottomSheet<T>({
  required BuildContext context,
  String? title,
  List<Widget> Function(BuildContext modalContext)? itemsBuilder,
  WidgetBuilder? builder,
  bool showDragHandle = true,
  double maxHeightFraction = 0.65,
  Color? backgroundColor,
  EdgeInsetsGeometry padding = const EdgeInsets.symmetric(vertical: 16),
}) {
  assert(
    itemsBuilder != null || builder != null,
    'Must provide either itemsBuilder or builder.',
  );
  assert(
    maxHeightFraction > 0 && maxHeightFraction <= 1,
    'maxHeightFraction must be between 0 (exclusive) and 1 (inclusive).',
  );

  final theme = Theme.of(context);
  final fluent = FluentColors.of(context);
  final maxHeight = MediaQuery.sizeOf(context).height * maxHeightFraction;

  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (modalContext) {
      return ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor ?? fluent.neutralBackground1,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(FluentTokens.radiusXLarge),
            ),
            border: Border(
              top: BorderSide(color: fluent.neutralStroke2, width: 1),
              left: BorderSide(color: fluent.neutralStroke2, width: 1),
              right: BorderSide(color: fluent.neutralStroke2, width: 1),
            ),
            boxShadow: FluentTokens.shadow64(fluent.brightness),
          ),
          clipBehavior: Clip.antiAlias,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: padding,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (title != null && title.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: fluent.neutralForeground1,
                              ),
                            ),
                          ),
                          FluentIconButton(
                            icon: const HugeIcon(
                              icon: HugeIcons.strokeRoundedCancel01,
                            ),
                            onPressed: () => Navigator.of(modalContext).pop(),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Divider(
                      height: 1,
                      thickness: 1,
                      color: fluent.neutralStroke2,
                    ),
                    const SizedBox(height: 8),
                  ] else if (showDragHandle) ...[
                    Center(
                      child: Container(
                        width: 32,
                        height: 4,
                        decoration: BoxDecoration(
                          color: fluent.neutralStroke1,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  Flexible(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.zero,
                      child: builder != null
                          ? builder(modalContext)
                          : Column(
                              mainAxisSize: MainAxisSize.min,
                              children: itemsBuilder!(modalContext),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
