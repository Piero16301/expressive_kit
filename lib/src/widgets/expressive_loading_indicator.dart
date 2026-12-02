import 'package:expressive_kit/src/design_system/design_system.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:material_ui/material_ui.dart';

/// Indicador de progreso lineal adaptativo que renderiza Material 3 Expressive
/// (línea ondulada) o Microsoft Fluent 2 según [designSystem].
class ExpressiveLinearProgressIndicator extends StatelessWidget {
  const new({
    this.value,
    this.width,
    this.height = 20,
    this.strokeWidth = 8,
    this.color,
    this.backgroundColor,
    this.stopDotColor,
    this.wavelength = 22,
    this.amplitude = 2.0,
    this.borderRadius,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  /// The progress value between 0.0 and 1.0. If null, the indicator is
  /// indeterminate.
  final double? value;

  /// Optional width of the indicator. Defaults to `double.infinity`.
  final double? width;

  /// The total height of the indicator widget. Defaults to 20.0.
  final double height;

  /// The stroke width of the indicator and track. Defaults to 8.0.
  final double strokeWidth;

  /// The color of the active progress indicator. Defaults to
  /// `colorScheme.primary`.
  final Color? color;

  /// The color of the background track. Defaults to
  /// `colorScheme.secondaryContainer`.
  final Color? backgroundColor;

  /// The color of the end stop indicator dot. Defaults to [color] or
  /// `colorScheme.primary`.
  final Color? stopDotColor;

  /// The wavelength (peak-to-peak distance) of the sinusoidal wave. Defaults to
  /// 22.0.
  final double wavelength;

  /// The amplitude (peak height from baseline) of the wave. Defaults to 2.0.
  final double amplitude;

  /// Optional border radius to clip the container.
  final BorderRadius? borderRadius;

  /// Sistema de diseño a utilizar. Por defecto detecta el SO automáticamente.
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentLinearProgressIndicator(
        value: value,
        width: width,
        height: height,
        strokeWidth: strokeWidth,
        color: color,
        backgroundColor: backgroundColor,
        stopDotColor: stopDotColor,
        wavelength: wavelength,
        amplitude: amplitude,
        borderRadius: borderRadius,
      ),
      ExpressiveDesignSystem.material ||
      ExpressiveDesignSystem.auto => MaterialExpressiveLinearProgressIndicator(
        value: value,
        width: width,
        height: height,
        strokeWidth: strokeWidth,
        color: color,
        backgroundColor: backgroundColor,
        stopDotColor: stopDotColor,
        wavelength: wavelength,
        amplitude: amplitude,
        borderRadius: borderRadius,
      ),
    };
  }
}

/// Indicador de progreso circular adaptativo que renderiza Material 3
/// Expressive
/// (arco ondulado) o Microsoft Fluent 2 según [designSystem].
class ExpressiveCircularProgressIndicator extends StatelessWidget {
  const new({
    this.value,
    this.size = 64,
    this.strokeWidth = 8,
    this.color,
    this.backgroundColor,
    this.stopDotColor,
    this.waveCount = 8,
    this.amplitude = 1.8,
    this.designSystem = ExpressiveDesignSystem.auto,
    super.key,
  });

  /// The progress value between 0.0 and 1.0. If null, the indicator is
  /// indeterminate.
  final double? value;

  /// The diameter of the indicator widget. Defaults to 64.0.
  final double size;

  /// The stroke width of the indicator and track. Defaults to 8.0.
  final double strokeWidth;

  /// The color of the active progress indicator. Defaults to
  /// `colorScheme.primary`.
  final Color? color;

  /// The color of the background track. Defaults to
  /// `colorScheme.secondaryContainer`.
  final Color? backgroundColor;

  /// The color of the stop indicator dot at 0%. Defaults to [color] or
  /// `colorScheme.primary`.
  final Color? stopDotColor;

  /// The number of wave lobes around the circumference. Defaults to 8.
  final int waveCount;

  /// The amplitude (peak height from circular radius) of the wave. Defaults to
  /// 1.8.
  final double amplitude;

  /// Sistema de diseño a utilizar. Por defecto detecta el SO automáticamente.
  final ExpressiveDesignSystem designSystem;

  @override
  Widget build(BuildContext context) {
    return switch (resolveDesignSystem(context, designSystem)) {
      ExpressiveDesignSystem.fluent => FluentCircularProgressIndicator(
        value: value,
        size: size,
        strokeWidth: strokeWidth,
        color: color,
        backgroundColor: backgroundColor,
        stopDotColor: stopDotColor,
        waveCount: waveCount,
        amplitude: amplitude,
      ),
      ExpressiveDesignSystem.material || ExpressiveDesignSystem.auto =>
        MaterialExpressiveCircularProgressIndicator(
          value: value,
          size: size,
          strokeWidth: strokeWidth,
          color: color,
          backgroundColor: backgroundColor,
          stopDotColor: stopDotColor,
          waveCount: waveCount,
          amplitude: amplitude,
        ),
    };
  }
}
