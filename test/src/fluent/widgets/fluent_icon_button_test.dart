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

  group('FluentIconButton', () {
    testWidgets('constructors, variants, sizes, badges, tooltip, and hover', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ExpressiveTheme.dark(),
          home: Scaffold(
            body: Wrap(
              children: [
                FluentIconButton.circle(
                  icon: const Icon(Icons.home),
                  variant: ExpressiveIconButtonVariant.standard,
                  size: ExpressiveIconButtonSize.small,
                  tooltip: 'Home',
                  showBadgeDot: true,
                  onPressed: () {},
                ),
                FluentIconButton.squircle(
                  icon: const Icon(Icons.star),
                  variant: ExpressiveIconButtonVariant.tonal,
                  size: ExpressiveIconButtonSize.medium,
                  badgeText: '9',
                  onPressed: () {},
                ),
                FluentIconButton(
                  icon: const Icon(Icons.check),
                  variant: ExpressiveIconButtonVariant.filled,
                  size: ExpressiveIconButtonSize.large,
                  onPressed: () {},
                ),
                FluentIconButton(
                  icon: const Icon(Icons.edit),
                  variant: ExpressiveIconButtonVariant.outlined,
                  onPressed: () {},
                ),
                const FluentIconButton(
                  icon: Icon(Icons.block),
                  variant: ExpressiveIconButtonVariant.standard,
                  onPressed: null,
                ),
                const FluentIconButton(
                  icon: Icon(Icons.lock),
                  variant: ExpressiveIconButtonVariant.filled,
                  onPressed: null,
                ),
              ],
            ),
          ),
        ),
      );

      await exerciseHoverAndCancel(tester, find.byIcon(Icons.home));
      final stdIconPress = await tester.startGesture(
        tester.getCenter(find.byIcon(Icons.home)),
      );
      await tester.pump(const Duration(milliseconds: 120));
      await stdIconPress.cancel();
      await tester.pump();
      await exerciseHoverAndCancel(tester, find.byIcon(Icons.star));
      await exerciseHoverAndCancel(tester, find.byIcon(Icons.check));
      await exerciseHoverAndCancel(tester, find.byIcon(Icons.edit));
      expect(find.text('9'), findsOneWidget);
    });
  });
}
