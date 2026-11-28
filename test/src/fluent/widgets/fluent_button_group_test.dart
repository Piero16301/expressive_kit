import 'dart:ui';

import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> exerciseHoverAndCancel(
    WidgetTester tester,
    Finder target,
  ) async {
    final center = tester.getCenter(target);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(center);
    await tester.pump();
    await mouse.moveTo(Offset.zero);
    await tester.pump();
    await mouse.removePointer();

    final touch = await tester.startGesture(center);
    await tester.pump();
    await touch.cancel();
    await tester.pump();
  }

  group('FluentButtonGroup', () {
    testWidgets('isExpanded false, icons, and hover', (tester) async {
      var selected = 1;
      await tester.pumpWidget(
        MaterialApp(
          theme: ExpressiveTheme.dark(),
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) => FluentButtonGroup<int>(
                isExpanded: false,
                selectedValue: selected,
                onSelected: (v) => setState(() => selected = v),
                items: const [
                  ExpressiveButtonGroupItem(
                    value: 1,
                    label: 'A',
                    icon: Icon(Icons.star),
                  ),
                  ExpressiveButtonGroupItem(
                    value: 2,
                    label: 'B',
                    icon: Icon(Icons.circle),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      await exerciseHoverAndCancel(tester, find.text('A'));
      final pressA = await tester.startGesture(
        tester.getCenter(find.text('A')),
      );
      await tester.pump(const Duration(milliseconds: 120));
      await pressA.cancel();
      await tester.pump();

      await exerciseHoverAndCancel(tester, find.text('B'));
      final pressB = await tester.startGesture(
        tester.getCenter(find.text('B')),
      );
      await tester.pump(const Duration(milliseconds: 120));
      await pressB.cancel();
      await tester.pump();

      await tester.tap(find.text('B'));
      await tester.pump();
      expect(selected, 2);

      // Height 48 mapping + selectedColor override + light theme
      await tester.pumpWidget(
        MaterialApp(
          theme: ExpressiveTheme.light(),
          home: Scaffold(
            body: Column(
              children: [
                FluentButtonGroup<int>(
                  height: 48,
                  selectedValue: 1,
                  onSelected: (_) {},
                  items: const [
                    ExpressiveButtonGroupItem(value: 1, label: 'One'),
                    ExpressiveButtonGroupItem(value: 2, label: 'Two'),
                  ],
                ),
                FluentButtonGroup<int>(
                  selectedColor: Colors.blue.withValues(alpha: 0.1),
                  selectedValue: 1,
                  onSelected: (_) {},
                  items: const [
                    ExpressiveButtonGroupItem(value: 1, label: 'Three'),
                    ExpressiveButtonGroupItem(value: 2, label: 'Four'),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('One'), findsOneWidget);
    });
  });
}
