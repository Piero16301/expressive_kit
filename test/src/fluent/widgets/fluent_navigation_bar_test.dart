import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('FluentNavigationBar', () {
    testWidgets('badges, hover, press, and destination selection', (
      tester,
    ) async {
      var navIndex = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: ExpressiveDesignSystemScope(
            designSystem: ExpressiveDesignSystem.fluent,
            child: Scaffold(
              bottomNavigationBar: FluentNavigationBar(
                selectedIndex: navIndex,
                height: 80,
                onDestinationSelected: (i) => navIndex = i,
                destinations: const [
                  ExpressiveNavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Home',
                    showBadgeDot: true,
                  ),
                  ExpressiveNavigationDestination(
                    icon: Icon(Icons.mail_outline),
                    label: 'Inbox',
                    badgeText: '5',
                  ),
                ],
              ),
              body: const SizedBox.shrink(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final inbox = find.text('Inbox');
      final navMouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
      );
      await navMouse.addPointer(location: Offset.zero);
      await navMouse.moveTo(tester.getCenter(inbox));
      await tester.pump();
      final navPress = await tester.startGesture(tester.getCenter(inbox));
      await tester.pump();
      await navPress.cancel();
      await tester.pumpAndSettle();
      await navMouse.removePointer();

      await tester.tap(inbox);
      await tester.pumpAndSettle();
      expect(navIndex, 1);
    });
  });
}
