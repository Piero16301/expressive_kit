import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveRadioButton] (sin física
/// de resorte).
class MaterialExpressiveRadioButton<T> extends StatelessWidget {
  const MaterialExpressiveRadioButton({
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.label,
    this.subtitle,
    this.activeColor,
    this.inactiveColor,
    this.toggleable = false,
    this.isError = false,
    super.key,
  });

  final T value;
  final T? groupValue;
  final ValueChanged<T?>? onChanged;
  final String? label;
  final String? subtitle;
  final Color? activeColor;
  final Color? inactiveColor;
  final bool toggleable;
  final bool isError;

  bool get _isSelected => value == groupValue;
  bool get _isEnabled => onChanged != null;

  void _handleTap() {
    if (!_isEnabled) return;
    if (_isSelected) {
      if (toggleable) {
        onChanged!(null);
      }
    } else {
      onChanged!(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final selectedColor = isError
        ? colorScheme.error
        : (activeColor ?? colorScheme.primary);
    final unselectedColor = isError
        ? colorScheme.error
        : (inactiveColor ?? colorScheme.onSurfaceVariant);

    final effectiveRingColor = !_isEnabled
        ? colorScheme.onSurface.withValues(alpha: 0.38)
        : _isSelected
        ? selectedColor
        : unselectedColor;

    final effectiveDotColor = !_isEnabled
        ? colorScheme.onSurface.withValues(alpha: 0.38)
        : selectedColor;

    return _MaterialRadioButtonView(
      isSelected: _isSelected,
      isEnabled: _isEnabled,
      selectedColor: selectedColor,
      effectiveRingColor: effectiveRingColor,
      effectiveDotColor: effectiveDotColor,
      label: label,
      subtitle: subtitle,
      onTap: _handleTap,
    );
  }
}

class _MaterialRadioButtonView extends StatefulWidget {
  const _MaterialRadioButtonView({
    required this.isSelected,
    required this.isEnabled,
    required this.selectedColor,
    required this.effectiveRingColor,
    required this.effectiveDotColor,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  final bool isSelected;
  final bool isEnabled;
  final Color selectedColor;
  final Color effectiveRingColor;
  final Color effectiveDotColor;
  final String? label;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  State<_MaterialRadioButtonView> createState() =>
      _MaterialRadioButtonViewState();
}

class _MaterialRadioButtonViewState extends State<_MaterialRadioButtonView> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final stateLayerColor = !widget.isEnabled
        ? Colors.transparent
        : _isPressed
        ? (widget.isSelected ? colorScheme.onSurface : widget.selectedColor)
              .withValues(alpha: 0.12)
        : _isHovered
        ? (widget.isSelected ? widget.selectedColor : colorScheme.onSurface)
              .withValues(alpha: 0.08)
        : Colors.transparent;

    final radioIndicator = SizedBox(
      width: 48,
      height: 48,
      child: Center(
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: stateLayerColor,
          ),
          child: Center(
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: widget.effectiveRingColor, width: 2),
              ),
              child: Center(
                child: AnimatedScale(
                  scale: widget.isSelected ? 1.0 : 0.0,
                  duration: ExpressiveMotion.durationShort,
                  curve: Curves.easeOutCubic,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.effectiveDotColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    final content = (widget.label == null && widget.subtitle == null)
        ? radioIndicator
        : Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: widget.subtitle != null
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              radioIndicator,
              const SizedBox(width: 4),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(
                    top: widget.subtitle != null ? 12 : 0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (widget.label != null)
                        Text(
                          widget.label!,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: widget.isEnabled
                                ? colorScheme.onSurface
                                : colorScheme.onSurface.withValues(alpha: 0.38),
                          ),
                        ),
                      if (widget.subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          widget.subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: widget.isEnabled
                                ? colorScheme.onSurfaceVariant
                                : colorScheme.onSurface.withValues(alpha: 0.38),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: widget.isSelected,
      enabled: widget.isEnabled,
      label: widget.label,
      child: MouseRegion(
        cursor: widget.isEnabled
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: widget.isEnabled
            ? (_) => setState(() => _isHovered = true)
            : null,
        onExit: (_) {
          if (_isHovered) setState(() => _isHovered = false);
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: widget.isEnabled
              ? (_) => setState(() => _isPressed = true)
              : null,
          onTapUp: (_) {
            if (_isPressed) setState(() => _isPressed = false);
          },
          onTapCancel: () {
            if (_isPressed) setState(() => _isPressed = false);
          },
          onTap: widget.isEnabled ? widget.onTap : null,
          child: content,
        ),
      ),
    );
  }
}
