import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/widgets/expressive_date_picker.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Base compartida para los diálogos de selector de fecha, mes y rango.
abstract class ExpressiveBaseDatePickerDialog extends StatefulWidget {
  const ExpressiveBaseDatePickerDialog({
    this.mode = ExpressiveDatePickerMode.day,
    this.initialDate,
    this.initialStartDate,
    this.initialEndDate,
    this.firstDate,
    this.lastDate,
    this.locale,
    this.helpText,
    this.cancelLabel,
    this.confirmLabel,
    super.key,
  });

  final ExpressiveDatePickerMode mode;
  final DateTime? initialDate;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final Locale? locale;
  final String? helpText;
  final String? cancelLabel;
  final String? confirmLabel;
}

/// Estado compartido con toda la lógica de navegación, validación de límites,
/// formateo y confirmación de [ExpressiveBaseDatePickerDialog].
abstract class ExpressiveBaseDatePickerDialogState<
  T extends ExpressiveBaseDatePickerDialog
>
    extends State<T> {
  late DateTime displayedDate;
  DateTime? selectedDate;
  DateTime? startDate;
  DateTime? endDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    if (widget.mode == ExpressiveDatePickerMode.monthRange ||
        widget.mode == ExpressiveDatePickerMode.yearRange) {
      startDate = widget.initialStartDate;
      endDate = widget.initialEndDate;
      final anchor = startDate ?? now;
      displayedDate = DateTime(anchor.year, anchor.month);
    } else {
      selectedDate = widget.initialDate;
      final anchor = selectedDate ?? now;
      displayedDate = DateTime(anchor.year, anchor.month);
    }
  }

  int get yearPageStart => (displayedDate.year ~/ 12) * 12;

  void navigatePrevious() {
    setState(() {
      switch (widget.mode) {
        case ExpressiveDatePickerMode.day:
          displayedDate = DateTime(displayedDate.year, displayedDate.month - 1);
        case ExpressiveDatePickerMode.month:
        case ExpressiveDatePickerMode.monthRange:
          displayedDate = DateTime(displayedDate.year - 1);
        case ExpressiveDatePickerMode.year:
        case ExpressiveDatePickerMode.yearRange:
          displayedDate = DateTime(displayedDate.year - 12);
      }
    });
  }

  void navigateNext() {
    setState(() {
      switch (widget.mode) {
        case ExpressiveDatePickerMode.day:
          displayedDate = DateTime(displayedDate.year, displayedDate.month + 1);
        case ExpressiveDatePickerMode.month:
        case ExpressiveDatePickerMode.monthRange:
          displayedDate = DateTime(displayedDate.year + 1);
        case ExpressiveDatePickerMode.year:
        case ExpressiveDatePickerMode.yearRange:
          displayedDate = DateTime(displayedDate.year + 12);
      }
    });
  }

  bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool isSameMonth(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month;

  bool isDayDisabled(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    if (widget.firstDate != null) {
      final first = DateTime(
        widget.firstDate!.year,
        widget.firstDate!.month,
        widget.firstDate!.day,
      );
      if (day.isBefore(first)) return true;
    }
    if (widget.lastDate != null) {
      final last = DateTime(
        widget.lastDate!.year,
        widget.lastDate!.month,
        widget.lastDate!.day,
      );
      if (day.isAfter(last)) return true;
    }
    return false;
  }

  bool isMonthDisabled(DateTime date) {
    final month = DateTime(date.year, date.month);
    if (widget.firstDate != null &&
        month.isBefore(
          DateTime(widget.firstDate!.year, widget.firstDate!.month),
        )) {
      return true;
    }
    if (widget.lastDate != null &&
        month.isAfter(
          DateTime(widget.lastDate!.year, widget.lastDate!.month),
        )) {
      return true;
    }
    return false;
  }

  bool isYearDisabled(int year) {
    if (widget.firstDate != null && year < widget.firstDate!.year) return true;
    if (widget.lastDate != null && year > widget.lastDate!.year) return true;
    return false;
  }

  void onDayTapped(DateTime date) {
    if (isDayDisabled(date)) return;
    setState(() => selectedDate = date);
  }

  void onMonthTapped(DateTime date) {
    if (isMonthDisabled(date)) return;
    setState(() {
      if (widget.mode == ExpressiveDatePickerMode.month) {
        selectedDate = date;
      } else if (startDate == null || endDate != null) {
        startDate = date;
        endDate = null;
      } else if (date.isBefore(startDate!)) {
        endDate = startDate;
        startDate = date;
      } else {
        endDate = date;
      }
    });
  }

  void onYearTapped(int year) {
    if (isYearDisabled(year)) return;
    final date = DateTime(year);
    setState(() {
      if (widget.mode == ExpressiveDatePickerMode.year) {
        selectedDate = date;
      } else if (startDate == null || endDate != null) {
        startDate = date;
        endDate = null;
      } else if (year < startDate!.year) {
        endDate = startDate;
        startDate = date;
      } else {
        endDate = date;
      }
    });
  }

  String capitalize(String text) {
    if (text.isEmpty) return text;
    return '${text[0].toUpperCase()}${text.substring(1)}';
  }

  String formatDate(DateTime date, String pattern, String localeTag) {
    try {
      return DateFormat(pattern, localeTag).format(date);
    } catch (_) {
      return DateFormat(pattern).format(date);
    }
  }

  String resolveLocaleTag(BuildContext context) =>
      (widget.locale ?? Localizations.maybeLocaleOf(context))
          ?.toLanguageTag() ??
      'en';

  String defaultHelpText(ExpressiveLocalizations l10n) {
    return switch (widget.mode) {
      ExpressiveDatePickerMode.day => l10n.datePickerSelectDate,
      ExpressiveDatePickerMode.month => l10n.datePickerSelectMonth,
      ExpressiveDatePickerMode.monthRange => l10n.datePickerSelectMonthRange,
      ExpressiveDatePickerMode.year => l10n.datePickerSelectYear,
      ExpressiveDatePickerMode.yearRange => l10n.datePickerSelectYearRange,
    };
  }

  String headlineString(String localeTag, ExpressiveLocalizations l10n) {
    switch (widget.mode) {
      case ExpressiveDatePickerMode.day:
        if (selectedDate == null) return l10n.datePickerChooseDay;
        return capitalize(
          formatDate(selectedDate!, 'EEE, MMM d, yyyy', localeTag),
        );
      case ExpressiveDatePickerMode.month:
        if (selectedDate == null) return l10n.datePickerChooseMonth;
        return capitalize(formatDate(selectedDate!, 'MMMM yyyy', localeTag));
      case ExpressiveDatePickerMode.monthRange:
        if (startDate == null) return l10n.datePickerChooseMonths;
        final startStr = capitalize(formatDate(startDate!, 'MMM', localeTag));
        if (endDate == null) return '$startStr - ';
        final endStr = capitalize(formatDate(endDate!, 'MMM yyyy', localeTag));
        if (startDate!.year == endDate!.year) {
          return '$startStr - $endStr';
        }
        final startYrStr = capitalize(
          formatDate(startDate!, 'MMM yyyy', localeTag),
        );
        return '$startYrStr - $endStr';
      case ExpressiveDatePickerMode.year:
        if (selectedDate == null) return l10n.datePickerChooseYear;
        return '${selectedDate!.year}';
      case ExpressiveDatePickerMode.yearRange:
        if (startDate == null) return l10n.datePickerChooseYears;
        final startStr = '${startDate!.year}';
        if (endDate == null) return '$startStr - ';
        return '$startStr - ${endDate!.year}';
    }
  }

  String navTitle(String localeTag) => switch (widget.mode) {
    ExpressiveDatePickerMode.day => capitalize(
      formatDate(displayedDate, 'MMMM yyyy', localeTag),
    ),
    ExpressiveDatePickerMode.month ||
    ExpressiveDatePickerMode.monthRange => '${displayedDate.year}',
    ExpressiveDatePickerMode.year || ExpressiveDatePickerMode.yearRange =>
      '$yearPageStart - ${yearPageStart + 11}',
  };

  bool get canConfirm => switch (widget.mode) {
    ExpressiveDatePickerMode.day ||
    ExpressiveDatePickerMode.month ||
    ExpressiveDatePickerMode.year => selectedDate != null,
    ExpressiveDatePickerMode.monthRange ||
    ExpressiveDatePickerMode.yearRange => startDate != null,
  };

  void onConfirm() {
    switch (widget.mode) {
      case ExpressiveDatePickerMode.day:
      case ExpressiveDatePickerMode.month:
      case ExpressiveDatePickerMode.year:
        if (selectedDate != null) {
          Navigator.of(context).pop(selectedDate);
        }
      case ExpressiveDatePickerMode.monthRange:
        if (startDate != null) {
          final endMonthDate = endDate ?? startDate!;
          Navigator.of(context).pop(
            DateTimeRange(
              start: DateTime(startDate!.year, startDate!.month),
              end: DateTime(
                endMonthDate.year,
                endMonthDate.month + 1,
                0,
                23,
                59,
                59,
              ),
            ),
          );
        }
      case ExpressiveDatePickerMode.yearRange:
        if (startDate != null) {
          final endYearDate = endDate ?? startDate!;
          Navigator.of(context).pop(
            DateTimeRange(
              start: DateTime(startDate!.year),
              end: DateTime(endYearDate.year, 12, 31, 23, 59, 59),
            ),
          );
        }
    }
  }

  Widget buildDayGrid(
    BuildContext context, {
    required double weekdayVerticalPadding,
    required TextStyle? weekdayTextStyle,
    required double rowExtent,
    required Widget Function(
      DateTime date,
      int dayNumber, {
      required bool isDisabled,
      required bool isSelected,
      required bool isToday,
    })
    dayCellBuilder,
  }) {
    final l10n = MaterialLocalizations.of(context);
    final weekdays = l10n.narrowWeekdays;
    final firstDayOffset = l10n.firstDayOfWeekIndex;

    final year = displayedDate.year;
    final month = displayedDate.month;
    final daysInMonth = DateUtils.getDaysInMonth(year, month);
    final firstWeekday = DateTime(year, month).weekday % 7;
    final leadingEmpty = (firstWeekday - firstDayOffset + 7) % 7;
    final totalCells = leadingEmpty + daysInMonth;
    final rowCount = (totalCells / 7).ceil();
    final today = DateTime.now();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: List.generate(7, (index) {
            final label = weekdays[(firstDayOffset + index) % 7];
            return Expanded(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: weekdayVerticalPadding,
                  ),
                  child: Text(label, style: weekdayTextStyle),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: rowCount * rowExtent,
          child: GridView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisExtent: rowExtent,
            ),
            itemCount: rowCount * 7,
            itemBuilder: (context, index) {
              final dayNumber = index - leadingEmpty + 1;
              if (dayNumber < 1 || dayNumber > daysInMonth) {
                return const SizedBox.shrink();
              }
              final date = DateTime(year, month, dayNumber);
              return dayCellBuilder(
                date,
                dayNumber,
                isDisabled: isDayDisabled(date),
                isSelected:
                    selectedDate != null && isSameDay(date, selectedDate!),
                isToday: isSameDay(date, today),
              );
            },
          ),
        ),
      ],
    );
  }
}
