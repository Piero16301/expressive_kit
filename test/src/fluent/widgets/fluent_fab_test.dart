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

  group('FluentFab & FluentExtendedFab', () {
    testWidgets('sizes, disabled, tooltip, hover, and press', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ExpressiveTheme.dark(),
          home: Scaffold(
            body: Wrap(
              children: [
                FluentFab(
                  icon: const Icon(Icons.add),
                  size: ExpressiveFabSize.small,
                  tooltip: 'Small',
                  onPressed: () {},
                ),
                FluentFab(
                  icon: const Icon(Icons.edit),
                  size: ExpressiveFabSize.large,
                  onPressed: () {},
                ),
                const FluentFab(icon: Icon(Icons.block), onPressed: null),
                FluentExtendedFab(
                  label: 'New',
                  icon: const Icon(Icons.add),
                  tooltip: 'Extended',
                  onPressed: () {},
                ),
                const FluentExtendedFab(
                  label: 'Disabled',
                  icon: Icon(Icons.block),
                  onPressed: null,
                ),
              ],
            ),
          ),
        ),
      );

      await exerciseHoverAndCancel(tester, find.byIcon(Icons.add).first);
      final fabPress = await tester.startGesture(
        tester.getCenter(find.byIcon(Icons.add).first),
      );
      await tester.pump(const Duration(milliseconds: 120));
      await fabPress.up();
      await tester.pump();

      await exerciseHoverAndCancel(tester, find.text('New'));
      final extPress = await tester.startGesture(
        tester.getCenter(find.text('New')),
      );
      await tester.pump(const Duration(milliseconds: 120));
      await extPress.up();
      await tester.pump();
    });
  });
}
