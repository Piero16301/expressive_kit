import 'package:material_ui/material_ui.dart';

/// Tokens geométricos, de movimiento y elevación de Microsoft Fluent 2 Web.
abstract final class FluentTokens {
  // Corner Radii (Fluent 2 Web scale)
  static const double radiusNone = 0;
  static const double radiusSmall = 2;
  static const double radiusMedium = 4;
  static const double radiusLarge = 8;
  static const double radiusXLarge = 12;
  static const double radiusCircular = 999;

  // Motion
  static const Duration durationUltraFast = Duration(milliseconds: 50);
  static const Duration durationFaster = Duration(milliseconds: 100);
  static const Duration durationFast = Duration(milliseconds: 150);
  static const Duration durationNormal = Duration(milliseconds: 200);
  static const Duration durationSlow = Duration(milliseconds: 300);

  static const Curve curveEasyEase = Cubic(0.33, 0.0, 0.67, 1.0);
  static const Curve curveDecelerateMid = Cubic(0.0, 0.0, 0.0, 1.0);

  /// Sombra sutil de elevación 2 (Fluent 2 `shadow2`).
  static List<BoxShadow> shadow2(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.12),
        blurRadius: 2,
        offset: const Offset(0, 1),
      ),
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.24 : 0.14),
        blurRadius: 2,
        offset: Offset.zero,
      ),
    ];
  }

  /// Sombra de elevación 4 (Fluent 2 `shadow4`).
  static List<BoxShadow> shadow4(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.14),
        blurRadius: 4,
        offset: const Offset(0, 2),
      ),
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.24 : 0.12),
        blurRadius: 2,
        offset: Offset.zero,
      ),
    ];
  }

  /// Sombra de elevación 8 (Fluent 2 `shadow8`).
  static List<BoxShadow> shadow8(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.14),
        blurRadius: 8,
        offset: const Offset(0, 8),
      ),
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.24 : 0.12),
        blurRadius: 1,
        offset: Offset.zero,
      ),
    ];
  }

  /// Sombra de elevación 16 (Fluent 2 `shadow16`).
  static List<BoxShadow> shadow16(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.14),
        blurRadius: 16,
        offset: const Offset(0, 8),
      ),
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.24 : 0.12),
        blurRadius: 2,
        offset: Offset.zero,
      ),
    ];
  }

  /// Sombra de elevación 64 para diálogos y hojas modales (Fluent 2 `shadow64`).
  static List<BoxShadow> shadow64(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.48 : 0.24),
        blurRadius: 64,
        offset: const Offset(0, 32),
      ),
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark ? 0.40 : 0.20),
        blurRadius: 8,
        offset: Offset.zero,
      ),
    ];
  }
}

/// Tokens semánticos de color para Microsoft Fluent 2 Web adaptados al
/// [ColorScheme] y [Brightness] del tema actual.
class FluentColors {
  const FluentColors({
    required this.brightness,
    required this.neutralBackground1,
    required this.neutralBackground1Hover,
    required this.neutralBackground1Pressed,
    required this.neutralBackground2,
    required this.neutralBackground3,
    required this.neutralBackgroundDisabled,
    required this.neutralForeground1,
    required this.neutralForeground2,
    required this.neutralForeground3,
    required this.neutralForeground4,
    required this.neutralForegroundDisabled,
    required this.neutralStroke1,
    required this.neutralStroke1Hover,
    required this.neutralStroke2,
    required this.neutralStrokeAccessible,
    required this.neutralStrokeDisabled,
    required this.brandBackground,
    required this.brandBackgroundHover,
    required this.brandBackgroundPressed,
    required this.brandForeground,
    required this.brandBackgroundTint,
    required this.onBrand,
    required this.subtleBackgroundHover,
    required this.subtleBackgroundPressed,
    required this.dangerBackground,
    required this.dangerForeground,
  });

