import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Variantes de estilo para [ExpressiveTextFormField].
enum ExpressiveTextFormFieldVariant {
  /// Superficie tonal elevada sin borde visible en reposo y borde enfático al
  /// enfocar.
  filled,

  /// Fondo transparente con trazo perimetral redondeado y transición elástica.
  outlined,

  /// Superficie suavemente teñida con el contenedor secundario del tema.
  tonal,
}

/// Campo de texto de formulario adaptativo que renderiza Material 3 Expressive
/// o Microsoft Fluent 2 según [designSystem].
class ExpressiveTextFormField extends FormField<String> {
  ExpressiveTextFormField({
    this.controller,
    this.focusNode,
    String? initialValue,
    this.variant = ExpressiveTextFormFieldVariant.filled,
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
    this.designSystem = ExpressiveDesignSystem.auto,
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
           final state = field as _ExpressiveTextFormFieldState;
           return state._buildField(field.context);
         },
       );

  /// Constructor con variante [ExpressiveTextFormFieldVariant.filled].
  ExpressiveTextFormField.filled({
    TextEditingController? controller,
    FocusNode? focusNode,
    String? initialValue,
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
    bool obscureText = false,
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
    ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
    FormFieldSetter<String>? onSaved,
    FormFieldValidator<String>? validator,
    bool enabled = true,
    AutovalidateMode? autovalidateMode,
    String? restorationId,
    String? forceErrorText,
    Key? key,
  }) : this(
         controller: controller,
         focusNode: focusNode,
         initialValue: initialValue,
         variant: ExpressiveTextFormFieldVariant.filled,
         labelText: labelText,
         hintText: hintText,
         helperText: helperText,
         errorText: errorText,
         prefixText: prefixText,
         suffixText: suffixText,
         counterText: counterText,
         prefixIcon: prefixIcon,
         suffixIcon: suffixIcon,
         floatingLabelBehavior: floatingLabelBehavior,
         borderRadius: borderRadius,
         focusedBorderRadius: focusedBorderRadius,
         backgroundColor: backgroundColor,
         focusedBackgroundColor: focusedBackgroundColor,
         borderColor: borderColor,
         focusedBorderColor: focusedBorderColor,
         errorColor: errorColor,
         contentPadding: contentPadding,
         margin: margin,
         isDense: isDense,
         showClearButton: showClearButton,
         showPasswordToggle: showPasswordToggle,
         style: style,
         labelStyle: labelStyle,
         hintStyle: hintStyle,
         helperStyle: helperStyle,
         errorStyle: errorStyle,
         keyboardType: keyboardType,
         textInputAction: textInputAction,
         textCapitalization: textCapitalization,
         textAlign: textAlign,
         textDirection: textDirection,
         autofocus: autofocus,
         readOnly: readOnly,
         obscureText: obscureText,
         obscuringCharacter: obscuringCharacter,
         autocorrect: autocorrect,
         enableSuggestions: enableSuggestions,
         maxLines: maxLines,
         minLines: minLines,
         expands: expands,
         maxLength: maxLength,
         maxLengthEnforcement: maxLengthEnforcement,
         inputFormatters: inputFormatters,
         autofillHints: autofillHints,
         enableInteractiveSelection: enableInteractiveSelection,
         scrollPadding: scrollPadding,
         onChanged: onChanged,
         onFieldSubmitted: onFieldSubmitted,
         onEditingComplete: onEditingComplete,
         onTap: onTap,
         onTapOutside: onTapOutside,
         designSystem: designSystem,
         onSaved: onSaved,
         validator: validator,
         enabled: enabled,
         autovalidateMode: autovalidateMode,
         restorationId: restorationId,
         forceErrorText: forceErrorText,
         key: key,
       );

