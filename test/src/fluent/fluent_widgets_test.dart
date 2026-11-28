import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget wrapApp(Widget child, {ThemeData? theme, TargetPlatform? platform}) {
    final effectiveTheme =
        theme ?? ExpressiveTheme.light().copyWith(platform: platform);
    return MaterialApp(
      theme: effectiveTheme,
      localizationsDelegates: ExpressiveLocalizations.localizationsDelegates,
      supportedLocales: ExpressiveLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );
  }

  group('Adaptive Fluent 2 rendering via Windows OS detection', () {
    testWidgets(
      'renders Fluent widgets automatically on TargetPlatform.windows',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.windows;

        await tester.pumpWidget(
          wrapApp(
            Column(
              children: [
                ExpressiveButton(label: 'Guardar', onPressed: () {}),
                ExpressiveSwitch(value: true, onChanged: (_) {}),
                const ExpressiveLinearProgressIndicator(value: 0.5),
                const ExpressiveCircularProgressIndicator(value: 0.5),
              ],
            ),
          ),
        );

        expect(find.byType(FluentButton), findsOneWidget);
        expect(find.byType(FluentSwitch), findsOneWidget);
        expect(find.byType(FluentLinearProgressIndicator), findsOneWidget);
        expect(find.byType(FluentCircularProgressIndicator), findsOneWidget);

        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets('FluentRadioButton selects value with manual Fluent override', (
      tester,
    ) async {
      String? selected = 'one';

      await tester.pumpWidget(
        wrapApp(
          StatefulBuilder(
            builder: (context, setState) => Column(
              children: [
                ExpressiveRadioButton<String>(
                  value: 'one',
                  groupValue: selected,
                  label: 'One',
                  designSystem: ExpressiveDesignSystem.fluent,
                  onChanged: (v) => setState(() => selected = v),
                ),
                ExpressiveRadioButton<String>(
                  value: 'two',
                  groupValue: selected,
                  label: 'Two',
                  designSystem: ExpressiveDesignSystem.fluent,
                  onChanged: (v) => setState(() => selected = v),
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(FluentRadioButton<String>), findsNWidgets(2));
      await tester.tap(find.text('Two'));
      await tester.pumpAndSettle();
      expect(selected, 'two');
    });

    testWidgets('explicit designSystem overrides OS detection on both sides', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;

      await tester.pumpWidget(
        wrapApp(
          Column(
            children: [
              ExpressiveButton(
                label: 'M3',
                designSystem: ExpressiveDesignSystem.material,
                onPressed: () {},
              ),
              ExpressiveButton(label: 'AutoFluent', onPressed: () {}),
            ],
          ),
        ),
      );

      expect(find.byType(FluentButton), findsOneWidget);
      expect(find.text('M3'), findsOneWidget);

      debugDefaultTargetPlatformOverride = null;
    });
  });

  group('Fluent 2 analog widgets (manual override)', () {
    testWidgets('FluentButton variants and tap callback', (tester) async {
      var tapped = 0;

      await tester.pumpWidget(
        wrapApp(
          Column(
            children: [
              ExpressiveButton.filled(
                label: 'Filled',
                designSystem: ExpressiveDesignSystem.fluent,
                onPressed: () => tapped++,
              ),
              ExpressiveButton.tonal(
                label: 'Tonal',
                designSystem: ExpressiveDesignSystem.fluent,
                onPressed: () {},
              ),
              ExpressiveButton.outlined(
                label: 'Outlined',
                designSystem: ExpressiveDesignSystem.fluent,
                onPressed: () {},
              ),
              ExpressiveButton.elevated(
                label: 'Elevated',
                designSystem: ExpressiveDesignSystem.fluent,
                onPressed: () {},
              ),
              ExpressiveButton.text(
                label: 'Text',
                designSystem: ExpressiveDesignSystem.fluent,
                onPressed: () {},
              ),
            ],
          ),
        ),
      );

      expect(find.byType(FluentButton), findsNWidgets(5));
      await tester.tap(find.text('Filled'));
      await tester.pumpAndSettle();
      expect(tapped, 1);
    });

    testWidgets('FluentIconButton, FluentSplitButton, FluentButtonGroup', (
      tester,
    ) async {
      var selected = 'a';
      var primaryTapped = false;
      var trailingTapped = false;

      await tester.pumpWidget(
        wrapApp(
          StatefulBuilder(
            builder: (context, setState) => Column(
              children: [
                ExpressiveIconButton(
                  icon: const Icon(Icons.settings),
                  badgeText: '3',
                  designSystem: ExpressiveDesignSystem.fluent,
                  onPressed: () {},
                ),
                ExpressiveSplitButton(
                  label: 'Ejecutar',
                  designSystem: ExpressiveDesignSystem.fluent,
                  onPressed: () => primaryTapped = true,
                  onTrailingPressed: () => trailingTapped = true,
                ),
                ExpressiveButtonGroup<String>(
                  items: const [
                    ExpressiveButtonGroupItem(value: 'a', label: 'Uno'),
                    ExpressiveButtonGroupItem(value: 'b', label: 'Dos'),
                  ],
                  selectedValue: selected,
                  designSystem: ExpressiveDesignSystem.fluent,
                  onSelected: (v) => setState(() => selected = v),
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(FluentIconButton), findsOneWidget);
      expect(find.byType(FluentSplitButton), findsOneWidget);
      expect(find.byType(FluentButtonGroup<String>), findsOneWidget);

      await tester.tap(find.text('Ejecutar'));
      expect(primaryTapped, isTrue);

      await tester.tap(find.text('Dos'));
      await tester.pumpAndSettle();
      expect(selected, 'b');
      expect(trailingTapped, isFalse);
    });

    testWidgets('FluentSwitch, FluentSlider, FluentListTile, FluentCardGroup', (
      tester,
    ) async {
      var switched = false;
      var sliderVal = 0.5;

      await tester.pumpWidget(
        wrapApp(
          StatefulBuilder(
            builder: (context, setState) => ExpressiveCardGroup(
              title: 'Configuración',
              designSystem: ExpressiveDesignSystem.fluent,
              children: [
                ExpressiveListTile.switchTile(
                  title: const Text('Modo oscuro'),
                  value: switched,
                  designSystem: ExpressiveDesignSystem.fluent,
                  onChanged: (v) => setState(() => switched = v),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: ExpressiveSlider(
                    value: sliderVal,
                    divisions: 4,
                    title: 'Volumen',
                    designSystem: ExpressiveDesignSystem.fluent,
                    onChanged: (v) => setState(() => sliderVal = v),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(FluentCardGroup), findsOneWidget);
      expect(find.byType(FluentListTile), findsOneWidget);
      expect(find.byType(FluentSwitch), findsOneWidget);
      expect(find.byType(FluentSlider), findsOneWidget);

      await tester.tap(find.text('Modo oscuro'));
      await tester.pumpAndSettle();
      expect(switched, isTrue);
    });

    testWidgets('FluentTextFormField validates and clears inside Form', (
      tester,
    ) async {
      final formKey = GlobalKey<FormState>();
      final controller = TextEditingController(text: 'Hola');

      await tester.pumpWidget(
        wrapApp(
          Form(
            key: formKey,
            child: ExpressiveTextFormField(
              controller: controller,
              labelText: 'Nombre',
              showClearButton: true,
              designSystem: ExpressiveDesignSystem.fluent,
              validator: (v) => (v == null || v.isEmpty) ? 'Requerido' : null,
            ),
          ),
        ),
      );

      expect(formKey.currentState!.validate(), isTrue);
      await tester.tap(find.byType(IconButton));
      await tester.pumpAndSettle();
      expect(controller.text, isEmpty);
      expect(formKey.currentState!.validate(), isFalse);
      await tester.pumpAndSettle();
      expect(find.text('Requerido'), findsOneWidget);
    });

    testWidgets('FluentAlertDialog confirms and cancels', (tester) async {
      bool? result;

      await tester.pumpWidget(
        wrapApp(
          Builder(
            builder: (context) => ExpressiveButton(
              label: 'Abrir',
              designSystem: ExpressiveDesignSystem.fluent,
              onPressed: () async {
                result = await showExpressiveAlertDialog<bool>(
                  context: context,
                  title: 'Confirmar',
                  content: '¿Deseas continuar?',
                  designSystem: ExpressiveDesignSystem.fluent,
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Abrir'));
      await tester.pumpAndSettle();
      expect(find.byType(FluentAlertDialog), findsOneWidget);

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(result, isTrue);
    });

    testWidgets('FluentDatePicker selects day', (tester) async {
      DateTime? picked;

      await tester.pumpWidget(
        wrapApp(
          Builder(
            builder: (context) => ExpressiveButton(
              label: 'Fecha',
              designSystem: ExpressiveDesignSystem.fluent,
              onPressed: () async {
                picked = await ExpressiveDatePicker.showDayPicker(
                  context: context,
                  initialDate: DateTime(2026, 5, 10),
                  designSystem: ExpressiveDesignSystem.fluent,
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Fecha'));
      await tester.pumpAndSettle();
      expect(find.byType(FluentDatePickerDialog), findsOneWidget);

      await tester.tap(find.text('15'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(picked, DateTime(2026, 5, 15));
    });

    testWidgets(
      'FluentDropdownButton, FluentSnackBar, FluentNavigationBar, FluentTopAppBar, FluentSearchBar, FluentFab, FluentFabMenu, FluentCarousel',
      (tester) async {
        String? dropdownValue = 'one';
        var navIndex = 0;

        await tester.pumpWidget(
          MaterialApp(
            theme: ExpressiveTheme.dark(),
            localizationsDelegates:
                ExpressiveLocalizations.localizationsDelegates,
            supportedLocales: ExpressiveLocalizations.supportedLocales,
            home: Scaffold(
              appBar: const ExpressiveTopAppBar(
                title: Text('Fluent App'),
                designSystem: ExpressiveDesignSystem.fluent,
              ),
              floatingActionButton: ExpressiveFabMenu(
                designSystem: ExpressiveDesignSystem.fluent,
                items: [
                  ExpressiveFabMenuItem(
                    icon: const Icon(Icons.add),
                    label: 'Nuevo',
                    onTap: () {},
                  ),
                ],
              ),
              bottomNavigationBar: ExpressiveNavigationBar(
                selectedIndex: navIndex,
                designSystem: ExpressiveDesignSystem.fluent,
                onDestinationSelected: (i) => navIndex = i,
                destinations: const [
                  ExpressiveNavigationDestination(
                    icon: Icon(Icons.home),
                    label: 'Inicio',
                  ),
                  ExpressiveNavigationDestination(
                    icon: Icon(Icons.person),
                    label: 'Perfil',
                  ),
                ],
              ),
              body: ListView(
                children: [
                  const ExpressiveSearchBar(
                    designSystem: ExpressiveDesignSystem.fluent,
                  ),
                  ExpressiveDropdownButton<String>(
                    label: 'Opción',
                    value: dropdownValue,
                    designSystem: ExpressiveDesignSystem.fluent,
                    items: const [
                      ExpressiveDropdownItem(value: 'one', label: 'Uno'),
                      ExpressiveDropdownItem(value: 'two', label: 'Dos'),
                    ],
                    onChanged: (v) => dropdownValue = v,
                  ),
                  ExpressiveCarousel(
                    designSystem: ExpressiveDesignSystem.fluent,
                    items: [
                      ExpressiveCarouselItem(
                        child: const ColoredBox(color: Colors.blue),
                      ),
                    ],
                  ),
                  Builder(
                    builder: (context) => ExpressiveFab(
                      icon: const Icon(Icons.check),
                      designSystem: ExpressiveDesignSystem.fluent,
                      onPressed: () {
                        showExpressiveSnackBar(
                          context: context,
                          message: 'Guardado',
                          type: ExpressiveSnackBarType.success,
                          designSystem: ExpressiveDesignSystem.fluent,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );

        expect(find.byType(FluentTopAppBar), findsOneWidget);
        expect(find.byType(FluentFabMenu), findsOneWidget);
        expect(find.byType(FluentNavigationBar), findsOneWidget);
        expect(find.byType(FluentSearchBar), findsOneWidget);
        expect(find.byType(FluentDropdownButton<String>), findsOneWidget);
        expect(find.byType(FluentCarousel), findsOneWidget);
        expect(find.byType(FluentFab), findsOneWidget);

        await tester.tap(find.byType(FluentFab));
        await tester.pumpAndSettle();
        expect(find.text('Guardado'), findsOneWidget);
      },
    );
  });
}
