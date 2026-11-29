import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations_en.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive para [ExpressiveTextFormField].
Widget buildMaterialExpressiveTextFormField({
  required BuildContext context,
  required ExpressiveTextFormField field,
  required TextEditingController controller,
  required FocusNode focusNode,
  required bool isFocused,
  required bool obscureText,
  required FormFieldState<String> fieldState,
  required VoidCallback onClear,
  required VoidCallback onTogglePassword,
}) {
  final theme = Theme.of(context);
  final labelText = field.labelText;
  final helperText = field.helperText;
  final prefixIcon = field.prefixIcon;
  final suffixIcon = field.suffixIcon;
  final maxLines = field.maxLines;
  final colorScheme = theme.colorScheme;
  final expressiveL10n =
      ExpressiveLocalizations.of(context) ?? ExpressiveLocalizationsEn();
  final effectiveErrorText = field.errorText ?? fieldState.errorText;
  final hasError = effectiveErrorText != null && effectiveErrorText.isNotEmpty;
  final resolvedErrorColor = field.errorColor ?? colorScheme.error;

  Color defaultBg;
  Color defaultFocusedBg;
  Color defaultBorder;
  final Color defaultFocusedBorder = colorScheme.primary;

  switch (field.variant) {
    case ExpressiveTextFormFieldVariant.filled:
      defaultBg = field.enabled
          ? (hasError
                ? colorScheme.errorContainer.withValues(alpha: 0.25)
                : colorScheme.surfaceContainerHighest)
          : colorScheme.onSurface.withValues(alpha: 0.04);
      defaultFocusedBg = hasError
          ? colorScheme.errorContainer.withValues(alpha: 0.32)
          : colorScheme.surfaceContainerHighest;
      defaultBorder = field.enabled
          ? colorScheme.onSurfaceVariant
          : colorScheme.onSurface.withValues(alpha: 0.38);
    case ExpressiveTextFormFieldVariant.outlined:
      defaultBg = field.enabled
          ? Colors.transparent
          : colorScheme.onSurface.withValues(alpha: 0.04);
      defaultFocusedBg = Colors.transparent;
      defaultBorder = field.enabled
          ? colorScheme.outline
          : colorScheme.onSurface.withValues(alpha: 0.12);
    case ExpressiveTextFormFieldVariant.tonal:
      defaultBg = field.enabled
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
      ? (field.focusedBackgroundColor ?? defaultFocusedBg)
      : (field.backgroundColor ?? defaultBg);

  final effectiveBorderColor = hasError
      ? resolvedErrorColor
      : isFocused
      ? (field.focusedBorderColor ?? defaultFocusedBorder)
      : (field.borderColor ?? defaultBorder);

  final isFilled = field.variant == ExpressiveTextFormFieldVariant.filled;
  final borderWidth = isFilled
      ? ((isFocused || hasError) ? 2.0 : 1.0)
      : (isFocused ? 2.0 : 1.0);

  final defaultBaseRadius = switch (field.variant) {
    ExpressiveTextFormFieldVariant.filled => const BorderRadius.vertical(
      top: Radius.circular(4),
    ),
    ExpressiveTextFormFieldVariant.outlined => BorderRadius.circular(4),
    ExpressiveTextFormFieldVariant.tonal => BorderRadius.circular(12),
  };
  final baseRadius = field.borderRadius ?? defaultBaseRadius;
  final activeRadius = field.focusedBorderRadius ?? baseRadius;
  final effectiveRadius = isFocused ? activeRadius : baseRadius;

  final iconColor = !field.enabled
      ? colorScheme.onSurface.withValues(alpha: 0.38)
      : hasError
      ? resolvedErrorColor
      : isFocused
      ? (field.focusedBorderColor ?? colorScheme.primary)
      : colorScheme.onSurfaceVariant;

  final isMultiline = field.expands || maxLines == null || maxLines > 1;

  final showClear =
      field.showClearButton &&
      field.enabled &&
      !field.readOnly &&
      controller.text.isNotEmpty;

  final showPassword = field.obscureText && field.showPasswordToggle;

  final effectiveContentPadding =
      field.contentPadding ??
      EdgeInsets.symmetric(horizontal: 16, vertical: field.isDense ? 10 : 14);

  final defaultTextStyle = theme.textTheme.bodyLarge?.copyWith(
    color: field.enabled
        ? colorScheme.onSurface
        : colorScheme.onSurface.withValues(alpha: 0.38),
  );

  final defaultLabelStyle = theme.textTheme.bodyMedium?.copyWith(
    color: !field.enabled
        ? colorScheme.onSurface.withValues(alpha: 0.38)
        : hasError
        ? resolvedErrorColor
        : isFocused
        ? (field.focusedBorderColor ?? colorScheme.primary)
        : colorScheme.onSurfaceVariant,
    fontWeight: isFocused ? FontWeight.w600 : FontWeight.w500,
  );

  final defaultHintStyle = theme.textTheme.bodyLarge?.copyWith(
    color: colorScheme.onSurfaceVariant.withValues(
      alpha: field.enabled ? 0.72 : 0.38,
    ),
  );

  final effectiveCounterText =
      field.counterText ??
      (field.maxLength != null
          ? '${controller.text.length}/${field.maxLength}'
          : null);

  final hasFooter =
      hasError ||
      (helperText != null && helperText.isNotEmpty) ||
      (effectiveCounterText != null && effectiveCounterText.isNotEmpty);

  return Padding(
    padding: field.margin,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: field.enabled
              ? () {
                  if (!focusNode.hasFocus) {
                    focusNode.requestFocus();
                  }
                  field.onTap?.call();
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
                      enabled: field.enabled,
                      readOnly: field.readOnly,
                      autofocus: field.autofocus,
                      obscureText: obscureText,
                      obscuringCharacter: field.obscuringCharacter,
                      autocorrect: field.autocorrect,
                      enableSuggestions: field.enableSuggestions,
                      keyboardType: field.keyboardType,
                      textInputAction: field.textInputAction,
                      textCapitalization: field.textCapitalization,
                      textAlign: field.textAlign,
                      textDirection: field.textDirection,
                      maxLines: maxLines,
                      minLines: field.minLines,
                      expands: field.expands,
                      maxLength: field.maxLength,
                      maxLengthEnforcement: field.maxLengthEnforcement,
                      inputFormatters: field.inputFormatters,
                      autofillHints: field.autofillHints,
                      enableInteractiveSelection:
                          field.enableInteractiveSelection,
                      scrollPadding: field.scrollPadding,
                      style: field.style ?? defaultTextStyle,
                      cursorColor: hasError
                          ? resolvedErrorColor
                          : (field.focusedBorderColor ?? colorScheme.primary),
                      onChanged: (val) {
                        fieldState.didChange(val);
                        field.onChanged?.call(val);
                      },
                      onSubmitted: field.onFieldSubmitted,
                      onEditingComplete: field.onEditingComplete,
                      onTap: field.onTap,
                      onTapOutside: field.onTapOutside,
                      decoration: InputDecoration(
                        labelText: labelText,
                        hintText: field.hintText,
                        prefixText: field.prefixText,
                        suffixText: field.suffixText,
                        labelStyle: field.labelStyle ?? defaultLabelStyle,
                        floatingLabelStyle:
                            field.labelStyle ?? defaultLabelStyle,
                        hintStyle: field.hintStyle ?? defaultHintStyle,
                        floatingLabelBehavior: field.floatingLabelBehavior,
                        isDense: field.isDense,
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
                                    field.errorStyle ??
                                    theme.textTheme.bodySmall?.copyWith(
                                      color: resolvedErrorColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                              )
                            : (helperText != null && helperText.isNotEmpty)
                            ? Text(
                                helperText,
                                style:
                                    field.helperStyle ??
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
