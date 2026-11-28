import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations_en.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive para [ExpressiveTextFormField].
Widget buildMaterialExpressiveTextFormField({
  required BuildContext context,
  required TextEditingController controller,
  required FocusNode focusNode,
  required bool isFocused,
  required bool obscureText,
  required bool enabled,
  required ExpressiveTextFormFieldVariant variant,
  required FormFieldState<String> fieldState,
  required VoidCallback onClear,
  required VoidCallback onTogglePassword,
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
  final colorScheme = theme.colorScheme;
  final expressiveL10n =
      ExpressiveLocalizations.of(context) ?? ExpressiveLocalizationsEn();
  final effectiveErrorText = errorText ?? fieldState.errorText;
  final hasError = effectiveErrorText != null && effectiveErrorText.isNotEmpty;
  final resolvedErrorColor = errorColor ?? colorScheme.error;

  Color defaultBg;
  Color defaultFocusedBg;
  Color defaultBorder;
  final Color defaultFocusedBorder = colorScheme.primary;

  switch (variant) {
    case ExpressiveTextFormFieldVariant.filled:
      defaultBg = enabled
          ? (hasError
                ? colorScheme.errorContainer.withValues(alpha: 0.25)
                : colorScheme.surfaceContainerHighest)
          : colorScheme.onSurface.withValues(alpha: 0.04);
      defaultFocusedBg = hasError
          ? colorScheme.errorContainer.withValues(alpha: 0.32)
          : colorScheme.surfaceContainerHighest;
      defaultBorder = enabled
          ? colorScheme.onSurfaceVariant
          : colorScheme.onSurface.withValues(alpha: 0.38);
    case ExpressiveTextFormFieldVariant.outlined:
      defaultBg = enabled
          ? Colors.transparent
          : colorScheme.onSurface.withValues(alpha: 0.04);
      defaultFocusedBg = Colors.transparent;
      defaultBorder = enabled
          ? colorScheme.outline
          : colorScheme.onSurface.withValues(alpha: 0.12);
    case ExpressiveTextFormFieldVariant.tonal:
      defaultBg = enabled
          ? (hasError
                ? colorScheme.errorContainer.withValues(alpha: 0.32)
                : colorScheme.secondaryContainer.withValues(alpha: 0.45))
          : colorScheme.onSurface.withValues(alpha: 0.06);
      defaultFocusedBg = hasError
          ? colorScheme.errorContainer.withValues(alpha: 0.4)
          : colorScheme.secondaryContainer.withValues(alpha: 0.72);
      defaultBorder = Colors.transparent;
  }

  final effectiveBg = isFocused
      ? (focusedBackgroundColor ?? defaultFocusedBg)
      : (backgroundColor ?? defaultBg);

  final effectiveBorderColor = hasError
      ? resolvedErrorColor
      : isFocused
      ? (focusedBorderColor ?? defaultFocusedBorder)
      : (borderColor ?? defaultBorder);

  final isFilled = variant == ExpressiveTextFormFieldVariant.filled;
  final borderWidth = isFilled
      ? ((isFocused || hasError) ? 2.0 : 1.0)
      : (isFocused ? 2.0 : 1.0);

  final defaultBaseRadius = switch (variant) {
    ExpressiveTextFormFieldVariant.filled => const BorderRadius.vertical(
      top: Radius.circular(4),
    ),
    ExpressiveTextFormFieldVariant.outlined => BorderRadius.circular(4),
    ExpressiveTextFormFieldVariant.tonal => BorderRadius.circular(12),
  };
  final baseRadius = borderRadius ?? defaultBaseRadius;
  final activeRadius = focusedBorderRadius ?? baseRadius;
  final effectiveRadius = isFocused ? activeRadius : baseRadius;

  final iconColor = !enabled
      ? colorScheme.onSurface.withValues(alpha: 0.38)
      : hasError
      ? resolvedErrorColor
      : isFocused
      ? (focusedBorderColor ?? colorScheme.primary)
      : colorScheme.onSurfaceVariant;

  final isMultiline = expands || maxLines == null || maxLines > 1;

  final showClear =
      showClearButton && enabled && !readOnly && controller.text.isNotEmpty;

  final showPassword = widgetObscureText && showPasswordToggle;

  final effectiveContentPadding =
      contentPadding ??
      EdgeInsets.symmetric(horizontal: 16, vertical: isDense ? 10 : 14);

  final defaultTextStyle = theme.textTheme.bodyLarge?.copyWith(
    color: enabled
        ? colorScheme.onSurface
        : colorScheme.onSurface.withValues(alpha: 0.38),
  );

  final defaultLabelStyle = theme.textTheme.bodyMedium?.copyWith(
    color: !enabled
        ? colorScheme.onSurface.withValues(alpha: 0.38)
        : hasError
        ? resolvedErrorColor
        : isFocused
        ? (focusedBorderColor ?? colorScheme.primary)
        : colorScheme.onSurfaceVariant,
    fontWeight: isFocused ? FontWeight.w600 : FontWeight.w500,
  );

  final defaultHintStyle = theme.textTheme.bodyLarge?.copyWith(
    color: colorScheme.onSurfaceVariant.withValues(
      alpha: enabled ? 0.72 : 0.38,
    ),
  );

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
        GestureDetector(
          onTap: enabled
              ? () {
                  if (!focusNode.hasFocus) {
                    focusNode.requestFocus();
                  }
                  onTap?.call();
                }
              : null,
          behavior: HitTestBehavior.translucent,
          child: ClipRRect(
            borderRadius: effectiveRadius,
            child: AnimatedContainer(
              duration: ExpressiveMotion.durationShort,
              curve: ExpressiveMotion.springGentle,
              decoration: BoxDecoration(
                color: effectiveBg,
                borderRadius: isFilled ? null : effectiveRadius,
                border: isFilled
                    ? Border(
                        bottom: BorderSide(
                          color: effectiveBorderColor,
                          width: borderWidth,
                        ),
                      )
                    : Border.all(
                        color: effectiveBorderColor,
                        width: borderWidth,
                      ),
              ),
              padding: EdgeInsets.only(
                left: prefixIcon != null ? 12 : 0,
                right: (suffixIcon != null || showClear || showPassword)
                    ? 12
                    : 0,
              ),
              child: Row(
                crossAxisAlignment: isMultiline
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                children: [
                  if (prefixIcon != null) ...[
                    Padding(
                      padding: EdgeInsets.only(top: isMultiline ? 14 : 0),
                      child: IconTheme(
                        data: IconThemeData(color: iconColor, size: 24),
                        child: prefixIcon,
                      ),
                    ),
                    const SizedBox(width: 4),
                  ],
                  Expanded(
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
                      textDirection: textDirection,
                      maxLines: maxLines,
                      minLines: minLines,
                      expands: expands,
                      maxLength: maxLength,
                      maxLengthEnforcement: maxLengthEnforcement,
                      inputFormatters: inputFormatters,
                      autofillHints: autofillHints,
                      enableInteractiveSelection: enableInteractiveSelection,
                      scrollPadding: scrollPadding,
                      style: style ?? defaultTextStyle,
                      cursorColor: hasError
                          ? resolvedErrorColor
                          : (focusedBorderColor ?? colorScheme.primary),
                      onChanged: (val) {
                        fieldState.didChange(val);
                        onChanged?.call(val);
                      },
                      onSubmitted: onFieldSubmitted,
                      onEditingComplete: onEditingComplete,
                      onTap: onTap,
                      onTapOutside: onTapOutside,
                      decoration: InputDecoration(
                        labelText: labelText,
                        hintText: hintText,
                        prefixText: prefixText,
                        suffixText: suffixText,
                        labelStyle: labelStyle ?? defaultLabelStyle,
                        floatingLabelStyle: labelStyle ?? defaultLabelStyle,
                        hintStyle: hintStyle ?? defaultHintStyle,
                        floatingLabelBehavior: floatingLabelBehavior,
                        isDense: isDense,
                        contentPadding: effectiveContentPadding,
                        counterText: '',
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                      ),
                    ),
                  ),
                  if (showClear)
                    Padding(
                      padding: EdgeInsets.only(top: isMultiline ? 10 : 0),
                      child: Semantics(
                        button: true,
                        label: expressiveL10n.textFieldClearText,
                        child: ExpressivePressable(
                          onTap: onClear,
                          borderRadius: BorderRadius.circular(999),
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: HugeIcon(
                              icon: HugeIcons.strokeRoundedCancel01,
                              color: colorScheme.onSurfaceVariant,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (showPassword)
                    Padding(
                      padding: EdgeInsets.only(top: isMultiline ? 10 : 0),
                      child: Semantics(
                        button: true,
                        label: obscureText
                            ? expressiveL10n.textFieldShowPassword
                            : expressiveL10n.textFieldHidePassword,
                        child: ExpressivePressable(
                          onTap: onTogglePassword,
                          borderRadius: BorderRadius.circular(999),
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: HugeIcon(
                              icon: obscureText
                                  ? HugeIcons.strokeRoundedView
                                  : HugeIcons.strokeRoundedViewOffSlash,
                              color: iconColor,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (suffixIcon != null)
                    Padding(
                      padding: EdgeInsets.only(
                        left: (showClear || showPassword) ? 2 : 4,
                        top: isMultiline ? 14 : 0,
                      ),
                      child: IconTheme(
                        data: IconThemeData(color: iconColor, size: 24),
                        child: suffixIcon,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: ExpressiveMotion.durationShort,
          curve: ExpressiveMotion.springGentle,
          alignment: Alignment.topLeft,
          child: hasFooter
              ? Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: hasError
                            ? Text(
                                effectiveErrorText,
                                style:
                                    errorStyle ??
                                    theme.textTheme.bodySmall?.copyWith(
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
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                              )
                            : const SizedBox.shrink(),
                      ),
                      if (effectiveCounterText != null &&
                          effectiveCounterText.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        Text(
                          effectiveCounterText,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: hasError
                                ? resolvedErrorColor
                                : colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    ),
  );
}