  /// Constructor con variante [ExpressiveTextFormFieldVariant.outlined].
  ExpressiveTextFormField.outlined({
    TextEditingController? controller,
    FocusNode? focusNode,
    String? initialValue,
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
    bool obscureText = false,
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
    ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
    FormFieldSetter<String>? onSaved,
    FormFieldValidator<String>? validator,
    bool enabled = true,
    AutovalidateMode? autovalidateMode,
    String? restorationId,
    String? forceErrorText,
    Key? key,
  }) : this(
         controller: controller,
         focusNode: focusNode,
         initialValue: initialValue,
         variant: ExpressiveTextFormFieldVariant.outlined,
         labelText: labelText,
         hintText: hintText,
         helperText: helperText,
         errorText: errorText,
         prefixText: prefixText,
         suffixText: suffixText,
         counterText: counterText,
         prefixIcon: prefixIcon,
         suffixIcon: suffixIcon,
         floatingLabelBehavior: floatingLabelBehavior,
         borderRadius: borderRadius,
         focusedBorderRadius: focusedBorderRadius,
         backgroundColor: backgroundColor,
         focusedBackgroundColor: focusedBackgroundColor,
         borderColor: borderColor,
         focusedBorderColor: focusedBorderColor,
         errorColor: errorColor,
         contentPadding: contentPadding,
         margin: margin,
         isDense: isDense,
         showClearButton: showClearButton,
         showPasswordToggle: showPasswordToggle,
         style: style,
         labelStyle: labelStyle,
         hintStyle: hintStyle,
         helperStyle: helperStyle,
         errorStyle: errorStyle,
         keyboardType: keyboardType,
         textInputAction: textInputAction,
         textCapitalization: textCapitalization,
         textAlign: textAlign,
         textDirection: textDirection,
         autofocus: autofocus,
         readOnly: readOnly,
         obscureText: obscureText,
         obscuringCharacter: obscuringCharacter,
         autocorrect: autocorrect,
         enableSuggestions: enableSuggestions,
         maxLines: maxLines,
         minLines: minLines,
         expands: expands,
         maxLength: maxLength,
         maxLengthEnforcement: maxLengthEnforcement,
         inputFormatters: inputFormatters,
         autofillHints: autofillHints,
         enableInteractiveSelection: enableInteractiveSelection,
         scrollPadding: scrollPadding,
         onChanged: onChanged,
         onFieldSubmitted: onFieldSubmitted,
         onEditingComplete: onEditingComplete,
         onTap: onTap,
         onTapOutside: onTapOutside,
         designSystem: designSystem,
         onSaved: onSaved,
         validator: validator,
         enabled: enabled,
         autovalidateMode: autovalidateMode,
         restorationId: restorationId,
         forceErrorText: forceErrorText,
         key: key,
       );

  /// Constructor con variante [ExpressiveTextFormFieldVariant.tonal].
  ExpressiveTextFormField.tonal({
    TextEditingController? controller,
    FocusNode? focusNode,
    String? initialValue,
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
    bool obscureText = false,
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
    ExpressiveDesignSystem designSystem = ExpressiveDesignSystem.auto,
    FormFieldSetter<String>? onSaved,
    FormFieldValidator<String>? validator,
    bool enabled = true,
    AutovalidateMode? autovalidateMode,
    String? restorationId,
    String? forceErrorText,
    Key? key,
  }) : this(
         controller: controller,
         focusNode: focusNode,
         initialValue: initialValue,
         variant: ExpressiveTextFormFieldVariant.tonal,
         labelText: labelText,
         hintText: hintText,
         helperText: helperText,
         errorText: errorText,
         prefixText: prefixText,
         suffixText: suffixText,
         counterText: counterText,
         prefixIcon: prefixIcon,
         suffixIcon: suffixIcon,
         floatingLabelBehavior: floatingLabelBehavior,
         borderRadius: borderRadius,
         focusedBorderRadius: focusedBorderRadius,
         backgroundColor: backgroundColor,
         focusedBackgroundColor: focusedBackgroundColor,
         borderColor: borderColor,
         focusedBorderColor: focusedBorderColor,
         errorColor: errorColor,
         contentPadding: contentPadding,
         margin: margin,
         isDense: isDense,
         showClearButton: showClearButton,
         showPasswordToggle: showPasswordToggle,
         style: style,
         labelStyle: labelStyle,
         hintStyle: hintStyle,
         helperStyle: helperStyle,
         errorStyle: errorStyle,
         keyboardType: keyboardType,
         textInputAction: textInputAction,
         textCapitalization: textCapitalization,
         textAlign: textAlign,
         textDirection: textDirection,
         autofocus: autofocus,
         readOnly: readOnly,
         obscureText: obscureText,
         obscuringCharacter: obscuringCharacter,
         autocorrect: autocorrect,
         enableSuggestions: enableSuggestions,
         maxLines: maxLines,
         minLines: minLines,
         expands: expands,
         maxLength: maxLength,
         maxLengthEnforcement: maxLengthEnforcement,
         inputFormatters: inputFormatters,
         autofillHints: autofillHints,
         enableInteractiveSelection: enableInteractiveSelection,
         scrollPadding: scrollPadding,
         onChanged: onChanged,
         onFieldSubmitted: onFieldSubmitted,
         onEditingComplete: onEditingComplete,
         onTap: onTap,
         onTapOutside: onTapOutside,
         designSystem: designSystem,
         onSaved: onSaved,
         validator: validator,
         enabled: enabled,
         autovalidateMode: autovalidateMode,
         restorationId: restorationId,
         forceErrorText: forceErrorText,
         key: key,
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
  final ExpressiveDesignSystem designSystem;

  @override
  FormFieldState<String> createState() => _ExpressiveTextFormFieldState();
}

class _ExpressiveTextFormFieldState extends FormFieldState<String> {
  TextEditingController? _internalController;
  FocusNode? _internalFocusNode;
  bool _isFocused = false;
  late bool _obscureText;

