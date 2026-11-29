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
  group('FluentDropdownButton', () {
    testWidgets(
      'selection modal, empty modal, error, showBadge:false, disabled',
      (tester) async {
        String? selected = 'a';
        await tester.pumpWidget(
          _wrapFluent(
            StatefulBuilder(
              builder: (context, setState) {
                return Column(
                  children: [
                    FluentDropdownButton<String>(
                      dropdown: ExpressiveDropdownButton<String>(
                        label: 'Region',
                        value: selected,
                        hintText: 'Pick',
                        errorText: 'Err',
                        items: const [
                          ExpressiveDropdownItem(
                            value: 'a',
                            label: 'US',
                            subtitle: 'North America',
                            icon: Icon(Icons.flag),
                          ),
                          ExpressiveDropdownItem(
                            value: 'b',
                            label: 'EU',
                            icon: Icon(Icons.public),
                          ),
                          ExpressiveDropdownItem(
                            value: 'c',
                            label: 'Disabled',
                            enabled: false,
                          ),
                        ],
                        onChanged: (v) => setState(() => selected = v),
                      ),
                    ),
                    FluentDropdownButton<String>(
                      dropdown: ExpressiveDropdownButton<String>(
                        label: 'Empty',
                        emptyText: 'Nothing here',
                        showBadge: false,
                        placeholderIcon: const Icon(Icons.info),
                        items: const [],
                        onChanged: (_) {},
                      ),
                    ),
                    FluentDropdownButton<String>(
                      dropdown: const ExpressiveDropdownButton<String>(
                        label: 'Disabled Badge',
                        placeholderIcon: Icon(Icons.lock),
                        items: [],
                        onChanged: null,
                      ),
                    ),
                    FluentDropdownButton<String>(
                      dropdown: const ExpressiveDropdownButton<String>(
                        label: 'Disabled',
                        hintText: 'Disabled hint',
                        showBadge: false,
                        placeholderIcon: Icon(Icons.lock),
                        items: [],
                        onChanged: null,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        final regionFinder = find.text('Region');
        final ddMouse = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
        );
        await ddMouse.addPointer(location: Offset.zero);
        await ddMouse.moveTo(tester.getCenter(regionFinder));
        await tester.pump();
        final ddPress = await tester.startGesture(
          tester.getCenter(regionFinder),
        );
        await tester.pump();
        await ddPress.cancel();
        await tester.pumpAndSettle();
        await ddMouse.removePointer();

        final emptyFinder = find.text('Empty');
        final ddHover = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
        );
        await ddHover.addPointer(location: Offset.zero);
        await ddHover.moveTo(tester.getCenter(emptyFinder));
        await tester.pump();
        await ddHover.removePointer();

        await tester.tap(find.text('Region'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('EU'));
        await tester.pumpAndSettle();
        expect(selected, 'b');

        await tester.tap(find.text('Empty'));
        await tester.pumpAndSettle();
        expect(find.text('Nothing here'), findsOneWidget);
      },
    );
  });
}
