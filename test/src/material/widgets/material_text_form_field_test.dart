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
                controller: controller,
                focusNode: focusNode,
                isFocused: false,
                obscureText: false,
                enabled: true,
                variant: ExpressiveTextFormFieldVariant.filled,
                fieldState: field,
                onClear: () {},
                onTogglePassword: () {},
                labelText: 'Email',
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
