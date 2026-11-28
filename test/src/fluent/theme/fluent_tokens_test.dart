import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('FluentTokens & FluentColors', () {
    test('provides expected radius, duration, curve and shadow scales', () {
      expect(FluentTokens.radiusNone, 0);
      expect(FluentTokens.radiusSmall, 2);
      expect(FluentTokens.radiusMedium, 4);
      expect(FluentTokens.radiusLarge, 8);
      expect(FluentTokens.radiusXLarge, 12);
      expect(FluentTokens.radiusCircular, 999);

      expect(FluentTokens.durationUltraFast, const Duration(milliseconds: 50));
      expect(FluentTokens.durationFaster, const Duration(milliseconds: 100));
      expect(FluentTokens.durationFast, const Duration(milliseconds: 150));
      expect(FluentTokens.durationNormal, const Duration(milliseconds: 200));
      expect(FluentTokens.durationSlow, const Duration(milliseconds: 300));

      for (final brightness in Brightness.values) {
        expect(FluentTokens.shadow2(brightness), hasLength(2));
        expect(FluentTokens.shadow4(brightness), hasLength(2));
        expect(FluentTokens.shadow8(brightness), hasLength(2));
        expect(FluentTokens.shadow16(brightness), hasLength(2));
        expect(FluentTokens.shadow64(brightness), hasLength(2));
      }
    });

    testWidgets('FluentColors.of resolves light and dark palettes', (
      tester,
    ) async {
      late FluentColors lightColors;
      late FluentColors darkColors;

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: Brightness.light, useMaterial3: true),
          home: Builder(
            builder: (context) {
              lightColors = FluentColors.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(lightColors.brightness, Brightness.light);

      await tester.pumpWidget(
        MaterialApp(
          theme: ExpressiveTheme.dark(),
          home: Builder(
            builder: (context) {
              darkColors = FluentColors.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(darkColors.brightness, Brightness.dark);
    });
  });
}
