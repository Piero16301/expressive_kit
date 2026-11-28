import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrapFluent(
  Widget child, {
  Brightness brightness = Brightness.light,
  Size? size,
}) {
  final content = MaterialApp(
    theme: ThemeData(brightness: brightness, useMaterial3: true),
    home: ExpressiveDesignSystemScope(
      designSystem: ExpressiveDesignSystem.fluent,
      child: Scaffold(
        body: SingleChildScrollView(child: Center(child: child)),
      ),
    ),
  );
  if (size == null) return content;
  return MediaQuery(
    data: MediaQueryData(size: size),
    child: content,
  );
}

void main() {
  group('FluentSnackBar', () {
    testWidgets('all 5 types in light and dark mode + wide/narrow', (
      tester,
    ) async {
      for (final brightness in [Brightness.light, Brightness.dark]) {
        for (final type in ExpressiveSnackBarType.values) {
          bool actionCalled = false;
          await tester.pumpWidget(
            _wrapFluent(
              Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () => showFluentSnackBar(
                    context: context,
                    message: 'Message $type',
                    title: 'Title',
                    type: type,
                    actionLabel: 'Undo',
                    onAction: () => actionCalled = true,
                    showCloseIcon: true,
                  ),
                  child: const Text('Show'),
                ),
              ),
              brightness: brightness,
              size: const Size(800, 600),
            ),
          );
          await tester.tap(find.text('Show'));
          await tester.pumpAndSettle();

          await tester.tap(find.text('Undo'));
          await tester.pumpAndSettle();
          expect(actionCalled, isTrue);
        }
      }

      await tester.pumpWidget(
        _wrapFluent(
          Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showFluentSnackBar(
                context: context,
                message: 'Saved!',
                showIcon: false,
                showCloseIcon: true,
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Show'),
            ),
          ),
          size: const Size(400, 700),
        ),
      );
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Saved!'), findsOneWidget);
      await tester.tap(find.byType(HugeIcon).last);
      await tester.pumpAndSettle();
    });
  });
}
