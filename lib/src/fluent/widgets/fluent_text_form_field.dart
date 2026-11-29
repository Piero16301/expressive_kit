import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations_en.dart';
import 'package:expressive_kit/src/motion/expressive_motion.dart';
import 'package:expressive_kit/src/widgets/expressive_text_form_field.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Renderizador compartido de Microsoft Fluent 2 Web para campos de texto de
/// formulario cuando el sistema resuelto es Fluent.
Widget buildFluentTextFormField({
  required BuildContext context,
  required ExpressiveTextFormField field,
  required TextEditingController controller,
  required FocusNode focusNode,
  required bool isFocused,
  required bool obscureText,
  required VoidCallback onClear,
  required VoidCallback onTogglePassword,
  required FormFieldState<String> fieldState,
}) {
  final theme = Theme.of(context);
  final labelText = field.labelText;
  final helperText = field.helperText;
  final prefixIcon = field.prefixIcon;
  final suffixIcon = field.suffixIcon;
  final maxLines = field.maxLines;
  final fluent = FluentColors.of(context);
  final expressiveL10n =
      ExpressiveLocalizations.of(context) ?? ExpressiveLocalizationsEn();

  final effectiveErrorText = field.errorText ?? fieldState.errorText;
  final hasError = effectiveErrorText != null && effectiveErrorText.isNotEmpty;
  final resolvedErrorColor = field.errorColor ?? fluent.dangerBackground;

  final baseBg = switch (field.variant) {
    ExpressiveTextFormFieldVariant.filled =>
      field.enabled
          ? fluent.neutralBackground3
          : fluent.neutralBackgroundDisabled,
    ExpressiveTextFormFieldVariant.outlined =>
      field.enabled
          ? fluent.neutralBackground1
          : fluent.neutralBackgroundDisabled,
    ExpressiveTextFormFieldVariant.tonal =>
      field.enabled
          ? fluent.neutralBackground2
          : fluent.neutralBackgroundDisabled,
  };

  final effectiveBg = isFocused
      ? (field.focusedBackgroundColor ?? fluent.neutralBackground1)
      : (field.backgroundColor ?? baseBg);

  final effectiveBorderColor = hasError
      ? resolvedErrorColor
      : !field.enabled
      ? fluent.neutralStrokeDisabled
      : isFocused
      ? (field.focusedBorderColor ?? fluent.neutralStroke1)
      : (field.borderColor ?? fluent.neutralStroke1);

  final bottomAccentColor = hasError
      ? resolvedErrorColor
      : isFocused
      ? (field.focusedBorderColor ?? fluent.brandBackground)
      : field.enabled
      ? fluent.neutralStrokeAccessible
      : fluent.neutralStrokeDisabled;

  final effectiveRadius = isFocused
      ? (field.focusedBorderRadius ??
            field.borderRadius ??
            BorderRadius.circular(FluentTokens.radiusMedium))
      : (field.borderRadius ??
            BorderRadius.circular(FluentTokens.radiusMedium));

  final showClear =
      field.showClearButton &&
      field.enabled &&
      !field.readOnly &&
      controller.text.isNotEmpty;
  final showPassword = field.obscureText && field.showPasswordToggle;

  final effectivePadding =
      field.contentPadding ??
      EdgeInsets.symmetric(horizontal: 10, vertical: field.isDense ? 4 : 6);

  final iconColor = !field.enabled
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
        if (labelText != null && labelText.isNotEmpty) ...[
          Text(
            labelText,
            style:
                field.labelStyle ??
                theme.textTheme.labelMedium?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: !field.enabled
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
                  textAlignVertical: TextAlignVertical.center,
                  textDirection: field.textDirection,
                  maxLines: obscureText ? 1 : maxLines,
                  minLines: field.minLines,
                  expands: field.expands,
                  maxLength: field.maxLength,
                  maxLengthEnforcement: field.maxLengthEnforcement,
                  inputFormatters: field.inputFormatters,
                  autofillHints: field.autofillHints,
                  enableInteractiveSelection: field.enableInteractiveSelection,
                  scrollPadding: field.scrollPadding,
                  style:
                      field.style ??
                      theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        color: field.enabled
                            ? fluent.neutralForeground1
                            : fluent.neutralForegroundDisabled,
                      ),
                  onChanged: (val) {
                    fieldState.didChange(val);
                    field.onChanged?.call(val);
                  },
                  onSubmitted: field.onFieldSubmitted,
                  onEditingComplete: field.onEditingComplete,
                  onTap: field.onTap,
                  onTapOutside: field.onTapOutside,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: field.hintText,
                    hintStyle:
                        field.hintStyle ??
                        theme.textTheme.bodyMedium?.copyWith(
                          fontSize: 14,
                          color: field.enabled
                              ? fluent.neutralForeground4
                              : fluent.neutralForegroundDisabled,
                        ),
                    prefixText: field.prefixText,
                    suffixText: field.suffixText,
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
                            field.errorStyle ??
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
                            field.helperStyle ??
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
