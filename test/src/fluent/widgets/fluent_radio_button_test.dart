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
  group('FluentRadioButton', () {
    testWidgets('toggleable, isError, label/subtitle, press, and disabled', (
      tester,
    ) async {
      String? group = 'a';
      await tester.pumpWidget(
        _wrapFluent(
          StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FluentRadioButton<String>(
                    radio: ExpressiveRadioButton<String>(
                      value: 'a',
                      groupValue: group,
                      toggleable: true,
                      label: 'Option A',
                      subtitle: 'Subtitle A',
                      onChanged: (v) => setState(() => group = v),
                    ),
                  ),
                  FluentRadioButton<String>(
                    radio: ExpressiveRadioButton<String>(
                      value: 'b',
                      groupValue: group,
                      isError: true,
                      onChanged: (v) => setState(() => group = v),
                    ),
                  ),
                  FluentRadioButton<String>(
                    radio: const ExpressiveRadioButton<String>(
                      value: 'c',
                      groupValue: 'c',
                      onChanged: null,
                      label: 'Disabled',
                      subtitle: 'Disabled sub',
                    ),
                  ),
                ],
              );
            },
          ),
          brightness: Brightness.dark,
        ),
      );
      await tester.pumpAndSettle();

      final first = find.byType(FluentRadioButton<String>).first;
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await gesture.moveTo(tester.getCenter(first));
      await tester.pumpAndSettle();

      final touchA = await tester.startGesture(tester.getCenter(first));
      await tester.pump(const Duration(milliseconds: 200));
      await touchA.cancel();
      await tester.pumpAndSettle();

      final second = find.byType(FluentRadioButton<String>).at(1);
      final touchB = await tester.startGesture(tester.getCenter(second));
      await tester.pump(const Duration(milliseconds: 200));
      await touchB.cancel();
      await tester.pumpAndSettle();

      await tester.tap(first);
      await tester.pumpAndSettle();
      expect(group, isNull);

      await tester.tap(find.byType(FluentRadioButton<String>).at(1));
      await tester.pumpAndSettle();
      expect(group, 'b');

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: FluentRadioButton<String>(
                radio: ExpressiveRadioButton<String>(
                  value: 'x',
                  groupValue: 'y',
                  onChanged: (_) {},
                ),
              ),
            ),
          ),
        ),
      );
      final pressX = await tester.startGesture(
        tester.getCenter(find.byType(FluentRadioButton<String>)),
      );
      await tester.pump(const Duration(milliseconds: 150));
      await pressX.cancel();
      await tester.pumpAndSettle();
    });
  });
}
