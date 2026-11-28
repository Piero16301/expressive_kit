import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveSplitButton', () {
    testWidgets('trailing pointer cancel', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveSplitButton(
              label: 'Save',
              variant: ExpressiveButtonVariant.filled,
              size: ExpressiveButtonSize.medium,
              leadingIcon: null,
              trailingIcon: const Icon(Icons.arrow_drop_down),
              borderRadius: null,
              onPressed: () {},
              onTrailingPressed: () {},
            ),
          ),
        ),
      );

      final rect = tester.getRect(find.byType(MaterialExpressiveSplitButton));
      final trailingCenter = Offset(rect.right - 12, rect.center.dy);
      final g = await tester.startGesture(trailingCenter);
      await tester.pump();
      await g.cancel();
      await tester.pump();
    });
  });
}
