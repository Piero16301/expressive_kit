import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_icon_button.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Barra superior análoga de Microsoft Fluent 2 Web con borde inferior sutil
/// `neutralStroke2` y botón de retroceso de 4px.
class FluentTopAppBar extends StatelessWidget implements PreferredSizeWidget {
  const FluentTopAppBar({
    required this.title,
    this.leading,
    this.actions,
    this.centerTitle = false,
    this.backgroundColor,
    this.elevation = 0,
    this.showBackButton = true,
    this.onBack,
    this.toolbarHeight,
    this.titleSpacing,
    super.key,
  }) : isLarge = false,
       largeTitleText = null;

  const FluentTopAppBar.large({
    required String titleText,
    this.leading,
    this.actions,
    this.backgroundColor,
    this.elevation = 0,
    this.showBackButton = true,
    this.onBack,
    this.toolbarHeight,
    this.titleSpacing,
    super.key,
  }) : isLarge = true,
       largeTitleText = titleText,
       title = null,
       centerTitle = false;

  final Widget? title;
  final String? largeTitleText;
  final Widget? leading;
  final List<Widget>? actions;
  final bool centerTitle;
  final Color? backgroundColor;
  final double elevation;
  final bool showBackButton;
  final VoidCallback? onBack;
  final bool isLarge;
  final double? toolbarHeight;
  final double? titleSpacing;

  @override
  Size get preferredSize =>
      Size.fromHeight(isLarge ? 112 : (toolbarHeight ?? 52));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final bg = backgroundColor ?? fluent.neutralBackground2;

    var effectiveLeading = leading;
    if (effectiveLeading == null &&
        showBackButton &&
        Navigator.of(context).canPop()) {
      effectiveLeading = Padding(
        padding: const EdgeInsets.all(6),
        child: FluentIconButton(
          icon: const HugeIcon(icon: HugeIcons.strokeRoundedArrowLeft01),
          onPressed: onBack ?? () => Navigator.of(context).maybePop(),
        ),
      );
    }

    if (isLarge) {
      return Container(
        decoration: BoxDecoration(
          color: bg,
          border: Border(
            bottom: BorderSide(color: fluent.neutralStroke2, width: 1),
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(children: [?effectiveLeading, const Spacer(), ...?actions]),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Text(
                    largeTitleText ?? '',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: fluent.neutralForeground1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: bg,
        border: Border(
          bottom: BorderSide(color: fluent.neutralStroke2, width: 1),
        ),
      ),
      child: AppBar(
        title: title,
        leading: effectiveLeading,
        automaticallyImplyLeading: showBackButton && effectiveLeading == null,
        actions: actions,
        centerTitle: centerTitle,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: toolbarHeight ?? 52,
        titleSpacing: titleSpacing,
        titleTextStyle: theme.textTheme.titleMedium?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: fluent.neutralForeground1,
        ),
      ),
    );
  }
}
