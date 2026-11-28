import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('FluentTopAppBar', () {
    testWidgets('standard, large, and automatic back button when canPop', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            appBar: const FluentTopAppBar(
              title: Text('Top'),
              centerTitle: true,
              actions: [Icon(Icons.search)],
            ),
            body: Column(
              children: [
                const FluentTopAppBar.large(
                  titleText: 'Large Title',
                  actions: [Icon(Icons.more_vert)],
                ),
                Builder(
                  builder: (context) => ElevatedButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const Scaffold(
                          appBar: FluentTopAppBar(title: Text('Pushed')),
                          body: SizedBox.shrink(),
                        ),
                      ),
                    ),
                    child: const Text('Push'),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Top'), findsOneWidget);
      expect(find.text('Large Title'), findsOneWidget);

      await tester.tap(find.text('Push'));
      await tester.pumpAndSettle();
      expect(find.text('Pushed'), findsOneWidget);
      await tester.tap(find.byType(FluentIconButton));
      await tester.pumpAndSettle();
      expect(find.text('Push'), findsOneWidget);
    });
  });
}