  factory FluentColors.of(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final brightness = theme.brightness;
    final isDark = brightness == Brightness.dark;

    final brand = colorScheme.primary;
    final brandHsl = HSLColor.fromColor(brand);
    final brandHover = brandHsl
        .withLightness(
          (brandHsl.lightness + (isDark ? 0.06 : -0.06)).clamp(0.0, 1.0),
        )
        .toColor();
    final brandPressed = brandHsl
        .withLightness(
          (brandHsl.lightness + (isDark ? 0.12 : -0.14)).clamp(0.0, 1.0),
        )
        .toColor();

    if (isDark) {
      return FluentColors(
        brightness: brightness,
        neutralBackground1: const Color(0xFF292929),
        neutralBackground1Hover: const Color(0xFF3D3D3D),
        neutralBackground1Pressed: const Color(0xFF1F1F1F),
        neutralBackground2: const Color(0xFF1F1F1F),
        neutralBackground3: const Color(0xFF141414),
        neutralBackgroundDisabled: const Color(0xFF141414),
        neutralForeground1: const Color(0xFFFFFFFF),
        neutralForeground2: const Color(0xFFD6D6D6),
        neutralForeground3: const Color(0xFFADADAD),
        neutralForeground4: const Color(0xFF999999),
        neutralForegroundDisabled: const Color(0xFF5C5C5C),
        neutralStroke1: const Color(0xFF666666),
        neutralStroke1Hover: const Color(0xFF757575),
        neutralStroke2: const Color(0xFF525252),
        neutralStrokeAccessible: const Color(0xFFADADAD),
        neutralStrokeDisabled: const Color(0xFF424242),
        brandBackground: brand,
        brandBackgroundHover: brandHover,
        brandBackgroundPressed: brandPressed,
        brandForeground: brand,
        brandBackgroundTint: brand.withValues(alpha: 0.18),
        onBrand: colorScheme.onPrimary,
        subtleBackgroundHover: const Color(0xFF383838),
        subtleBackgroundPressed: const Color(0xFF2E2E2E),
        dangerBackground: colorScheme.error,
        dangerForeground: colorScheme.onError,
      );
    }

    return FluentColors(
      brightness: brightness,
      neutralBackground1: const Color(0xFFFFFFFF),
      neutralBackground1Hover: const Color(0xFFF5F5F5),
      neutralBackground1Pressed: const Color(0xFFE0E0E0),
      neutralBackground2: const Color(0xFFFAFAFA),
      neutralBackground3: const Color(0xFFF5F5F5),
      neutralBackgroundDisabled: const Color(0xFFF0F0F0),
      neutralForeground1: const Color(0xFF242424),
      neutralForeground2: const Color(0xFF424242),
      neutralForeground3: const Color(0xFF616161),
      neutralForeground4: const Color(0xFF707070),
      neutralForegroundDisabled: const Color(0xFFBDBDBD),
      neutralStroke1: const Color(0xFFD1D1D1),
      neutralStroke1Hover: const Color(0xFFC7C7C7),
      neutralStroke2: const Color(0xFFE0E0E0),
      neutralStrokeAccessible: const Color(0xFF616161),
      neutralStrokeDisabled: const Color(0xFFE0E0E0),
      brandBackground: brand,
      brandBackgroundHover: brandHover,
      brandBackgroundPressed: brandPressed,
      brandForeground: brand,
      brandBackgroundTint: brand.withValues(alpha: 0.12),
      onBrand: colorScheme.onPrimary,
      subtleBackgroundHover: const Color(0xFFF5F5F5),
      subtleBackgroundPressed: const Color(0xFFE0E0E0),
      dangerBackground: colorScheme.error,
      dangerForeground: colorScheme.onError,
    );
  }

  final Brightness brightness;
  final Color neutralBackground1;
  final Color neutralBackground1Hover;
  final Color neutralBackground1Pressed;
  final Color neutralBackground2;
  final Color neutralBackground3;
  final Color neutralBackgroundDisabled;
  final Color neutralForeground1;
  final Color neutralForeground2;
  final Color neutralForeground3;
  final Color neutralForeground4;
  final Color neutralForegroundDisabled;
  final Color neutralStroke1;
  final Color neutralStroke1Hover;
  final Color neutralStroke2;
  final Color neutralStrokeAccessible;
  final Color neutralStrokeDisabled;
  final Color brandBackground;
  final Color brandBackgroundHover;
  final Color brandBackgroundPressed;
  final Color brandForeground;
  final Color brandBackgroundTint;
  final Color onBrand;
  final Color subtleBackgroundHover;
  final Color subtleBackgroundPressed;
  final Color dangerBackground;
  final Color dangerForeground;
}
