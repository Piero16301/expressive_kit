import 'package:expressive_kit/src/widgets/expressive_slider.dart';
import 'package:material_ui/material_ui.dart';

/// Base abstracta compartida para las implementaciones de [ExpressiveSlider].
abstract class ExpressiveBaseSlider extends StatefulWidget {
  const ExpressiveBaseSlider({required this.slider, super.key});

  final ExpressiveSlider slider;
}

/// Estado base compartido con la lógica matemática, arrastre y steppers de
/// [ExpressiveBaseSlider].
abstract class ExpressiveBaseSliderState<T extends ExpressiveBaseSlider>
    extends State<T> {
  ExpressiveSlider get slider => widget.slider;

  bool isDragging = false;
  bool hasActiveInteraction = false;
  double? lastValue;

  double get range => slider.max - slider.min;

  double get normalizedValue {
    if (range == 0) return 0;
    return ((slider.value - slider.min) / range).clamp(0.0, 1.0);
  }

  double calculateValueFromPosition(double localDx, double trackWidth) {
    final effectiveTrackWidth = trackWidth - slider.thumbWidth;
    if (effectiveTrackWidth <= 0) return slider.min;
    final adjustedDx = localDx - slider.thumbWidth / 2;
    final fraction = (adjustedDx / effectiveTrackWidth).clamp(0.0, 1.0);
    var newValue = slider.min + fraction * range;
    if (slider.divisions != null) {
      final stepSize = range / slider.divisions!;
      newValue =
          slider.min + ((newValue - slider.min) / stepSize).round() * stepSize;
    }
    return newValue.clamp(slider.min, slider.max);
  }

  void updateValueFromPosition(double localDx, double trackWidth) {
    if (slider.onChanged == null) return;
    final newValue = calculateValueFromPosition(localDx, trackWidth);
    if (lastValue != newValue) {
      lastValue = newValue;
      slider.onChanged!(newValue);
    }
  }

  void startInteraction() {
    if (slider.onChanged == null || hasActiveInteraction) return;
    hasActiveInteraction = true;
    setState(() => isDragging = true);
    slider.onChangeStart?.call(slider.value);
  }

  void endInteraction() {
    if (!hasActiveInteraction) return;
    hasActiveInteraction = false;
    setState(() => isDragging = false);
    slider.onChangeEnd?.call(lastValue ?? slider.value);
    lastValue = null;
  }

  double get effectiveStep {
    if (slider.step != null) return slider.step!;
    if (slider.divisions != null && slider.divisions! > 0) {
      return range / slider.divisions!;
    }
    return range * 0.05;
  }

  void stepDown() {
    if (slider.onChanged == null || slider.value <= slider.min) return;
    final nextValue = (slider.value - effectiveStep).clamp(
      slider.min,
      slider.max,
    );
    slider.onChangeStart?.call(slider.value);
    slider.onChanged!(nextValue);
    slider.onChangeEnd?.call(nextValue);
  }

  void stepUp() {
    if (slider.onChanged == null || slider.value >= slider.max) return;
    final nextValue = (slider.value + effectiveStep).clamp(
      slider.min,
      slider.max,
    );
    slider.onChangeStart?.call(slider.value);
    slider.onChanged!(nextValue);
    slider.onChangeEnd?.call(nextValue);
  }

  Widget buildSliderGestureDetector({
    required bool isEnabled,
    required double trackWidth,
    required Widget child,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: isEnabled
          ? (details) {
              setState(() => isDragging = true);
              startInteraction();
              updateValueFromPosition(details.localPosition.dx, trackWidth);
            }
          : null,
      onHorizontalDragUpdate: isEnabled
          ? (details) {
              updateValueFromPosition(details.localPosition.dx, trackWidth);
            }
          : null,
      onHorizontalDragEnd: isEnabled ? (_) => setState(endInteraction) : null,
      onHorizontalDragCancel: isEnabled ? () => setState(endInteraction) : null,
      onTapDown: isEnabled
          ? (details) {
              startInteraction();
              updateValueFromPosition(details.localPosition.dx, trackWidth);
            }
          : null,
      onTapUp: isEnabled ? (_) => endInteraction() : null,
      child: child,
    );
  }
}
