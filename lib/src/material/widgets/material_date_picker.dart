import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations_en.dart';
import 'package:expressive_kit/src/shared/date_picker_base.dart';
import 'package:expressive_kit/src/widgets/widgets.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

/// Implementación Material 3 Expressive de [ExpressiveDatePickerDialog].
class MaterialExpressiveDatePickerDialog
    extends ExpressiveBaseDatePickerDialog {
  const MaterialExpressiveDatePickerDialog({
    super.mode = ExpressiveDatePickerMode.day,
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
  State<MaterialExpressiveDatePickerDialog> createState() =>
      _MaterialExpressiveDatePickerDialogState();
}

class _MaterialExpressiveDatePickerDialogState
    extends
        ExpressiveBaseDatePickerDialogState<
          MaterialExpressiveDatePickerDialog
        > {
  Widget _buildDayGrid(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return buildDayGrid(
      context,
      weekdayVerticalPadding: 6,
      weekdayTextStyle: theme.textTheme.labelMedium?.copyWith(
        color: colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w600,
      ),
      rowExtent: 44,
      dayCellBuilder:
          (
            date,
            dayNumber, {
            required isDisabled,
            required isSelected,
            required isToday,
          }) => InkResponse(
            onTap: isDisabled ? null : () => onDayTapped(date),
            radius: 20,
            child: Center(
              child: AnimatedContainer(
                duration: ExpressiveMotion.durationShort,
                curve: ExpressiveMotion.springGentle,
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? colorScheme.primary : Colors.transparent,
                  border: isToday && !isSelected
                      ? Border.all(color: colorScheme.primary, width: 1)
                      : null,
                ),
                child: Center(
                  child: Text(
                    '$dayNumber',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: isDisabled
                          ? colorScheme.onSurface.withValues(alpha: 0.38)
                          : isSelected
                          ? colorScheme.onPrimary
                          : isToday
                          ? colorScheme.primary
                          : colorScheme.onSurface,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
          ),
    );
  }

  Widget _buildMonthCell(BuildContext context, int month, String localeTag) {
    final date = DateTime(displayedDate.year, month);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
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
    final isSingleSelected =
        widget.mode == ExpressiveDatePickerMode.month &&
        selectedDate != null &&
        isSameMonth(date, selectedDate!);
    final isToday = isSameMonth(date, DateTime.now());
    final isSelectedCircle = isStart || isEnd || isSingleSelected;

    final rangeColor = theme.brightness == Brightness.light
        ? Color.lerp(colorScheme.primaryContainer, colorScheme.primary, 0.12)!
        : colorScheme.primaryContainer;

    final pillContent = AnimatedContainer(
      duration: ExpressiveMotion.durationShort,
      curve: ExpressiveMotion.springGentle,
      width: 52,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isSelectedCircle ? colorScheme.primary : Colors.transparent,
        border: isToday && !isSelectedCircle
            ? Border.all(color: colorScheme.primary, width: 1.5)
            : null,
      ),
      child: Center(
        child: Text(
          capitalize(formatDate(date, 'MMM', localeTag)),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isDisabled
                ? colorScheme.onSurface.withValues(alpha: 0.38)
                : isSelectedCircle
                ? colorScheme.onPrimary
                : isToday
                ? colorScheme.primary
                : isInRange
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurface,
            fontWeight: isToday || isSelectedCircle
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
    );

    if (widget.mode == ExpressiveDatePickerMode.monthRange) {
      final hasRightConnection =
          isStart &&
          endDate != null &&
          DateTime(
            startDate!.year,
            startDate!.month,
          ).isBefore(DateTime(endDate!.year, endDate!.month));
      final hasLeftConnection =
          isEnd &&
          startDate != null &&
          DateTime(
            startDate!.year,
            startDate!.month,
          ).isBefore(DateTime(endDate!.year, endDate!.month));

      return _RangeGridCell(
        onTap: isDisabled ? null : () => onMonthTapped(date),
        hasRightConnection: hasRightConnection,
        hasLeftConnection: hasLeftConnection,
        isInRange: isInRange,
        rangeColor: rangeColor,
        pillWidth: 52,
        pillHeight: 40,
        child: pillContent,
      );
    }

    return InkResponse(
      onTap: isDisabled ? null : () => onMonthTapped(date),
      radius: 24,
      child: Center(child: pillContent),
    );
  }

  Widget _buildYearCell(BuildContext context, int year) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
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
    final isSingleSelected =
        widget.mode == ExpressiveDatePickerMode.year &&
        selectedDate != null &&
        selectedDate!.year == year;
    final isToday = year == DateTime.now().year;
    final isSelectedCircle = isStart || isEnd || isSingleSelected;

    final rangeColor = theme.brightness == Brightness.light
        ? Color.lerp(colorScheme.primaryContainer, colorScheme.primary, 0.12)!
        : colorScheme.primaryContainer;

    final pillContent = AnimatedContainer(
      duration: ExpressiveMotion.durationShort,
      curve: ExpressiveMotion.springGentle,
      width: 56,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isSelectedCircle ? colorScheme.primary : Colors.transparent,
        border: isToday && !isSelectedCircle
            ? Border.all(color: colorScheme.primary, width: 1.5)
            : null,
      ),
      child: Center(
        child: Text(
          '$year',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isDisabled
                ? colorScheme.onSurface.withValues(alpha: 0.38)
                : isSelectedCircle
                ? colorScheme.onPrimary
                : isToday
                ? colorScheme.primary
                : isInRange
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurface,
            fontWeight: isToday || isSelectedCircle
                ? FontWeight.w700
                : FontWeight.w500,
          ),
        ),
      ),
    );

    if (widget.mode == ExpressiveDatePickerMode.yearRange) {
      final hasRightConnection =
          isStart && endDate != null && startDate!.year < endDate!.year;
      final hasLeftConnection =
          isEnd && startDate != null && startDate!.year < endDate!.year;

      return _RangeGridCell(
        onTap: isDisabled ? null : () => onYearTapped(year),
        hasRightConnection: hasRightConnection,
        hasLeftConnection: hasLeftConnection,
        isInRange: isInRange,
        rangeColor: rangeColor,
        pillWidth: 56,
        pillHeight: 40,
        child: pillContent,
      );
    }

    return InkResponse(
      onTap: isDisabled ? null : () => onYearTapped(year),
      radius: 24,
      child: Center(child: pillContent),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final l10n = MaterialLocalizations.of(context);
    final expressiveL10n =
        ExpressiveLocalizations.of(context) ?? ExpressiveLocalizationsEn();
    final localeTag =
        (widget.locale ?? Localizations.maybeLocaleOf(context))
            ?.toLanguageTag() ??
        'en';

    final navTitle = switch (widget.mode) {
      ExpressiveDatePickerMode.day => capitalize(
        formatDate(displayedDate, 'MMMM yyyy', localeTag),
      ),
      ExpressiveDatePickerMode.month ||
      ExpressiveDatePickerMode.monthRange => '${displayedDate.year}',
      ExpressiveDatePickerMode.year || ExpressiveDatePickerMode.yearRange =>
        '$yearPageStart - ${yearPageStart + 11}',
    };

    return Dialog(
      backgroundColor: colorScheme.surfaceContainerHigh,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 24,
                  top: 24,
                  right: 24,
                  bottom: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.helpText ?? defaultHelpText(expressiveL10n),
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      headlineString(localeTag, expressiveL10n),
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Divider(
                height: 1,
                thickness: 1,
                color: colorScheme.outlineVariant,
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 12,
                  top: 4,
                  bottom: 4,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          navTitle,
                          style: textTheme.titleMedium?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    ExpressiveIconButton.circle(
                      size: ExpressiveIconButtonSize.medium,
                      variant: ExpressiveIconButtonVariant.standard,
                      designSystem: ExpressiveDesignSystem.material,
                      icon: const HugeIcon(
                        icon: HugeIcons.strokeRoundedArrowLeft01,
                      ),
                      onPressed: navigatePrevious,
                    ),
                    const SizedBox(width: 4),
                    ExpressiveIconButton.circle(
                      size: ExpressiveIconButtonSize.medium,
                      variant: ExpressiveIconButtonVariant.standard,
                      designSystem: ExpressiveDesignSystem.material,
                      icon: const HugeIcon(
                        icon: HugeIcons.strokeRoundedArrowRight01,
                      ),
                      onPressed: navigateNext,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: widget.mode == ExpressiveDatePickerMode.day
                    ? _buildDayGrid(context)
                    : SizedBox(
                        height: 210,
                        child: GridView.builder(
                          padding: EdgeInsets.zero,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                childAspectRatio: 1.2,
                              ),
                          itemCount: 12,
                          itemBuilder: (context, index) {
                            if (widget.mode == ExpressiveDatePickerMode.year ||
                                widget.mode ==
                                    ExpressiveDatePickerMode.yearRange) {
                              return _buildYearCell(
                                context,
                                yearPageStart + index,
                              );
                            }
                            return _buildMonthCell(
                              context,
                              index + 1,
                              localeTag,
                            );
                          },
                        ),
                      ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ExpressiveButton.text(
                      size: ExpressiveButtonSize.small,
                      designSystem: ExpressiveDesignSystem.material,
                      label: widget.cancelLabel ?? l10n.cancelButtonLabel,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const SizedBox(width: 8),
                    ExpressiveButton.filled(
                      size: ExpressiveButtonSize.small,
                      designSystem: ExpressiveDesignSystem.material,
                      label: widget.confirmLabel ?? l10n.okButtonLabel,
                      onPressed: canConfirm ? onConfirm : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RangeGridCell extends StatelessWidget {
  const _RangeGridCell({
    required this.onTap,
    required this.hasRightConnection,
    required this.hasLeftConnection,
    required this.isInRange,
    required this.rangeColor,
    required this.pillWidth,
    required this.pillHeight,
    required this.child,
  });

  final VoidCallback? onTap;
  final bool hasRightConnection;
  final bool hasLeftConnection;
  final bool isInRange;
  final Color rangeColor;
  final double pillWidth;
  final double pillHeight;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    const double bandInset = 5.0;
    final bandHeight = pillHeight + bandInset * 2;
    final bandRadius = Radius.circular(bandHeight / 2);

    return InkResponse(
      onTap: onTap,
      radius: 24,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cellWidth = constraints.maxWidth;
          final outerOffset = ((cellWidth - pillWidth) / 2 - bandInset).clamp(
            0.0,
            cellWidth,
          );

          return Stack(
            alignment: Alignment.center,
            children: [
              if (hasRightConnection)
                Positioned(
                  left: outerOffset,
                  right: 0,
                  height: bandHeight,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: rangeColor,
                      borderRadius: BorderRadius.horizontal(left: bandRadius),
                    ),
                  ),
                ),
              if (hasLeftConnection)
                Positioned(
                  left: 0,
                  right: outerOffset,
                  height: bandHeight,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: rangeColor,
                      borderRadius: BorderRadius.horizontal(right: bandRadius),
                    ),
                  ),
                ),
              if (isInRange)
                Positioned(
                  left: 0,
                  right: 0,
                  height: bandHeight,
                  child: ColoredBox(color: rangeColor),
                ),
              Center(child: child),
            ],
          );
        },
      ),
    );
  }
}
