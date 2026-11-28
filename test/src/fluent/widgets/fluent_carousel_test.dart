import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrapFluent(Widget child) {
  return MaterialApp(
    theme: ThemeData(brightness: Brightness.light, useMaterial3: true),
    home: ExpressiveDesignSystemScope(
      designSystem: ExpressiveDesignSystem.fluent,
      child: Scaffold(
        body: SingleChildScrollView(child: Center(child: child)),
      ),
    ),
  );
}

void main() {
  group('FluentCarousel', () {
    testWidgets('prev/next, dots, scroll, and item tap', (tester) async {
      bool itemTapped = false;
      await tester.pumpWidget(
        _wrapFluent(
          SizedBox(
            width: 400,
            child: FluentCarousel(
              items: [
                ExpressiveCarouselItem(
                  onTap: () => itemTapped = true,
                  child: const Center(child: Text('Slide 1')),
                ),
                const ExpressiveCarouselItem(
                  child: Center(child: Text('Slide 2')),
                ),
                const ExpressiveCarouselItem(
                  child: Center(child: Text('Slide 3')),
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final slide1 = find.text('Slide 1');
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      await gesture.moveTo(tester.getCenter(slide1));
      await tester.pumpAndSettle();
      await gesture.removePointer();

      await tester.tap(slide1);
      await tester.pumpAndSettle();
      expect(itemTapped, isTrue);

      await tester.tap(find.byType(FluentIconButton).last);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FluentIconButton).first);
      await tester.pumpAndSettle();

      final dots = find.byType(AnimatedContainer);
      final dotMouse = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
      );
      await dotMouse.addPointer(location: Offset.zero);
      await dotMouse.moveTo(tester.getCenter(dots.last));
      await tester.pump();
      await tester.tap(dots.last);
      await tester.pumpAndSettle();
      await dotMouse.removePointer();

      await tester.drag(find.byType(ListView), const Offset(-240, 0));
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView), const Offset(-600, 0));
      await tester.pumpAndSettle();
    });
  });
}
