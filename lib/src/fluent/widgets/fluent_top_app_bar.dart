import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_icon_button.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:expressive_kit/src/widgets/expressive_top_app_bar.dart';
import 'package:material_ui/material_ui.dart';

/// Barra superior análoga de Microsoft Fluent 2 Web con borde inferior sutil
/// `neutralStroke2` y botón de retroceso de 4px.
class FluentTopAppBar extends StatelessWidget implements PreferredSizeWidget {
  const FluentTopAppBar({required this.appBar, super.key});

  final ExpressiveTopAppBar appBar;

  @override
  Size get preferredSize =>
      Size.fromHeight(appBar.isLarge ? 112 : (appBar.toolbarHeight ?? 52));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final bg = appBar.backgroundColor ?? fluent.neutralBackground2;

    var effectiveLeading = appBar.leading;
    if (effectiveLeading == null &&
        appBar.showBackButton &&
        Navigator.of(context).canPop()) {
      effectiveLeading = Padding(
        padding: const EdgeInsets.all(6),
        child: FluentIconButton(
          icon: const HugeIcon(icon: HugeIcons.strokeRoundedArrowLeft01),
          onPressed: appBar.onBack ?? () => Navigator.of(context).maybePop(),
        ),
      );
    }

    if (appBar.isLarge) {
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
                Row(
                  children: [
                    ?effectiveLeading,
                    const Spacer(),
                    ...?appBar.actions,
                  ],
                ),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Text(
                    appBar.largeTitleText ?? '',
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
        title: appBar.title,
        leading: effectiveLeading,
        automaticallyImplyLeading:
            appBar.showBackButton && effectiveLeading == null,
        actions: appBar.actions,
        centerTitle: appBar.centerTitle,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: appBar.toolbarHeight ?? 52,
        titleSpacing: appBar.titleSpacing,
        titleTextStyle: theme.textTheme.titleMedium?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: fluent.neutralForeground1,
        ),
      ),
    );
  }
}
