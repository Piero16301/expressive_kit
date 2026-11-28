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

  group('FluentButton', () {
    testWidgets('all named constructors, sizes, states, and dark mode', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ExpressiveTheme.dark(),
          home: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  FluentButton.filled(
                    label: 'Filled',
                    size: ExpressiveButtonSize.extraSmall,
                    icon: const Icon(Icons.add),
                    trailingIcon: const Icon(Icons.arrow_forward),
                    onPressed: () {},
                  ),
                  FluentButton.tonal(
                    label: 'Tonal',
                    size: ExpressiveButtonSize.small,
                    isExpanded: true,
                    onPressed: () {},
                  ),
                  FluentButton.outlined(
                    label: 'Outlined',
                    size: ExpressiveButtonSize.medium,
                    onPressed: () {},
                  ),
                  FluentButton.elevated(
                    label: 'Elevated',
                    size: ExpressiveButtonSize.large,
                    onPressed: () {},
                  ),
                  FluentButton.text(
                    label: 'Text',
                    size: ExpressiveButtonSize.extraLarge,
                    onPressed: () {},
                  ),
                  const FluentButton(
                    label: 'Loading',
                    isLoading: true,
                    onPressed: null,
                  ),
                  const FluentButton.text(
                    label: 'DisabledText',
                    onPressed: null,
                  ),
                  const FluentButton.filled(
                    label: 'DisabledFill',
                    onPressed: null,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      for (final label in ['Filled', 'Tonal', 'Outlined', 'Elevated', 'Text']) {
        await exerciseHoverAndCancel(tester, find.text(label));
      }
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
