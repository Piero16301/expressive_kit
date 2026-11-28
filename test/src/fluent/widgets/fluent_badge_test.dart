import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('FluentBadge', () {
    testWidgets('renders icon with default and custom styling', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Row(
              children: [
                FluentBadge(icon: Icon(Icons.star)),
                FluentBadge(
                  icon: Icon(Icons.warning),
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                  size: 40,
                  iconSize: 22,
                ),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(FluentBadge), findsNWidgets(2));
    });
  });
}
