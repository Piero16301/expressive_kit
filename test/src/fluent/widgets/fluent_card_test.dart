import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter/gestures.dart';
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
  group('FluentCard & FluentCardGroup', () {
    testWidgets('static + interactive + group in light and dark mode', (
      tester,
    ) async {
      bool tapped = false;
      await tester.pumpWidget(
        _wrapFluent(
          Column(
            children: [
              const FluentCard(child: Text('Static')),
              FluentCard(
                onTap: () => tapped = true,
                child: const Text('Interactive'),
              ),
              const FluentCardGroup(
                card: ExpressiveCardGroup(
                  title: 'Group',
                  children: [
                    FluentListTile(title: Text('Row 1')),
                    FluentListTile(title: Text('Row 2')),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      final interactive = find.text('Interactive');
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await gesture.moveTo(tester.getCenter(interactive));
      await tester.pumpAndSettle();

      final cardPress = await tester.startGesture(
        tester.getCenter(interactive),
      );
      await tester.pump();
      await cardPress.up();
      await tester.pumpAndSettle();

      await tester.tap(interactive);
      await tester.pumpAndSettle();
      expect(tapped, isTrue);

      await tester.pumpWidget(
        _wrapFluent(
          const FluentCardGroup(
            card: ExpressiveCardGroup(
              title: 'Dark Group',
              showDividers: false,
              children: [FluentCard(child: Text('Dark Card'))],
            ),
          ),
          brightness: Brightness.dark,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Dark Card'), findsOneWidget);
    });
  });
}
