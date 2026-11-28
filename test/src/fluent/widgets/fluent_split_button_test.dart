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

  group('FluentSplitButton', () {
    testWidgets('all variants, sizes, disabled, and hover', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ExpressiveTheme.dark(),
          home: Scaffold(
            body: Column(
              children: [
                FluentSplitButton(
                  label: 'XS Filled',
                  size: ExpressiveButtonSize.extraSmall,
                  leadingIcon: const Icon(Icons.save),
                  onPressed: () {},
                  onTrailingPressed: () {},
                ),
                FluentSplitButton(
                  label: 'S Tonal',
                  size: ExpressiveButtonSize.small,
                  variant: ExpressiveButtonVariant.tonal,
                  onPressed: () {},
                  onTrailingPressed: () {},
                ),
                FluentSplitButton(
                  label: 'M Elevated',
                  size: ExpressiveButtonSize.medium,
                  variant: ExpressiveButtonVariant.elevated,
                  onPressed: () {},
                  onTrailingPressed: () {},
                ),
                FluentSplitButton(
                  label: 'L Outlined',
                  size: ExpressiveButtonSize.large,
                  variant: ExpressiveButtonVariant.outlined,
                  onPressed: () {},
                  onTrailingPressed: () {},
                ),
                FluentSplitButton(
                  label: 'XL Text',
                  size: ExpressiveButtonSize.extraLarge,
                  variant: ExpressiveButtonVariant.text,
                  onPressed: () {},
                  onTrailingPressed: () {},
                ),
                const FluentSplitButton(
                  label: 'Disabled',
                  variant: ExpressiveButtonVariant.text,
                  onPressed: null,
                  onTrailingPressed: null,
                ),
                const FluentSplitButton(
                  label: 'Disabled Fill',
                  variant: ExpressiveButtonVariant.filled,
                  onPressed: null,
                  onTrailingPressed: null,
                ),
              ],
            ),
          ),
        ),
      );

      await exerciseHoverAndCancel(tester, find.text('XS Filled'));
      await exerciseHoverAndCancel(tester, find.text('M Elevated'));
      await exerciseHoverAndCancel(tester, find.text('L Outlined'));
      await exerciseHoverAndCancel(tester, find.text('XL Text'));

      final splitRect = tester.getRect(find.byType(FluentSplitButton).first);
      await exerciseHoverAndCancel(
        tester,
        find.byWidgetPredicate(
          (w) =>
              w is FluentPressable &&
              tester.getRect(find.byWidget(w)).right == splitRect.right,
        ),
      );
    });
  });
}
