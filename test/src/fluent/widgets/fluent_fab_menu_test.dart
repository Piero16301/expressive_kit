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

  group('FluentFabMenu', () {
    testWidgets('open, hover, item tap, and overlay close', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            floatingActionButton: FluentFabMenu(
              overlayColor: Colors.black26,
              items: [
                ExpressiveFabMenuItem(
                  icon: const Icon(Icons.share),
                  label: 'Share',
                  onTap: () => tapped = true,
                ),
              ],
            ),
          ),
        ),
      );

      await exerciseHoverAndCancel(tester, find.byType(FluentFabMenu));
      await tester.tap(find.byType(FluentPressable).first);
      await tester.pumpAndSettle();
      expect(find.text('Share'), findsOneWidget);

      await exerciseHoverAndCancel(tester, find.text('Share'));
      await tester.tap(find.text('Share'));
      await tester.pumpAndSettle();
      expect(tapped, isTrue);
      expect(find.text('Share'), findsNothing);

      await tester.tap(find.byType(FluentPressable).first);
      await tester.pumpAndSettle();
      await tester.tap(
        find.byWidgetPredicate(
          (w) =>
              w is GestureDetector && w.behavior == HitTestBehavior.translucent,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Share'), findsNothing);
    });
  });
}
