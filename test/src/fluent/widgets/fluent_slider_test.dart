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
  group('FluentSlider', () {
    testWidgets('continuous drag, tap, hover, and disabled', (tester) async {
      double value = 0.4;
      double? startVal;
      double? endVal;

      await tester.pumpWidget(
        _wrapFluent(
          StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FluentSlider(
                    slider: ExpressiveSlider(
                      value: value,
                      min: 0,
                      max: 1,
                      title: 'Volume',
                      subtitle: 'Adjust output',
                      trackHeight: 16,
                      thumbWidth: 4,
                      onChangeStart: (v) => startVal = v,
                      onChanged: (v) => setState(() => value = v),
                      onChangeEnd: (v) => endVal = v,
                    ),
                  ),
                  FluentSlider(
                    slider: ExpressiveSlider(
                      value: 0.5,
                      trackHeight: 6,
                      thumbWidth: 14,
                      onChanged: null,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      final sliderTrack = find.descendant(
        of: find.byType(FluentSlider).first,
        matching: find.byType(LayoutBuilder),
      );
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await gesture.moveTo(tester.getCenter(sliderTrack));
      await tester.pumpAndSettle();

      final drag = await tester.startGesture(tester.getCenter(sliderTrack));
      await tester.pump();
      await drag.moveBy(const Offset(40, 0));
      await tester.pump();
      await drag.cancel();
      await tester.pumpAndSettle();

      await tester.tapAt(tester.getCenter(sliderTrack));
      await tester.pumpAndSettle();

      await tester.drag(sliderTrack, const Offset(60, 0));
      await tester.pumpAndSettle();
      expect(startVal, isNotNull);
      expect(endVal, isNotNull);

      await gesture.moveTo(const Offset(5, 5));
      await tester.pumpAndSettle();
    });

    testWidgets('discrete divisions, steppers, and dark mode', (tester) async {
      double value = 20;
      await tester.pumpWidget(
        _wrapFluent(
          StatefulBuilder(
            builder: (context, setState) {
              return FluentSlider(
                slider: ExpressiveSlider(
                  value: value,
                  min: 0,
                  max: 100,
                  divisions: 5,
                  step: 10,
                  showSteppers: true,
                  onChanged: (v) => setState(() => value = v),
                ),
              );
            },
          ),
          brightness: Brightness.dark,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(FluentIconButton).last);
      await tester.pumpAndSettle();
      expect(value, 30);

      await tester.tap(find.byType(FluentIconButton).first);
      await tester.pumpAndSettle();
      expect(value, 20);

      final discreteTrack = find.descendant(
        of: find.byType(FluentSlider),
        matching: find.byType(LayoutBuilder),
      );
      await tester.drag(discreteTrack, const Offset(50, 0));
      await tester.pumpAndSettle();
    });
  });
}
