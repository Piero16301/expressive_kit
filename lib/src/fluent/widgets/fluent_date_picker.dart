import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_button.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_icon_button.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations_en.dart';
import 'package:expressive_kit/src/shared/date_picker_base.dart';
import 'package:expressive_kit/src/widgets/expressive_button.dart';
import 'package:expressive_kit/src/widgets/expressive_date_picker.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Diálogo de calendario análogo de Microsoft Fluent 2 Web con esquinas de 8px,
/// sombra `shadow64`, celdas de 4px y selección de marca.
class FluentDatePickerDialog extends ExpressiveBaseDatePickerDialog {
  const FluentDatePickerDialog({
    super.mode,
    super.initialDate,
    super.initialStartDate,
    super.initialEndDate,
    super.firstDate,
    super.lastDate,
    super.locale,
    super.helpText,
    super.cancelLabel,
    super.confirmLabel,
    super.key,
  });

  @override
  State<FluentDatePickerDialog> createState() => _FluentDatePickerDialogState();
}

class _FluentDatePickerDialogState
    extends ExpressiveBaseDatePickerDialogState<FluentDatePickerDialog> {
  Widget _buildDayGrid(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);

    return buildDayGrid(
      context,
      weekdayVerticalPadding: 4,
      weekdayTextStyle: theme.textTheme.labelSmall?.copyWith(
        color: fluent.neutralForeground2,
        fontWeight: FontWeight.w600,
      ),
      rowExtent: 36,
      dayCellBuilder:
          (
            date,
            dayNumber, {
            required isDisabled,
            required isSelected,
            required isToday,
          }) => GestureDetector(
            onTap: isDisabled ? null : () => onDayTapped(date),
            behavior: HitTestBehavior.opaque,
            child: Center(
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    FluentTokens.radiusMedium,
                  ),
                  color: isSelected
                      ? fluent.brandBackground
                      : Colors.transparent,
                  border: isToday && !isSelected
                      ? Border.all(color: fluent.brandBackground, width: 1.5)
                      : null,
                ),
                child: Center(
                  child: Text(
                    '$dayNumber',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 13,
                      color: isDisabled
                          ? fluent.neutralForegroundDisabled
                          : isSelected
                          ? fluent.onBrand
                          : isToday
                          ? fluent.brandForeground
                          : fluent.neutralForeground1,
                      fontWeight: isSelected || isToday
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
          ),
    );
  }

  Widget _buildCell({
    required BuildContext context,
    required String label,
    required bool isDisabled,
    required bool isSelected,
    required bool isInRange,
    required bool isToday,
    required VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final colorScheme = theme.colorScheme;
    final rangeColor = theme.brightness == Brightness.light
        ? Color.lerp(colorScheme.primaryContainer, colorScheme.primary, 0.12)!
        : colorScheme.primaryContainer;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(FluentTokens.radiusMedium),
          color: isSelected
              ? fluent.brandBackground
              : isInRange
              ? rangeColor
              : Colors.transparent,
          border: isToday && !isSelected
              ? Border.all(color: fluent.brandBackground, width: 1.5)
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 13,
              color: isDisabled
                  ? fluent.neutralForegroundDisabled
                  : isSelected
                  ? fluent.onBrand
                  : isToday
                  ? fluent.brandForeground
                  : fluent.neutralForeground1,
              fontWeight: isSelected || isToday
                  ? FontWeight.w600
                  : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMonthCell(BuildContext context, int month, String localeTag) {
    final date = DateTime(displayedDate.year, month);
    final isDisabled = isMonthDisabled(date);
    final isStart =
        widget.mode == ExpressiveDatePickerMode.monthRange &&
        startDate != null &&
        isSameMonth(date, startDate!);
    final isEnd =
        widget.mode == ExpressiveDatePickerMode.monthRange &&
        endDate != null &&
        isSameMonth(date, endDate!);
    final isInRange =
        widget.mode == ExpressiveDatePickerMode.monthRange &&
        startDate != null &&
        endDate != null &&
        date.isAfter(DateTime(startDate!.year, startDate!.month)) &&
        date.isBefore(DateTime(endDate!.year, endDate!.month)) &&
        !isStart &&
        !isEnd;
    final isSingle =
        widget.mode == ExpressiveDatePickerMode.month &&
        selectedDate != null &&
        isSameMonth(date, selectedDate!);

    return _buildCell(
      context: context,
      label: capitalize(formatDate(date, 'MMM', localeTag)),
      isDisabled: isDisabled,
      isSelected: isStart || isEnd || isSingle,
      isInRange: isInRange,
      isToday: isSameMonth(date, DateTime.now()),
      onTap: isDisabled ? null : () => onMonthTapped(date),
    );
  }

  Widget _buildYearCell(BuildContext context, int year) {
    final isDisabled = isYearDisabled(year);
    final isStart =
        widget.mode == ExpressiveDatePickerMode.yearRange &&
        startDate != null &&
        startDate!.year == year;
    final isEnd =
        widget.mode == ExpressiveDatePickerMode.yearRange &&
        endDate != null &&
        endDate!.year == year;
    final isInRange =
        widget.mode == ExpressiveDatePickerMode.yearRange &&
        startDate != null &&
        endDate != null &&
        year > startDate!.year &&
        year < endDate!.year &&
        !isStart &&
        !isEnd;
    final isSingle =
        widget.mode == ExpressiveDatePickerMode.year &&
        selectedDate != null &&
        selectedDate!.year == year;

    return _buildCell(
      context: context,
      label: '$year',
      isDisabled: isDisabled,
      isSelected: isStart || isEnd || isSingle,
      isInRange: isInRange,
      isToday: year == DateTime.now().year,
      onTap: isDisabled ? null : () => onYearTapped(year),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final l10n = MaterialLocalizations.of(context);
    final expressiveL10n =
        ExpressiveLocalizations.of(context) ?? ExpressiveLocalizationsEn();
    final localeTag = resolveLocaleTag(context);
    final currentNavTitle = navTitle(localeTag);

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: Container(
          decoration: BoxDecoration(
            color: fluent.neutralBackground1,
            borderRadius: BorderRadius.circular(FluentTokens.radiusLarge),
            border: Border.all(color: fluent.neutralStroke2, width: 1),
            boxShadow: FluentTokens.shadow64(fluent.brightness),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.helpText ?? defaultHelpText(expressiveL10n),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: fluent.neutralForeground2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        headlineString(localeTag, expressiveL10n),
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: fluent.neutralForeground1,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, thickness: 1, color: fluent.neutralStroke2),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 12, 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          currentNavTitle,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: fluent.neutralForeground1,
                          ),
                        ),
                      ),
                      FluentIconButton(
                        icon: const HugeIcon(
                          icon: HugeIcons.strokeRoundedArrowLeft01,
                        ),
                        tooltip: l10n.previousMonthTooltip,
                        onPressed: navigatePrevious,
                      ),
                      const SizedBox(width: 4),
                      FluentIconButton(
                        icon: const HugeIcon(
                          icon: HugeIcons.strokeRoundedArrowRight01,
                        ),
                        tooltip: l10n.nextMonthTooltip,
                        onPressed: navigateNext,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: switch (widget.mode) {
                    ExpressiveDatePickerMode.day => _buildDayGrid(context),
                    ExpressiveDatePickerMode.month ||
                    ExpressiveDatePickerMode.monthRange => GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 3,
                      childAspectRatio: 1.9,
                      children: List.generate(
                        12,
                        (i) => _buildMonthCell(context, i + 1, localeTag),
                      ),
                    ),
                    ExpressiveDatePickerMode.year ||
                    ExpressiveDatePickerMode.yearRange => GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 3,
                      childAspectRatio: 1.9,
                      children: List.generate(
                        12,
                        (i) => _buildYearCell(context, yearPageStart + i),
                      ),
                    ),
                  },
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      FluentButton(
                        variant: ExpressiveButtonVariant.outlined,
                        onPressed: () => Navigator.of(context).pop(),
                        label: widget.cancelLabel ?? l10n.cancelButtonLabel,
                      ),
                      const SizedBox(width: 8),
                      FluentButton(
                        variant: ExpressiveButtonVariant.filled,
                        onPressed: canConfirm ? onConfirm : null,
                        label: widget.confirmLabel ?? l10n.okButtonLabel,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
