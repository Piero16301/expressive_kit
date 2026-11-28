import 'dart:io';

import 'package:expressive_kit/expressive_kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test(
    'public entrypoint does not export internal Fluent or Material barrels',
    () {
      final publicBarrel = File('lib/expressive_kit.dart').readAsStringSync();
      final widgetsBarrel = File('lib/src/widgets/widgets.dart')
          .readAsStringSync();

      expect(publicBarrel, isNot(contains('src/fluent/')));
      expect(publicBarrel, isNot(contains('src/material/')));
      expect(widgetsBarrel, isNot(contains('fluent')));
      expect(widgetsBarrel, isNot(contains('material/')));
    },
  );

  testWidgets('ExpressiveButton renders label correctly', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ExpressiveButton(label: 'Test Button', onPressed: () {}),
        ),
      ),
    );

    expect(find.text('Test Button'), findsOneWidget);
  });

  testWidgets('ExpressiveLinearProgressIndicator renders without error', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ExpressiveLinearProgressIndicator()),
      ),
    );

    expect(find.byType(ExpressiveLinearProgressIndicator), findsOneWidget);
  });
}
