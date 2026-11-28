import 'package:expressive_kit/expressive_kit.dart';
import 'package:expressive_kit/src/fluent/fluent.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('ExpressiveDesignSystem resolution', () {
    testWidgets('auto resolves to material on non-Windows platforms', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      late ExpressiveDesignSystem resolved;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              resolved = resolveDesignSystem(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(resolved, ExpressiveDesignSystem.material);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('auto resolves to fluent on Windows', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      late ExpressiveDesignSystem resolved;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              resolved = resolveDesignSystem(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(resolved, ExpressiveDesignSystem.fluent);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('explicit designSystem overrides OS detection', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      late ExpressiveDesignSystem forcedMaterial;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              forcedMaterial = resolveDesignSystem(
                context,
                ExpressiveDesignSystem.material,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      expect(forcedMaterial, ExpressiveDesignSystem.material);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets(
      'ExpressiveDesignSystemScope sets subtree default and can be overridden',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
        late ExpressiveDesignSystem scoped;
        late ExpressiveDesignSystem overridden;

        await tester.pumpWidget(
          MaterialApp(
            home: ExpressiveDesignSystemScope(
              designSystem: ExpressiveDesignSystem.fluent,
              child: Builder(
                builder: (context) {
                  scoped = resolveDesignSystem(context);
                  overridden = resolveDesignSystem(
                    context,
                    ExpressiveDesignSystem.material,
                  );
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
        );

        expect(scoped, ExpressiveDesignSystem.fluent);
        expect(overridden, ExpressiveDesignSystem.material);
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets(
      'of(context) returns auto when no scope and updateShouldNotify works',
      (tester) async {
        late ExpressiveDesignSystem withoutScope;
        await tester.pumpWidget(
          MaterialApp(
            home: Builder(
              builder: (context) {
                withoutScope = ExpressiveDesignSystemScope.of(context);
                return const SizedBox.shrink();
              },
            ),
          ),
        );
        expect(withoutScope, ExpressiveDesignSystem.auto);

        const scopeA = ExpressiveDesignSystemScope(
          designSystem: ExpressiveDesignSystem.fluent,
          child: SizedBox.shrink(),
        );
        const scopeB = ExpressiveDesignSystemScope(
          designSystem: ExpressiveDesignSystem.material,
          child: SizedBox.shrink(),
        );
        expect(scopeA.updateShouldNotify(scopeB), isTrue);
        expect(scopeA.updateShouldNotify(scopeA), isFalse);
      },
    );

    testWidgets(
      'renders Fluent widgets automatically on TargetPlatform.windows',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.windows;

        await tester.pumpWidget(
          MaterialApp(
            theme: ExpressiveTheme.light().copyWith(
              platform: TargetPlatform.windows,
            ),
            home: Scaffold(
              body: Column(
                children: [
                  ExpressiveButton(label: 'Guardar', onPressed: () {}),
                  ExpressiveSwitch(value: true, onChanged: (_) {}),
                  const ExpressiveLinearProgressIndicator(value: 0.5),
                  const ExpressiveCircularProgressIndicator(value: 0.5),
                ],
              ),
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

    testWidgets('explicit designSystem overrides OS detection on both sides', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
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
        ),
      );

      expect(find.byType(FluentButton), findsOneWidget);
      expect(find.text('M3'), findsOneWidget);

      debugDefaultTargetPlatformOverride = null;
    });
  });
}
