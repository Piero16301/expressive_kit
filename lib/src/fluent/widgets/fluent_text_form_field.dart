import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations_en.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:expressive_kit/src/widgets/expressive_text_form_field.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Renderizador compartido de Microsoft Fluent 2 Web para campos de texto de
/// formulario. Utilizado tanto por [FluentTextFormField] como por
/// [ExpressiveTextFormField] cuando el sistema resuelto es Fluent.
Widget buildFluentTextFormField({
  required BuildContext context,
  required TextEditingController controller,
  required FocusNode focusNode,
  required bool isFocused,
  required bool obscureText,
  required bool enabled,
  required ExpressiveTextFormFieldVariant variant,
  required VoidCallback onClear,
  required VoidCallback onTogglePassword,
  required FormFieldState<String> fieldState,
  String? labelText,
  String? hintText,
  String? helperText,
  String? errorText,
  String? prefixText,
  String? suffixText,
  String? counterText,
  Widget? prefixIcon,
  Widget? suffixIcon,
  FloatingLabelBehavior? floatingLabelBehavior,
  BorderRadius? borderRadius,
  BorderRadius? focusedBorderRadius,
  Color? backgroundColor,
  Color? focusedBackgroundColor,
  Color? borderColor,
  Color? focusedBorderColor,
  Color? errorColor,
  EdgeInsetsGeometry? contentPadding,
  EdgeInsetsGeometry margin = EdgeInsets.zero,
  bool isDense = false,
  bool showClearButton = false,
  bool showPasswordToggle = false,
  TextStyle? style,
  TextStyle? labelStyle,
  TextStyle? hintStyle,
  TextStyle? helperStyle,
  TextStyle? errorStyle,
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  TextCapitalization textCapitalization = TextCapitalization.none,
  TextAlign textAlign = TextAlign.start,
  TextDirection? textDirection,
  bool autofocus = false,
  bool readOnly = false,
  bool widgetObscureText = false,
  String obscuringCharacter = '•',
  bool autocorrect = true,
  bool enableSuggestions = true,
  int? maxLines = 1,
  int? minLines,
  bool expands = false,
  int? maxLength,
  MaxLengthEnforcement? maxLengthEnforcement,
  List<TextInputFormatter>? inputFormatters,
  Iterable<String>? autofillHints,
  bool? enableInteractiveSelection,
  EdgeInsets scrollPadding = const EdgeInsets.all(20),
  ValueChanged<String>? onChanged,
  ValueChanged<String>? onFieldSubmitted,
  VoidCallback? onEditingComplete,
  GestureTapCallback? onTap,
  TapRegionCallback? onTapOutside,
}) {
  final theme = Theme.of(context);
  final fluent = FluentColors.of(context);
  final expressiveL10n =
      ExpressiveLocalizations.of(context) ?? ExpressiveLocalizationsEn();

  final effectiveErrorText = errorText ?? fieldState.errorText;
  final hasError = effectiveErrorText != null && effectiveErrorText.isNotEmpty;
  final resolvedErrorColor = errorColor ?? fluent.dangerBackground;

  final baseBg = switch (variant) {
    ExpressiveTextFormFieldVariant.filled =>
      enabled ? fluent.neutralBackground3 : fluent.neutralBackgroundDisabled,
    ExpressiveTextFormFieldVariant.outlined =>
      enabled ? fluent.neutralBackground1 : fluent.neutralBackgroundDisabled,
    ExpressiveTextFormFieldVariant.tonal =>
      enabled ? fluent.neutralBackground2 : fluent.neutralBackgroundDisabled,
  };

  final effectiveBg = isFocused
      ? (focusedBackgroundColor ?? fluent.neutralBackground1)
      : (backgroundColor ?? baseBg);

  final effectiveBorderColor = hasError
      ? resolvedErrorColor
      : !enabled
      ? fluent.neutralStrokeDisabled
      : isFocused
      ? (focusedBorderColor ?? fluent.neutralStroke1)
      : (borderColor ?? fluent.neutralStroke1);

  final bottomAccentColor = hasError
      ? resolvedErrorColor
      : isFocused
      ? (focusedBorderColor ?? fluent.brandBackground)
      : enabled
      ? fluent.neutralStrokeAccessible
      : fluent.neutralStrokeDisabled;

  final effectiveRadius = isFocused
      ? (focusedBorderRadius ??
            borderRadius ??
            BorderRadius.circular(FluentTokens.radiusMedium))
      : (borderRadius ?? BorderRadius.circular(FluentTokens.radiusMedium));

  final showClear =
      showClearButton && enabled && !readOnly && controller.text.isNotEmpty;
  final showPassword = widgetObscureText && showPasswordToggle;

  final effectivePadding =
      contentPadding ??
      EdgeInsets.symmetric(horizontal: 10, vertical: isDense ? 4 : 6);

  final iconColor = !enabled
      ? fluent.neutralForegroundDisabled
      : hasError
      ? resolvedErrorColor
      : isFocused
      ? fluent.brandForeground
      : fluent.neutralForeground2;

  Widget? trailingActions;
  if (showClear || showPassword || suffixIcon != null) {
    trailingActions = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showClear)
          IconButton(
            onPressed: onClear,
            tooltip: expressiveL10n.textFieldClearText,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
            icon: HugeIcon(
              icon: HugeIcons.strokeRoundedCancel01,
              size: 16,
              color: fluent.neutralForeground2,
            ),
          ),
        if (showPassword)
          IconButton(
            onPressed: onTogglePassword,
            tooltip: obscureText
                ? expressiveL10n.textFieldShowPassword
                : expressiveL10n.textFieldHidePassword,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
            icon: HugeIcon(
              icon: obscureText
                  ? HugeIcons.strokeRoundedView
                  : HugeIcons.strokeRoundedViewOff,
              size: 16,
              color: fluent.neutralForeground2,
            ),
          ),
        if (suffixIcon != null)
          Padding(
            padding: const EdgeInsets.only(left: 4, right: 6),
            child: SizedBox(
              width: 16,
              height: 16,
              child: FittedBox(
                fit: BoxFit.contain,
                child: IconTheme(
                  data: IconThemeData(color: iconColor, size: 16),
                  child: suffixIcon,
                ),
              ),
            ),
          ),
      ],
    );
  }

  final effectiveCounterText =
      counterText ??
      (maxLength != null ? '${controller.text.length}/$maxLength' : null);

  final hasFooter =
      hasError ||
      (helperText != null && helperText.isNotEmpty) ||
      (effectiveCounterText != null && effectiveCounterText.isNotEmpty);

  return Padding(
    padding: margin,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (labelText != null && labelText.isNotEmpty) ...[
          Text(
            labelText,
            style:
                labelStyle ??
                theme.textTheme.labelMedium?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: !enabled
                      ? fluent.neutralForegroundDisabled
                      : hasError
                      ? resolvedErrorColor
                      : fluent.neutralForeground1,
                ),
          ),
          const SizedBox(height: 4),
        ],
        Container(
          decoration: BoxDecoration(
            color: effectiveBg,
            borderRadius: effectiveRadius,
            border: Border.all(color: effectiveBorderColor, width: 1),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 32),
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  enabled: enabled,
                  readOnly: readOnly,
                  autofocus: autofocus,
                  obscureText: obscureText,
                  obscuringCharacter: obscuringCharacter,
                  autocorrect: autocorrect,
                  enableSuggestions: enableSuggestions,
                  keyboardType: keyboardType,
                  textInputAction: textInputAction,
                  textCapitalization: textCapitalization,
                  textAlign: textAlign,
                  textAlignVertical: TextAlignVertical.center,
                  textDirection: textDirection,
                  maxLines: obscureText ? 1 : maxLines,
                  minLines: minLines,
                  expands: expands,
                  maxLength: maxLength,
                  maxLengthEnforcement: maxLengthEnforcement,
                  inputFormatters: inputFormatters,
                  autofillHints: autofillHints,
                  enableInteractiveSelection: enableInteractiveSelection,
                  scrollPadding: scrollPadding,
                  style:
                      style ??
                      theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        color: enabled
                            ? fluent.neutralForeground1
                            : fluent.neutralForegroundDisabled,
                      ),
                  onChanged: (val) {
                    fieldState.didChange(val);
                    onChanged?.call(val);
                  },
                  onSubmitted: onFieldSubmitted,
                  onEditingComplete: onEditingComplete,
                  onTap: onTap,
                  onTapOutside: onTapOutside,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: hintText,
                    hintStyle:
                        hintStyle ??
                        theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 14,
                          color: enabled
                              ? fluent.neutralForeground4
                              : fluent.neutralForegroundDisabled,
                        ),
                    prefixText: prefixText,
                    suffixText: suffixText,
                    prefixIconConstraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                    suffixIconConstraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                    prefixIcon: prefixIcon != null
                        ? Padding(
                            padding: const EdgeInsets.only(left: 10, right: 6),
                            child: SizedBox(
                              width: 16,
                              height: 16,
                              child: FittedBox(
                                fit: BoxFit.contain,
                                child: IconTheme(
                                  data: IconThemeData(
                                    color: iconColor,
                                    size: 16,
                                  ),
                                  child: prefixIcon,
                                ),
                              ),
                            ),
                          )
                        : null,
                    suffixIcon: trailingActions,
                    counterText: '',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    contentPadding: effectivePadding,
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
                  height: isFocused || hasError ? 2 : 1,
                  color: bottomAccentColor,
                ),
              ),
            ],
          ),
        ),
        if (hasFooter) ...[
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: hasError
                    ? Text(
                        effectiveErrorText,
                        style:
                            errorStyle ??
                            theme.textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                              color: resolvedErrorColor,
                              fontWeight: FontWeight.w500,
                            ),
                      )
                    : (helperText != null && helperText.isNotEmpty)
                    ? Text(
                        helperText,
                        style:
                            helperStyle ??
                            theme.textTheme.bodySmall?.copyWith(
                              fontSize: 12,
                              color: fluent.neutralForeground2,
                            ),
                      )
                    : const SizedBox.shrink(),
              ),
              if (effectiveCounterText != null &&
                  effectiveCounterText.isNotEmpty)
                Text(
                  effectiveCounterText,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    color: fluent.neutralForeground3,
                  ),
                ),
            ],
          ),
        ],
      ],
    ),
  );
}

