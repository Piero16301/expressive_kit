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
  group('FluentAlertDialog', () {
    testWidgets('showFluentAlertDialog standard, destructive, form, dark', (
      tester,
    ) async {
      bool? result;
      await tester.pumpWidget(
        _wrapFluent(
          Builder(
            builder: (context) => Column(
              children: [
                ElevatedButton(
                  onPressed: () async {
                    result = await showExpressiveAlertDialog<bool>(
                      context: context,
                      title: 'Delete',
                      content: 'Are you sure?',
                      icon: const Icon(Icons.warning),
                      isDestructive: true,
                      designSystem: ExpressiveDesignSystem.fluent,
                    );
                  },
                  child: const Text('Open Destructive'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    result = await showExpressiveAlertDialog<bool>(
                      context: context,
                      title: 'Cancel Test',
                      content: 'Tap cancel',
                      designSystem: ExpressiveDesignSystem.fluent,
                    );
                  },
                  child: const Text('Open Cancel'),
                ),
              ],
            ),
          ),
          brightness: Brightness.dark,
        ),
      );

      await tester.tap(find.text('Open Destructive'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentButton).last);
      await tester.pumpAndSettle();
      expect(result, isTrue);

      await tester.tap(find.text('Open Cancel'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentButton).first);
      await tester.pumpAndSettle();
      expect(result, isFalse);

      await tester.pumpWidget(
        _wrapFluent(
          const FluentAlertDialog(
            dialog: ExpressiveAlertDialog(
              title: 'Form',
              icon: Icon(Icons.edit),
              isForm: true,
              isConfirmLoading: true,
              showCancelButton: false,
              child: Text('Form content'),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Form content'), findsOneWidget);

      await tester.pumpWidget(
        _wrapFluent(
          const FluentAlertDialog(
            dialog: ExpressiveAlertDialog(title: 'Default Cancel'),
          ),
        ),
      );
      await tester.tap(find.byType(FluentButton).first);
      await tester.pumpAndSettle();
    });
  });
}
