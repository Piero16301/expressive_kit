import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/material/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('MaterialExpressiveCarousel', () {
    testWidgets('renders carousel items', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: MaterialExpressiveCarousel(
              items: [ExpressiveCarouselItem(child: Text('Slide 1'))],
            ),
          ),
        ),
      );
      expect(find.text('Slide 1'), findsOneWidget);
    });
  });
}