/// Campo de texto de formulario análogo de Microsoft Fluent 2 Web con
/// esquinas de 4px, borde `neutralStroke1` y línea inferior de acento al
/// enfocar.
class FluentTextFormField extends FormField<String> {
  FluentTextFormField({
    this.controller,
    this.focusNode,
    String? initialValue,
    this.variant = ExpressiveTextFormFieldVariant.outlined,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixText,
    this.suffixText,
    this.counterText,
    this.prefixIcon,
    this.suffixIcon,
    this.floatingLabelBehavior,
    this.borderRadius,
    this.focusedBorderRadius,
    this.backgroundColor,
    this.focusedBackgroundColor,
    this.borderColor,
    this.focusedBorderColor,
    this.errorColor,
    this.contentPadding,
    this.margin = EdgeInsets.zero,
    this.isDense = false,
    this.showClearButton = false,
    this.showPasswordToggle = false,
    this.style,
    this.labelStyle,
    this.hintStyle,
    this.helperStyle,
    this.errorStyle,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.textAlign = TextAlign.start,
    this.textDirection,
    this.autofocus = false,
    this.readOnly = false,
    this.obscureText = false,
    this.obscuringCharacter = '•',
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.maxLines = 1,
    this.minLines,
    this.expands = false,
    this.maxLength,
    this.maxLengthEnforcement,
    this.inputFormatters,
    this.autofillHints,
    this.enableInteractiveSelection,
    this.scrollPadding = const EdgeInsets.all(20),
    this.onChanged,
    this.onFieldSubmitted,
    this.onEditingComplete,
    this.onTap,
    this.onTapOutside,
    super.onSaved,
    super.validator,
    super.enabled = true,
    super.autovalidateMode,
    super.restorationId,
    super.forceErrorText,
    super.key,
  }) : assert(
         initialValue == null || controller == null,
         'Cannot provide both an initialValue and a controller.',
       ),
       assert(
         !obscureText || maxLines == 1,
         'Obscured fields cannot be multiline.',
       ),
       super(
         initialValue: controller != null
             ? controller.text
             : (initialValue ?? ''),
         builder: (FormFieldState<String> field) {
           final state = field as _FluentTextFormFieldState;
           return state._buildField(field.context);
         },
       );

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ExpressiveTextFormFieldVariant variant;
  final String? labelText;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final String? prefixText;
  final String? suffixText;
  final String? counterText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final BorderRadius? borderRadius;
  final BorderRadius? focusedBorderRadius;
  final Color? backgroundColor;
  final Color? focusedBackgroundColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorColor;
  final EdgeInsetsGeometry? contentPadding;
  final EdgeInsetsGeometry margin;
  final bool isDense;
  final bool showClearButton;
  final bool showPasswordToggle;
  final TextStyle? style;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final TextStyle? helperStyle;
  final TextStyle? errorStyle;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final TextAlign textAlign;
  final TextDirection? textDirection;
  final bool autofocus;
  final bool readOnly;
  final bool obscureText;
  final String obscuringCharacter;
  final bool autocorrect;
  final bool enableSuggestions;
  final int? maxLines;
  final int? minLines;
  final bool expands;
  final int? maxLength;
  final MaxLengthEnforcement? maxLengthEnforcement;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final bool? enableInteractiveSelection;
  final EdgeInsets scrollPadding;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final VoidCallback? onEditingComplete;
  final GestureTapCallback? onTap;
  final TapRegionCallback? onTapOutside;

