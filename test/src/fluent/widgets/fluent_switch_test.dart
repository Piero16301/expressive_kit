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
  group('FluentSwitch', () {
    testWidgets('toggle, didUpdateWidget, hover, press, and disabled', (
      tester,
    ) async {
      bool val = false;
      await tester.pumpWidget(
        _wrapFluent(
          StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FluentSwitch(
                    value: val,
                    onChanged: (v) => setState(() => val = v),
                  ),
                  const FluentSwitch(value: true, onChanged: null),
                  const FluentSwitch(value: false, onChanged: null),
                ],
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      final sw = find.byType(FluentSwitch).first;
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await gesture.moveTo(tester.getCenter(sw));
      await tester.pumpAndSettle();

      final touch = await tester.startGesture(tester.getCenter(sw));
      await tester.pump();
      await touch.cancel();
      await tester.pumpAndSettle();

      await tester.tap(sw);
      await tester.pumpAndSettle();
      expect(val, isTrue);

      await tester.tap(sw);
      await tester.pumpAndSettle();
      expect(val, isFalse);
    });
  });
}
