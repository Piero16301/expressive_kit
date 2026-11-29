import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrapFluent(Widget child, {Brightness brightness = Brightness.light}) {
  return MaterialApp(
    theme: ThemeData(brightness: brightness, useMaterial3: true),
    home: ExpressiveDesignSystemScope(
      designSystem: ExpressiveDesignSystem.fluent,
      child: Scaffold(
        body: SingleChildScrollView(child: Center(child: child)),
      ),
    ),
  );
}

void main() {
  group('FluentDatePicker', () {
    testWidgets('day, month, monthRange, yearRange, nav, cancel, dark', (
      tester,
    ) async {
      DateTime? pickedDay;
      DateTime? pickedMonth;
      DateTimeRange? pickedMonthRange;
      DateTimeRange? pickedYearRange;

      await tester.pumpWidget(
        _wrapFluent(
          Builder(
            builder: (context) => Column(
              children: [
                ElevatedButton(
                  onPressed: () async {
                    pickedDay = await ExpressiveDatePicker.showDayPicker(
                      context: context,
                      initialDate: DateTime(2026, 6, 15),
                      firstDate: DateTime(2026, 6, 5),
                      lastDate: DateTime(2026, 6, 25),
                      designSystem: ExpressiveDesignSystem.fluent,
                    );
                  },
                  child: const Text('Day'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    pickedMonth = await ExpressiveDatePicker.showMonthPicker(
                      context: context,
                      initialDate: DateTime(2026, 6),
                      firstDate: DateTime(2026, 2),
                      lastDate: DateTime(2026, 11),
                      designSystem: ExpressiveDesignSystem.fluent,
                    );
                  },
                  child: const Text('Month'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    pickedMonthRange =
                        await ExpressiveDatePicker.showMonthRangePicker(
                          context: context,
                          initialStartDate: DateTime(2026, 2),
                          initialEndDate: DateTime(2026, 5),
                          designSystem: ExpressiveDesignSystem.fluent,
                        );
                  },
                  child: const Text('MonthRange'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    pickedYearRange =
                        await ExpressiveDatePicker.showYearRangePicker(
                          context: context,
                          initialStartDate: DateTime(2024),
                          initialEndDate: DateTime(2027),
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2030),
                          designSystem: ExpressiveDesignSystem.fluent,
                        );
                  },
                  child: const Text('YearRange'),
                ),
              ],
            ),
          ),
        ),
      );

      await tester.tap(find.text('Day'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentButton).first);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Day'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentIconButton).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentIconButton).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('20'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentButton).last);
      await tester.pumpAndSettle();
      expect(pickedDay, DateTime(2026, 6, 20));

      await tester.tap(find.text('Month'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentIconButton).first);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentIconButton).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Aug'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentButton).last);
      await tester.pumpAndSettle();
      expect(pickedMonth, DateTime(2026, 8));

      await tester.tap(find.text('MonthRange'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sep'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Jan'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apr'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Dec'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentIconButton).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Feb'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentButton).last);
      await tester.pumpAndSettle();
      expect(pickedMonthRange, isNotNull);

      await tester.tap(find.text('YearRange'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentIconButton).last);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentIconButton).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('2022'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('2025'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('2026'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('2022'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentButton).last);
      await tester.pumpAndSettle();
      expect(pickedYearRange, isNotNull);

      await tester.pumpWidget(
        _wrapFluent(
          const FluentDatePickerDialog(
            mode: ExpressiveDatePickerMode.monthRange,
            locale: Locale('xx'),
          ),
          brightness: Brightness.dark,
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Feb'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apr'));
      await tester.pumpAndSettle();
    });
  });
}