  @override
  FormFieldState<String> createState() => _FluentTextFormFieldState();
}

class _FluentTextFormFieldState extends FormFieldState<String> {
  TextEditingController? _internalController;
  FocusNode? _internalFocusNode;
  bool _isFocused = false;
  late bool _obscureText;

  FluentTextFormField get _widget => widget as FluentTextFormField;

  TextEditingController get _effectiveController =>
      _widget.controller ?? _internalController!;

  FocusNode get _effectiveFocusNode => _widget.focusNode ?? _internalFocusNode!;

  @override
  void initState() {
    super.initState();
    _obscureText = _widget.obscureText;
    if (_widget.controller == null) {
      _internalController = TextEditingController(text: widget.initialValue);
    }
    _effectiveController.addListener(_handleControllerChanged);

    if (_widget.focusNode == null) {
      _internalFocusNode = FocusNode();
    }
    _isFocused = _effectiveFocusNode.hasFocus;
    _effectiveFocusNode.addListener(_handleFocusChanged);
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_handleControllerChanged);
    _internalController?.dispose();
    _effectiveFocusNode.removeListener(_handleFocusChanged);
    _internalFocusNode?.dispose();
    super.dispose();
  }

  @override
  void reset() {
    super.reset();
    _effectiveController.text = widget.initialValue ?? '';
    _widget.onChanged?.call(_effectiveController.text);
  }

  void _handleControllerChanged() {
    if (_effectiveController.text != value) {
      didChange(_effectiveController.text);
    } else if (_widget.showClearButton || _widget.maxLength != null) {
      setState(() {});
    }
  }

  void _handleFocusChanged() {
    final hasFocus = _effectiveFocusNode.hasFocus;
    if (hasFocus != _isFocused) {
      setState(() => _isFocused = hasFocus);
    }
  }

  Widget _buildField(BuildContext context) {
    return buildFluentTextFormField(
      context: context,
      controller: _effectiveController,
      focusNode: _effectiveFocusNode,
      isFocused: _isFocused,
      obscureText: _obscureText,
      enabled: _widget.enabled,
      variant: _widget.variant,
      fieldState: this,
      onClear: () {
        _effectiveController.clear();
        didChange('');
        _widget.onChanged?.call('');
      },
      onTogglePassword: () => setState(() => _obscureText = !_obscureText),
      labelText: _widget.labelText,
      hintText: _widget.hintText,
      helperText: _widget.helperText,
      errorText: _widget.errorText,
      prefixText: _widget.prefixText,
      suffixText: _widget.suffixText,
      counterText: _widget.counterText,
      prefixIcon: _widget.prefixIcon,
      suffixIcon: _widget.suffixIcon,
      floatingLabelBehavior: _widget.floatingLabelBehavior,
      borderRadius: _widget.borderRadius,
      focusedBorderRadius: _widget.focusedBorderRadius,
      backgroundColor: _widget.backgroundColor,
      focusedBackgroundColor: _widget.focusedBackgroundColor,
      borderColor: _widget.borderColor,
      focusedBorderColor: _widget.focusedBorderColor,
      errorColor: _widget.errorColor,
      contentPadding: _widget.contentPadding,
      margin: _widget.margin,
      isDense: _widget.isDense,
      showClearButton: _widget.showClearButton,
      showPasswordToggle: _widget.showPasswordToggle,
      style: _widget.style,
      labelStyle: _widget.labelStyle,
      hintStyle: _widget.hintStyle,
      helperStyle: _widget.helperStyle,
      errorStyle: _widget.errorStyle,
      keyboardType: _widget.keyboardType,
      textInputAction: _widget.textInputAction,
      textCapitalization: _widget.textCapitalization,
      textAlign: _widget.textAlign,
      textDirection: _widget.textDirection,
      autofocus: _widget.autofocus,
      readOnly: _widget.readOnly,
      widgetObscureText: _widget.obscureText,
      obscuringCharacter: _widget.obscuringCharacter,
      autocorrect: _widget.autocorrect,
      enableSuggestions: _widget.enableSuggestions,
      maxLines: _widget.maxLines,
      minLines: _widget.minLines,
      expands: _widget.expands,
      maxLength: _widget.maxLength,
      maxLengthEnforcement: _widget.maxLengthEnforcement,
      inputFormatters: _widget.inputFormatters,
      autofillHints: _widget.autofillHints,
      enableInteractiveSelection: _widget.enableInteractiveSelection,
      scrollPadding: _widget.scrollPadding,
      onChanged: _widget.onChanged,
      onFieldSubmitted: _widget.onFieldSubmitted,
      onEditingComplete: _widget.onEditingComplete,
      onTap: _widget.onTap,
      onTapOutside: _widget.onTapOutside,
    );
  }
}
