import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('FluentSearchBar', () {
    testWidgets('focus, input, submit, and readOnly hover', (tester) async {
      String query = '';
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                FluentSearchBar(
                  height: 56,
                  trailing: const Icon(Icons.mic),
                  onChanged: (v) => query = v,
                  onSubmitted: (_) {},
                ),
                FluentSearchBar(readOnly: true, onTap: () {}),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(TextField).first);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'flutter');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(query, 'flutter');

      final roSearch = find.byType(FluentSearchBar).last;
      final sbMouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await sbMouse.addPointer(location: Offset.zero);
      await sbMouse.moveTo(tester.getCenter(roSearch));
      await tester.pump();
      await sbMouse.removePointer();
    });
  });
}
