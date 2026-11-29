import 'package:expressive_kit/src/widgets/expressive_radio_button.dart';
import 'package:material_ui/material_ui.dart';

/// Base abstracta compartida para las implementaciones de [ExpressiveRadioButton].
abstract class ExpressiveBaseRadioButton<T> extends StatelessWidget {
  const ExpressiveBaseRadioButton({required this.radio, super.key});

  final ExpressiveRadioButton<T> radio;

  bool get isSelected => radio.value == radio.groupValue;
  bool get isEnabled => radio.onChanged != null;

  void handleTap() {
    final onChanged = radio.onChanged;
    if (onChanged == null) return;
    if (isSelected) {
      if (radio.toggleable) {
        onChanged(null);
      }
    } else {
      onChanged(radio.value);
    }
  }
}
