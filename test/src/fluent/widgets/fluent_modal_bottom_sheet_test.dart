import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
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
  group('showFluentModalBottomSheet', () {
    testWidgets('renders title+itemsBuilder and dragHandle+builder', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrapFluent(
          Builder(
            builder: (context) => Column(
              children: [
                ElevatedButton(
                  onPressed: () => showFluentModalBottomSheet<void>(
                    context: context,
                    title: 'Choose',
                    itemsBuilder: (_) => const [
                      ListTile(title: Text('Item A')),
                    ],
                  ),
                  child: const Text('Items Sheet'),
                ),
                ElevatedButton(
                  onPressed: () => showFluentModalBottomSheet<void>(
                    context: context,
                    showDragHandle: true,
                    builder: (_) => const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Custom Body'),
                    ),
                  ),
                  child: const Text('Custom Sheet'),
                ),
              ],
            ),
          ),
        ),
      );

      await tester.tap(find.text('Items Sheet'));
      await tester.pumpAndSettle();
      expect(find.text('Item A'), findsOneWidget);
      await tester.tap(find.byType(FluentIconButton));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Custom Sheet'));
      await tester.pumpAndSettle();
      expect(find.text('Custom Body'), findsOneWidget);
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();
    });
  });
}
