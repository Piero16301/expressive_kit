import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveTopAppBar].
class MaterialExpressiveTopAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const MaterialExpressiveTopAppBar({required this.appBar, super.key});

  final ExpressiveTopAppBar appBar;

  @override
  Size get preferredSize =>
      Size.fromHeight(appBar.isLarge ? 136 : (appBar.toolbarHeight ?? 64));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bg = appBar.backgroundColor ?? Colors.transparent;

    var effectiveLeading = appBar.leading;
    if (effectiveLeading == null &&
        appBar.showBackButton &&
        Navigator.of(context).canPop()) {
      effectiveLeading = Padding(
        padding: const EdgeInsets.all(8),
        child: ExpressiveIconButton.circle(
          designSystem: ExpressiveDesignSystem.material,
          icon: const HugeIcon(icon: HugeIcons.strokeRoundedArrowLeft01),
          onPressed: appBar.onBack ?? () => Navigator.of(context).maybePop(),
        ),
      );
    }

    if (appBar.isLarge) {
      return ColoredBox(
        color: bg,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 4, 16, 8),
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
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text(
                    appBar.largeTitleText ?? '',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      color: colorScheme.onSurface,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return AppBar(
      title: appBar.title,
      leading: effectiveLeading,
      automaticallyImplyLeading:
          appBar.showBackButton && effectiveLeading == null,
      actions: appBar.actions,
      centerTitle: appBar.centerTitle,
      backgroundColor: bg,
      elevation: appBar.elevation,
      scrolledUnderElevation: 0,
      toolbarHeight: appBar.toolbarHeight ?? 64,
      titleSpacing: appBar.titleSpacing,
      titleTextStyle: theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w400,
        color: colorScheme.onSurface,
      ),
    );
  }
}
