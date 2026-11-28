import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveTopAppBar', () {
    testWidgets('renders standard and large preferredSize', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            appBar: MaterialExpressiveTopAppBar(title: Text('Home')),
          ),
        ),
      );
      expect(find.text('Home'), findsOneWidget);
      expect(
        const MaterialExpressiveTopAppBar(title: Text('T'))
            .preferredSize
            .height,
        64,
      );
      expect(
        const MaterialExpressiveTopAppBar.large(titleText: 'L')
            .preferredSize
            .height,
        136,
      );
    });
  });
}
