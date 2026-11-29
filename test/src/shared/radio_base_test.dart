import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/shared/radio_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _TestRadio<T> extends ExpressiveBaseRadioButton<T> {
  const _TestRadio({required super.radio});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isEnabled ? handleTap : null,
      child: Text('sel:$isSelected'),
    );
  }
}

void main() {
  group('ExpressiveBaseRadioButton', () {
    testWidgets('handles selection, toggleable, and disabled states', (
      tester,
    ) async {
      String? selected = 'a';
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) => Column(
                children: [
                  _TestRadio<String>(
                    radio: ExpressiveRadioButton<String>(
                      value: 'a',
                      groupValue: selected,
                      toggleable: true,
                      onChanged: (v) => setState(() => selected = v),
                    ),
                  ),
                  _TestRadio<String>(
                    radio: const ExpressiveRadioButton<String>(
                      value: 'b',
                      groupValue: 'a',
                      onChanged: null,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.text('sel:true'), findsOneWidget);
      await tester.tap(find.text('sel:true'));
      await tester.pump();
      expect(selected, isNull);

      await tester.tap(find.text('sel:false').first);
      await tester.pump();
      expect(selected, 'a');
    });
  });
}
