import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrapFluent(Widget child) {
  return MaterialApp(
    theme: ThemeData(brightness: Brightness.light, useMaterial3: true),
    home: ExpressiveDesignSystemScope(
      designSystem: ExpressiveDesignSystem.fluent,
      child: Scaffold(
        body: SingleChildScrollView(child: Center(child: child)),
      ),
    ),
  );
}

void main() {
  group('FluentListTile', () {
    testWidgets('modal, switchTile, disabled, hover/press', (tester) async {
      bool switchVal = false;
      await tester.pumpWidget(
        _wrapFluent(
          StatefulBuilder(
            builder: (context, setState) {
              return Column(
                children: [
                  FluentListTile.modal(
                    title: const Text('Items Modal'),
                    subtitle: const Text('Sub'),
                    leading: const Icon(Icons.settings),
                    trailing: const Text('Meta'),
                    modalTitle: 'Choose',
                    modalItemsBuilder: (_) => [
                      const ListTile(title: Text('Item A')),
                    ],
                  ),
                  FluentListTile.switchTile(
                    title: const Text('Switch Only'),
                    value: switchVal,
                    onChanged: (v) => setState(() => switchVal = v),
                  ),
                  FluentListTile.switchTile(
                    title: const Text('Split Switch'),
                    value: switchVal,
                    showChevronWithSwitch: true,
                    onTap: () {},
                    onChanged: (v) => setState(() => switchVal = v),
                  ),
                  const FluentListTile(
                    title: Text('Disabled'),
                    subtitle: Text('Sub'),
                    enabled: false,
                  ),
                  FluentListTile.modal(
                    title: const Text('Disabled Modal'),
                    enabled: false,
                    modalItemsBuilder: (_) => const [],
                  ),
                ],
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      final itemsTile = find.text('Items Modal');
      final tileMouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
      );
      await tileMouse.addPointer(location: Offset.zero);
      await tileMouse.moveTo(tester.getCenter(itemsTile));
      await tester.pump();
      final tilePress = await tester.startGesture(tester.getCenter(itemsTile));
      await tester.pump();
      await tilePress.cancel();
      await tester.pumpAndSettle();
      await tileMouse.removePointer();

      await tester.tap(find.text('Switch Only'));
      await tester.pumpAndSettle();
      expect(switchVal, isTrue);

      await tester.tap(find.text('Items Modal'));
      await tester.pumpAndSettle();
      expect(find.text('Item A'), findsOneWidget);
      await tester.tap(find.byType(FluentIconButton));
      await tester.pumpAndSettle();
    });
  });
}
