import 'package:expressive_kit/src/fluent/theme/fluent_tokens.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_button.dart';
import 'package:expressive_kit/src/fluent/widgets/fluent_icon_button.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations.dart';
import 'package:expressive_kit/src/l10n/generated/expressive_localizations_en.dart';
import 'package:expressive_kit/src/widgets/expressive_button.dart';
import 'package:expressive_kit/src/widgets/expressive_date_picker.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Selectores de fecha, mes y rango análogos de Microsoft Fluent 2 Web.
abstract final class FluentDatePicker {
  static Future<DateTime?> showDayPicker({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    Locale? locale,
    String? helpText,
    String? cancelLabel,
    String? confirmLabel,
  }) {
    return showDialog<DateTime>(
      context: context,
      builder: (_) => FluentDatePickerDialog(
        mode: ExpressiveDatePickerMode.day,
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
    );
  }

  static Future<DateTime?> showMonthPicker({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    Locale? locale,
    String? helpText,
    String? cancelLabel,
    String? confirmLabel,
  }) {
    return showDialog<DateTime>(
      context: context,
      builder: (_) => FluentDatePickerDialog(
        mode: ExpressiveDatePickerMode.month,
        initialDate: initialDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
    );
  }

  static Future<DateTimeRange?> showMonthRangePicker({
    required BuildContext context,
    DateTime? initialStartDate,
    DateTime? initialEndDate,
    DateTime? firstDate,
    DateTime? lastDate,
    Locale? locale,
    String? helpText,
    String? cancelLabel,
    String? confirmLabel,
  }) {
    return showDialog<DateTimeRange>(
      context: context,
      builder: (_) => FluentDatePickerDialog(
        mode: ExpressiveDatePickerMode.monthRange,
        initialStartDate: initialStartDate,
        initialEndDate: initialEndDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
    );
  }

  static Future<DateTimeRange?> showYearRangePicker({
    required BuildContext context,
    DateTime? initialStartDate,
    DateTime? initialEndDate,
    DateTime? firstDate,
    DateTime? lastDate,
    Locale? locale,
    String? helpText,
    String? cancelLabel,
    String? confirmLabel,
  }) {
    return showDialog<DateTimeRange>(
      context: context,
      builder: (_) => FluentDatePickerDialog(
        mode: ExpressiveDatePickerMode.yearRange,
        initialStartDate: initialStartDate,
        initialEndDate: initialEndDate,
        firstDate: firstDate,
        lastDate: lastDate,
        locale: locale,
        helpText: helpText,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
      ),
    );
  }
}

/// Diálogo de calendario análogo de Microsoft Fluent 2 Web con esquinas de 8px,
/// sombra `shadow64`, celdas de 4px y selección de marca.
class FluentDatePickerDialog extends StatefulWidget {
  const FluentDatePickerDialog({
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

  @override
  State<FluentDatePickerDialog> createState() => _FluentDatePickerDialogState();
}

class _FluentDatePickerDialogState extends State<FluentDatePickerDialog> {
  late DateTime _displayedDate;
  DateTime? _selectedDate;
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    if (widget.mode == ExpressiveDatePickerMode.monthRange ||
        widget.mode == ExpressiveDatePickerMode.yearRange) {
      _startDate = widget.initialStartDate;
      _endDate = widget.initialEndDate;
      final anchor = _startDate ?? now;
      _displayedDate = DateTime(anchor.year, anchor.month);
    } else {
      _selectedDate = widget.initialDate;
      final anchor = _selectedDate ?? now;
      _displayedDate = DateTime(anchor.year, anchor.month);
    }
  }

  int get _yearPageStart => (_displayedDate.year ~/ 12) * 12;

  void _navigatePrevious() {
    setState(() {
      switch (widget.mode) {
        case ExpressiveDatePickerMode.day:
          _displayedDate = DateTime(
            _displayedDate.year,
            _displayedDate.month - 1,
          );
        case ExpressiveDatePickerMode.month:
        case ExpressiveDatePickerMode.monthRange:
          _displayedDate = DateTime(_displayedDate.year - 1);
        case ExpressiveDatePickerMode.yearRange:
          _displayedDate = DateTime(_displayedDate.year - 12);
      }
    });
  }

  void _navigateNext() {
    setState(() {
      switch (widget.mode) {
        case ExpressiveDatePickerMode.day:
          _displayedDate = DateTime(
            _displayedDate.year,
            _displayedDate.month + 1,
          );
        case ExpressiveDatePickerMode.month:
        case ExpressiveDatePickerMode.monthRange:
          _displayedDate = DateTime(_displayedDate.year + 1);
        case ExpressiveDatePickerMode.yearRange:
          _displayedDate = DateTime(_displayedDate.year + 12);
      }
    });
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _isSameMonth(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month;

  bool _isDayDisabled(DateTime date) {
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

  bool _isMonthDisabled(DateTime date) {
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

  bool _isYearDisabled(int year) {
    if (widget.firstDate != null && year < widget.firstDate!.year) return true;
    if (widget.lastDate != null && year > widget.lastDate!.year) return true;
    return false;
  }

  void _onDayTapped(DateTime date) {
    if (_isDayDisabled(date)) return;
    setState(() => _selectedDate = date);
  }

  void _onMonthTapped(DateTime date) {
    if (_isMonthDisabled(date)) return;
    setState(() {
      if (widget.mode == ExpressiveDatePickerMode.month) {
        _selectedDate = date;
      } else if (_startDate == null || _endDate != null) {
        _startDate = date;
        _endDate = null;
      } else if (date.isBefore(_startDate!)) {
        _endDate = _startDate;
        _startDate = date;
      } else {
        _endDate = date;
      }
    });
  }

  void _onYearTapped(int year) {
    if (_isYearDisabled(year)) return;
    final date = DateTime(year);
    setState(() {
      if (_startDate == null || _endDate != null) {
        _startDate = date;
        _endDate = null;
      } else if (year < _startDate!.year) {
        _endDate = _startDate;
        _startDate = date;
      } else {
        _endDate = date;
      }
    });
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return '${text[0].toUpperCase()}${text.substring(1)}';
  }

  String _formatDate(DateTime date, String pattern, String localeTag) {
    try {
      return DateFormat(pattern, localeTag).format(date);
    } catch (_) {
      return DateFormat(pattern).format(date);
    }
  }

  String _defaultHelpText(ExpressiveLocalizations l10n) {
    return switch (widget.mode) {
      ExpressiveDatePickerMode.day => l10n.datePickerSelectDate,
      ExpressiveDatePickerMode.month => l10n.datePickerSelectMonth,
      ExpressiveDatePickerMode.monthRange => l10n.datePickerSelectMonthRange,
      ExpressiveDatePickerMode.yearRange => l10n.datePickerSelectYearRange,
    };
  }

  String _headlineString(String localeTag, ExpressiveLocalizations l10n) {
    switch (widget.mode) {
      case ExpressiveDatePickerMode.day:
        if (_selectedDate == null) return l10n.datePickerChooseDay;
        return _capitalize(
          _formatDate(_selectedDate!, 'EEE, MMM d, yyyy', localeTag),
        );
      case ExpressiveDatePickerMode.month:
        if (_selectedDate == null) return l10n.datePickerChooseMonth;
        return _capitalize(_formatDate(_selectedDate!, 'MMMM yyyy', localeTag));
      case ExpressiveDatePickerMode.monthRange:
        if (_startDate == null) return l10n.datePickerChooseMonths;
        final startStr = _capitalize(
          _formatDate(_startDate!, 'MMM', localeTag),
        );
        if (_endDate == null) return '$startStr - ';
        final endStr = _capitalize(
          _formatDate(_endDate!, 'MMM yyyy', localeTag),
        );
        if (_startDate!.year == _endDate!.year) {
          return '$startStr - $endStr';
        }
        final startYrStr = _capitalize(
          _formatDate(_startDate!, 'MMM yyyy', localeTag),
        );
        return '$startYrStr - $endStr';
      case ExpressiveDatePickerMode.yearRange:
        if (_startDate == null) return l10n.datePickerChooseYears;
        final startStr = '${_startDate!.year}';
        if (_endDate == null) return '$startStr - ';
        return '$startStr - ${_endDate!.year}';
    }
  }

  bool get _canConfirm => switch (widget.mode) {
    ExpressiveDatePickerMode.day ||
    ExpressiveDatePickerMode.month => _selectedDate != null,
    ExpressiveDatePickerMode.monthRange ||
    ExpressiveDatePickerMode.yearRange => _startDate != null,
  };

  void _onConfirm() {
    switch (widget.mode) {
      case ExpressiveDatePickerMode.day:
      case ExpressiveDatePickerMode.month:
        if (_selectedDate != null) {
          Navigator.of(context).pop(_selectedDate);
        }
      case ExpressiveDatePickerMode.monthRange:
        if (_startDate != null) {
          final endMonthDate = _endDate ?? _startDate!;
          Navigator.of(context).pop(
            DateTimeRange(
              start: DateTime(_startDate!.year, _startDate!.month),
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
        if (_startDate != null) {
          final endYearDate = _endDate ?? _startDate!;
          Navigator.of(context).pop(
            DateTimeRange(
              start: DateTime(_startDate!.year),
              end: DateTime(endYearDate.year, 12, 31, 23, 59, 59),
            ),
          );
        }
    }
  }

  Widget _buildDayGrid(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final l10n = MaterialLocalizations.of(context);
    final weekdays = l10n.narrowWeekdays;
    final firstDayOffset = l10n.firstDayOfWeekIndex;

    final year = _displayedDate.year;
    final month = _displayedDate.month;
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
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: fluent.neutralForeground2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: rowCount * 36.0,
          child: GridView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisExtent: 36,
            ),
            itemCount: rowCount * 7,
            itemBuilder: (context, index) {
              final dayNumber = index - leadingEmpty + 1;
              if (dayNumber < 1 || dayNumber > daysInMonth) {
                return const SizedBox.shrink();
              }

              final date = DateTime(year, month, dayNumber);
              final isDisabled = _isDayDisabled(date);
              final isSelected =
                  _selectedDate != null && _isSameDay(date, _selectedDate!);
              final isToday = _isSameDay(date, today);

              return GestureDetector(
                onTap: isDisabled ? null : () => _onDayTapped(date),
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
                          ? Border.all(
                              color: fluent.brandBackground,
                              width: 1.5,
                            )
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
              );
            },
          ),
        ),
      ],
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
    final date = DateTime(_displayedDate.year, month);
    final isDisabled = _isMonthDisabled(date);
    final isStart =
        widget.mode == ExpressiveDatePickerMode.monthRange &&
        _startDate != null &&
        _isSameMonth(date, _startDate!);
    final isEnd =
        widget.mode == ExpressiveDatePickerMode.monthRange &&
        _endDate != null &&
        _isSameMonth(date, _endDate!);
    final isInRange =
        widget.mode == ExpressiveDatePickerMode.monthRange &&
        _startDate != null &&
        _endDate != null &&
        date.isAfter(DateTime(_startDate!.year, _startDate!.month)) &&
        date.isBefore(DateTime(_endDate!.year, _endDate!.month)) &&
        !isStart &&
        !isEnd;
    final isSingle =
        widget.mode == ExpressiveDatePickerMode.month &&
        _selectedDate != null &&
        _isSameMonth(date, _selectedDate!);

    return _buildCell(
      context: context,
      label: _capitalize(_formatDate(date, 'MMM', localeTag)),
      isDisabled: isDisabled,
      isSelected: isStart || isEnd || isSingle,
      isInRange: isInRange,
      isToday: _isSameMonth(date, DateTime.now()),
      onTap: isDisabled ? null : () => _onMonthTapped(date),
    );
  }

  Widget _buildYearCell(BuildContext context, int year) {
    final isDisabled = _isYearDisabled(year);
    final isStart = _startDate != null && _startDate!.year == year;
    final isEnd = _endDate != null && _endDate!.year == year;
    final isInRange =
        _startDate != null &&
        _endDate != null &&
        year > _startDate!.year &&
        year < _endDate!.year &&
        !isStart &&
        !isEnd;

    return _buildCell(
      context: context,
      label: '$year',
      isDisabled: isDisabled,
      isSelected: isStart || isEnd,
      isInRange: isInRange,
      isToday: year == DateTime.now().year,
      onTap: isDisabled ? null : () => _onYearTapped(year),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fluent = FluentColors.of(context);
    final l10n = MaterialLocalizations.of(context);
    final expressiveL10n =
        ExpressiveLocalizations.of(context) ?? ExpressiveLocalizationsEn();
    final localeTag =
        (widget.locale ?? Localizations.maybeLocaleOf(context))
            ?.toLanguageTag() ??
        'en';

    final navTitle = switch (widget.mode) {
      ExpressiveDatePickerMode.day => _capitalize(
        _formatDate(_displayedDate, 'MMMM yyyy', localeTag),
      ),
      ExpressiveDatePickerMode.month ||
      ExpressiveDatePickerMode.monthRange => '${_displayedDate.year}',
      ExpressiveDatePickerMode.yearRange =>
        '$_yearPageStart - ${_yearPageStart + 11}',
    };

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
                        widget.helpText ?? _defaultHelpText(expressiveL10n),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: fluent.neutralForeground2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _headlineString(localeTag, expressiveL10n),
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
                          navTitle,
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
                        onPressed: _navigatePrevious,
                      ),
                      const SizedBox(width: 4),
                      FluentIconButton(
                        icon: const HugeIcon(
                          icon: HugeIcons.strokeRoundedArrowRight01,
                        ),
                        tooltip: l10n.nextMonthTooltip,
                        onPressed: _navigateNext,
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
                    ExpressiveDatePickerMode.yearRange => GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 3,
                      childAspectRatio: 1.9,
                      children: List.generate(
                        12,
                        (i) => _buildYearCell(context, _yearPageStart + i),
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
                        onPressed: _canConfirm ? _onConfirm : null,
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
