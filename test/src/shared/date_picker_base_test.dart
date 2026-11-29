import 'package:expressive_kit/src/shared/date_picker_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _TestDatePickerDialog extends ExpressiveBaseDatePickerDialog {
  const _TestDatePickerDialog();

  @override
  State<_TestDatePickerDialog> createState() => _TestDatePickerDialogState();
}

class _TestDatePickerDialogState
    extends ExpressiveBaseDatePickerDialogState<_TestDatePickerDialog> {
  @override
  Widget build(BuildContext context) {
    return Text(capitalize(''));
  }
}

void main() {
  group('ExpressiveBaseDatePickerDialog', () {
    testWidgets('handles empty capitalize safely', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: _TestDatePickerDialog())),
      );
      expect(find.text(''), findsOneWidget);
    });
  });
}
