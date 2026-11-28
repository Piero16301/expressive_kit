import 'package:expressive_kit/src/fluent/theme/fluent_pressable.dart';
import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Barra de búsqueda (SearchBox) análoga de Microsoft Fluent 2 Web con
/// esquinas de 4px, borde `neutralStroke1` y línea inferior de acento al
/// enfocar.
class FluentSearchBar extends StatefulWidget {
  const FluentSearchBar({
    this.hintText = 'Buscar ajustes',
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.leading = const HugeIcon(icon: HugeIcons.strokeRoundedSearch01),
    this.trailing,
    this.height = 36,
    this.backgroundColor,
    this.foregroundColor,
    this.readOnly = false,
    this.autoFocus = false,
    this.margin = const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    super.key,
  });

  final String hintText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final Widget? leading;
  final Widget? trailing;
  final double height;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool readOnly;
  final bool autoFocus;
  final EdgeInsetsGeometry margin;

  @override
  State<FluentSearchBar> createState() => _FluentSearchBarState();
}

class _FluentSearchBarState extends State<FluentSearchBar> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (mounted) {
      setState(() => _isFocused = _focusNode.hasFocus);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final bg = widget.backgroundColor ?? fluent.neutralBackground1;
    final fg = widget.foregroundColor ?? fluent.neutralForeground2;
    final effectiveHeight = widget.height == 56 ? 36.0 : widget.height;
    final radius = BorderRadius.circular(FluentTokens.radiusMedium);

    Widget buildBox({bool isHovered = false}) {
      return Container(
        height: effectiveHeight,
        margin: widget.margin,
        decoration: BoxDecoration(
          color: isHovered ? fluent.neutralBackground1Hover : bg,
          borderRadius: radius,
          border: Border.all(
            color: isHovered
                ? fluent.neutralStroke1Hover
                : fluent.neutralStroke1,
            width: 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    if (widget.leading != null) ...[
                      IconTheme(
                        data: IconThemeData(color: fg, size: 18),
                        child: widget.leading!,
                      ),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: widget.readOnly
                          ? Text(
                              widget.hintText,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 14,
                                color: fluent.neutralForeground4,
                              ),
                            )
                          : TextField(
                              focusNode: _focusNode,
                              controller: widget.controller,
                              onChanged: widget.onChanged,
                              onSubmitted: widget.onSubmitted,
                              onTap: widget.onTap,
                              autofocus: widget.autoFocus,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 14,
                                color: fluent.neutralForeground1,
                              ),
                              decoration: InputDecoration(
                                isDense: true,
                                hintText: widget.hintText,
                                hintStyle: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 14,
                                  color: fluent.neutralForeground4,
                                ),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                    ),
                    if (widget.trailing != null) ...[
                      const SizedBox(width: 8),
                      IconTheme(
                        data: IconThemeData(color: fg, size: 18),
                        child: widget.trailing!,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: AnimatedContainer(
                duration: ExpressiveMotion.durationShort,
                curve: ExpressiveMotion.emphasized,
                height: _isFocused ? 2 : 1,
                color: _isFocused
                    ? fluent.brandBackground
                    : fluent.neutralStrokeAccessible,
              ),
            ),
          ],
        ),
      );
    }

    if (widget.readOnly && widget.onTap != null) {
      return FluentPressable(
        onTap: widget.onTap,
        builder: (context, isHovered, isPressed) =>
            buildBox(isHovered: isHovered),
      );
    }

    return buildBox();
  }
}
