import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/shared/slider_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _TestSlider extends ExpressiveBaseSlider {
  const _TestSlider({required super.slider});

  @override
  State<_TestSlider> createState() => _TestSliderState();
}

class _TestSliderState extends ExpressiveBaseSliderState<_TestSlider> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('norm:${normalizedValue.toStringAsFixed(2)}'),
        Text('step:${effectiveStep.toStringAsFixed(2)}'),
        ElevatedButton(onPressed: startInteraction, child: const Text('Start')),
        ElevatedButton(
          onPressed: () => updateValueFromPosition(100, 120),
          child: const Text('Update'),
        ),
        ElevatedButton(onPressed: endInteraction, child: const Text('End')),
        ElevatedButton(onPressed: stepDown, child: const Text('Down')),
        ElevatedButton(onPressed: stepUp, child: const Text('Up')),
      ],
    );
  }
}

void main() {
  group('ExpressiveBaseSlider', () {
    testWidgets('normalizedValue, effectiveStep, drag, and steppers work', (
      tester,
    ) async {
      final changes = <double>[];
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: _TestSlider(
              slider: ExpressiveSlider(
                value: 5.0,
                max: 10.0,
                divisions: 10,
                onChanged: changes.add,
                onChangeStart: (_) {},
                onChangeEnd: (_) {},
              ),
            ),
          ),
        ),
      );

      expect(find.text('norm:0.50'), findsOneWidget);
      expect(find.text('step:1.00'), findsOneWidget);

      await tester.tap(find.text('Start'));
      await tester.tap(find.text('Update'));
      await tester.tap(find.text('End'));
      await tester.tap(find.text('Down'));
      await tester.tap(find.text('Up'));

      expect(changes, isNotEmpty);
    });

    testWidgets('handles zero range and null onChanged gracefully', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: _TestSlider(
              slider: ExpressiveSlider(
                value: 5.0,
                min: 5.0,
                max: 5.0,
                onChanged: null,
              ),
            ),
          ),
        ),
      );

      expect(find.text('norm:0.00'), findsOneWidget);
      await tester.tap(find.text('Start'));
      await tester.tap(find.text('Update'));
      await tester.tap(find.text('End'));
      await tester.tap(find.text('Down'));
      await tester.tap(find.text('Up'));
    });
  });
}
