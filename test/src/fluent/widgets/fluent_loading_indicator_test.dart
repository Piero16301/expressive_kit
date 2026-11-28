import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrapFluent(Widget child, {Brightness brightness = Brightness.light}) {
  return MaterialApp(
    theme: ThemeData(brightness: brightness, useMaterial3: true),
    home: ExpressiveDesignSystemScope(
      designSystem: ExpressiveDesignSystem.fluent,
      child: Scaffold(
        body: SingleChildScrollView(child: Center(child: child)),
      ),
    ),
  );
}

void main() {
  group('FluentLinearProgressIndicator & FluentCircularProgressIndicator', () {
    testWidgets('indeterminate, determinate, didUpdateWidget, and dark mode', (
      tester,
    ) async {
      double? val;
      await tester.pumpWidget(
        _wrapFluent(
          StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FluentLinearProgressIndicator(
                    value: val,
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.blue,
                    backgroundColor: Colors.grey.shade300,
                  ),
                  FluentCircularProgressIndicator(
                    value: val,
                    strokeWidth: 8,
                    color: Colors.blue,
                    backgroundColor: Colors.grey.shade300,
                  ),
                  ElevatedButton(
                    onPressed: () => setState(() => val = 0.65),
                    child: const Text('Set'),
                  ),
                  ElevatedButton(
                    onPressed: () => setState(() => val = null),
                    child: const Text('Clear'),
                  ),
                ],
              );
            },
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      await tester.tap(find.text('Set'));
      await tester.pump(const Duration(milliseconds: 100));

      await tester.tap(find.text('Clear'));
      await tester.pump(const Duration(milliseconds: 100));

      await tester.pumpWidget(
        _wrapFluent(
          const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FluentLinearProgressIndicator(value: 0.4),
              FluentCircularProgressIndicator(value: 0.7),
            ],
          ),
          brightness: Brightness.dark,
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.byType(FluentLinearProgressIndicator), findsOneWidget);
      expect(find.byType(FluentCircularProgressIndicator), findsOneWidget);
    });
  });
}
