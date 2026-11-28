import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MaterialExpressiveTokens', () {
    test(
      'provides expected radius, state opacity, and touch target values',
      () {
        expect(MaterialExpressiveTokens.radiusExtraSmall, 4);
        expect(MaterialExpressiveTokens.radiusSmall, 8);
        expect(MaterialExpressiveTokens.radiusMedium, 12);
        expect(MaterialExpressiveTokens.radiusLarge, 16);
        expect(MaterialExpressiveTokens.radiusExtraLarge, 28);
        expect(MaterialExpressiveTokens.radiusFull, 999);

        expect(MaterialExpressiveTokens.hoverOpacity, 0.08);
        expect(MaterialExpressiveTokens.pressedOpacity, 0.10);
        expect(MaterialExpressiveTokens.focusOpacity, 0.12);
        expect(MaterialExpressiveTokens.disabledContainerOpacity, 0.12);
        expect(MaterialExpressiveTokens.disabledContentOpacity, 0.38);

        expect(MaterialExpressiveTokens.minTouchTarget, 48);
      },
    );
  });
}