  ExpressiveTextFormField get _widget => widget as ExpressiveTextFormField;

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
  void didUpdateWidget(ExpressiveTextFormField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (_widget.controller != oldWidget.controller) {
      oldWidget.controller?.removeListener(_handleControllerChanged);
      _internalController?.removeListener(_handleControllerChanged);

      if (oldWidget.controller != null && _widget.controller == null) {
        _internalController = TextEditingController.fromValue(
          oldWidget.controller!.value,
        );
      } else if (oldWidget.controller == null && _widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      }

      _effectiveController.addListener(_handleControllerChanged);
      if (_effectiveController.text != value) {
        setValue(_effectiveController.text);
      }
    }

    if (_widget.focusNode != oldWidget.focusNode) {
      oldWidget.focusNode?.removeListener(_handleFocusChanged);
      _internalFocusNode?.removeListener(_handleFocusChanged);

      if (oldWidget.focusNode != null && _widget.focusNode == null) {
        _internalFocusNode = FocusNode();
      } else if (oldWidget.focusNode == null && _widget.focusNode != null) {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }

      _isFocused = _effectiveFocusNode.hasFocus;
      _effectiveFocusNode.addListener(_handleFocusChanged);
    }

    if (_widget.obscureText != oldWidget.obscureText) {
      _obscureText = _widget.obscureText;
    }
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

  void _handleClear() {
    _effectiveController.clear();
    didChange('');
    _widget.onChanged?.call('');
  }

  void _togglePasswordVisibility() {
    setState(() => _obscureText = !_obscureText);
  }

  Widget _buildField(BuildContext context) {
    return switch (resolveDesignSystem(context, _widget.designSystem)) {
      ExpressiveDesignSystem.fluent => buildFluentTextFormField(
        context: context,
        controller: _effectiveController,
        focusNode: _effectiveFocusNode,
        isFocused: _isFocused,
        obscureText: _obscureText,
        enabled: _widget.enabled,
        variant: _widget.variant,
        fieldState: this,
        onClear: _handleClear,
        onTogglePassword: _togglePasswordVisibility,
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
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => buildMaterialExpressiveTextFormField(
        context: context,
        controller: _effectiveController,
        focusNode: _effectiveFocusNode,
        isFocused: _isFocused,
        obscureText: _obscureText,
        enabled: _widget.enabled,
        variant: _widget.variant,
        fieldState: this,
        onClear: _handleClear,
        onTogglePassword: _togglePasswordVisibility,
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
      ),
    };
  }
}
