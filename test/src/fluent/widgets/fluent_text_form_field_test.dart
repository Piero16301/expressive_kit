import 'package:expressive_kit/expressive_kit.dart';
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
  group('ExpressiveTextFormField', () {
    testWidgets(
      'filled, outlined, tonal variants + focus + clear + toggle + reset',
      (tester) async {
        final formKey = GlobalKey<FormState>();
        final controller = TextEditingController(text: 'abc');
        final focusNode = FocusNode();
        String? saved;
        final changes = <String>[];

        await tester.pumpWidget(
          _wrapFluent(
            Form(
              key: formKey,
              child: Column(
                children: [
                  ExpressiveTextFormField(
                    controller: controller,
                    focusNode: focusNode,
                    variant: ExpressiveTextFormFieldVariant.filled,
                    labelText: 'Email',
                    hintText: 'you@example.com',
                    helperText: 'Helper',
                    prefixIcon: const Icon(Icons.email),
                    showClearButton: true,
                    maxLength: 20,
                    onChanged: changes.add,
                    onSaved: (v) => saved = v,
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Required' : null,
                  ),
                  ExpressiveTextFormField(
                    variant: ExpressiveTextFormFieldVariant.outlined,
                    obscureText: true,
                    showPasswordToggle: true,
                    isDense: true,
                    initialValue: 'secret',
                  ),
                  ExpressiveTextFormField(
                    variant: ExpressiveTextFormFieldVariant.tonal,
                    readOnly: true,
                    counterText: 'Custom',
                    suffixIcon: const Icon(Icons.check),
                  ),
                  ExpressiveTextFormField(
                    enabled: false,
                    labelText: 'Disabled',
                    initialValue: 'disabled',
                  ),
                  ExpressiveTextFormField(
                    variant: ExpressiveTextFormFieldVariant.outlined,
                    enabled: false,
                    initialValue: 'disabled outlined',
                  ),
                  ExpressiveTextFormField(
                    variant: ExpressiveTextFormFieldVariant.tonal,
                    enabled: false,
                    initialValue: 'disabled tonal',
                  ),
                  ExpressiveTextFormField(
                    enabled: false,
                    initialValue: 'err',
                    errorText: 'Forced error',
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        focusNode.requestFocus();
        await tester.pumpAndSettle();

        await tester.tap(find.byType(IconButton).at(1));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(IconButton).at(1));
        await tester.pumpAndSettle();

        await tester.tap(find.byType(IconButton).first);
        await tester.pumpAndSettle();
        expect(controller.text, '');
        expect(changes, contains(''));

        expect(formKey.currentState!.validate(), isFalse);
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField).first, 'hello@test.com');
        await tester.pumpAndSettle();
        expect(formKey.currentState!.validate(), isTrue);
        formKey.currentState!.save();
        expect(saved, 'hello@test.com');

        formKey.currentState!.reset();
        await tester.pumpAndSettle();

        controller.dispose();
        focusNode.dispose();
      },
    );

    testWidgets('dark mode & custom styling', (tester) async {
      await tester.pumpWidget(
        _wrapFluent(
          ExpressiveTextFormField(
            variant: ExpressiveTextFormFieldVariant.outlined,
            backgroundColor: Colors.black12,
            focusedBackgroundColor: Colors.black26,
            borderColor: Colors.grey,
            focusedBorderColor: Colors.blue,
            errorColor: Colors.red,
            borderRadius: BorderRadius.circular(6),
            focusedBorderRadius: BorderRadius.circular(8),
            margin: const EdgeInsets.all(4),
            initialValue: 'dark',
          ),
          brightness: Brightness.dark,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(ExpressiveTextFormField), findsOneWidget);
    });
  });
}
