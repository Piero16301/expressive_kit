import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('buildMaterialExpressiveTextFormField', () {
    testWidgets('renders label text', (tester) async {
      final controller = TextEditingController();
      final focusNode = FocusNode();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FormField<String>(
              builder: (field) => buildMaterialExpressiveTextFormField(
                context: field.context,
                field: ExpressiveTextFormField(
                  variant: ExpressiveTextFormFieldVariant.filled,
                  labelText: 'Email',
                ),
                controller: controller,
                focusNode: focusNode,
                isFocused: false,
                obscureText: false,
                fieldState: field,
                onClear: () {},
                onTogglePassword: () {},
              ),
            ),
          ),
        ),
      );
      expect(find.text('Email'), findsOneWidget);
      controller.dispose();
      focusNode.dispose();
    });
  });
}
