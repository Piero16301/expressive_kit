## 2.1.3

* **Smooth Determinate Progress Animations (`ExpressiveLinearProgressIndicator` & `ExpressiveCircularProgressIndicator`)**:
  * Animated determinate value transitions using `TweenAnimationBuilder<double>` with `ExpressiveMotion.durationMedium` (`350ms`) and `ExpressiveMotion.springGentle` across both **Material 3 Expressive** (`MaterialExpressiveLinearProgressIndicator`, `MaterialExpressiveCircularProgressIndicator`) and **Microsoft Fluent 2** (`FluentLinearProgressIndicator`, `FluentCircularProgressIndicator`), while leaving indeterminate infinite loading animations unchanged.
  * Updated `Semantics` to continue reporting the target percentage immediately while the visual indicator animates smoothly.
* **Example Gallery & Tests**:
  * Added three determinate percentage jump controls (`+10%`, `+20%`, `+30%`) to `example/lib/pages/progress_page.dart` to showcase the smooth value transitions.
  * Added widget tests in `test/src/widgets/expressive_loading_indicator_test.dart` covering smooth determinate value animation for both linear and circular indicators (**11/11** passing, **0** `flutter analyze` issues).

## 2.1.2

* **Segment Chart Header & Responsive Alignment (`ExpressiveSegmentChart`)**:
  * Aligned the right header column (selected category summary and action button) flush to the right edge on wide desktop and web viewports in `MaterialExpressiveSegmentChart` (`MainAxisAlignment.spaceBetween`).
  * Removed the parenthesized percentage from the selected category summary in `MaterialExpressiveSegmentChart` so only the formatted category value is displayed (`'· $valueFormat'`).
  * Added the selected category indicator (square swatch, label, and `'· $selectedValueFormat'`) above the action button in `FluentSegmentChart`, styled with Fluent 2 typography and color tokens.
* **Documentation & Tests**:
  * Added `screenshots/charts_material.gif` and `screenshots/charts_fluent.gif` with detailed chart walkthroughs in `README.md`.
  * Updated `test/src/widgets/expressive_segment_chart_test.dart` and `test/src/fluent/widgets/fluent_segment_chart_test.dart` with wide-screen alignment and header summary assertions (**0** `dart analyze` issues).

## 2.1.1

* **Native Microsoft Fluent 2 `ExpressiveSegmentChart` (`StackedBarChart`)**:
  * Implemented `FluentSegmentChart` with proportional rectangular segments, Light & Dark mode palettes, hover/touch floating Fluent 2 `shadow16` callout with vertical accent bar, and interactive legend focus isolation with hollow square swatches.
  * Updated `MaterialExpressiveSegmentChart` and `FluentSegmentChart` so `isExpanded: true` hugs its content without leaving blank bottom space, and hardened the Material header so the selected category summary stays on a single line at full font size without overflowing on narrow viewports.
* **Touch & Hover Chart Interaction (`ChartInteractionOverlay`)**:
  * Updated `ExpressiveBarChart`, `ExpressiveLineChart`, and `ExpressiveSegmentChart` so touch press-and-hold shows the value callout/scrubber immediately on pointer down and clears it upon release (`onPointerUp` / `onPointerCancel`), while preserving continuous hover scrubbing on Web and Desktop.
* **Example Gallery, Tests & Coverage**:
  * Added an interactive `ExpressiveSegmentChart` playground to `example/lib/pages/charts_page.dart` with `Expenses (M3)`, `Legends (Fluent)`, and `Empty` datasets.
  * Added `test/src/fluent/widgets/fluent_segment_chart_test.dart` and expanded segment/bar/line chart tests, reaching **99.57% line coverage** (`7131/7162` lines, **281** passing tests) with **0** `dart analyze` issues.

## 2.1.0

* **Adaptive Data Visualization (`ExpressiveBarChart` & `ExpressiveLineChart`)**:
  * Added `ExpressiveBarChart` with distinct **Material 3 Expressive** (rounded capsule/stadium bars, right-aligned Y-axis, optional reference goal line, vertical scrubber with top ring, and elevated M3 Expressive tooltip) and **Microsoft Fluent 2** (rectangular categorical bars, left-aligned Y-axis, horizontal gridlines, top value labels, and Fluent 2 `shadow8` callout) implementations.
  * Added `ExpressiveLineChart` supporting $1\text{..}N$ overlapping `ExpressiveChartSeries`, cross-platform vertical scrubber (`MouseRegion` hover for Web/Desktop + `GestureDetector` tap/drag for Mobile), uniform or stepped `ExpressiveChartRangeBand`s, vertical dashed/solid `ExpressiveChartAnnotation`s, `ExpressiveChartReferenceLine`s, smooth cubic curves, and an interactive series-toggling legend.
* **Unified Chart Data Models (`expressive_chart_data.dart`)**:
  * Added immutable `Equatable` models exported from `package:expressive_kit/expressive_kit.dart`: `ExpressiveChartPoint`, `ExpressiveChartSeries`, `ExpressiveChartMarkerShape`, `ExpressiveChartReferenceLine`, `ExpressiveChartRangeBand`, `ExpressiveChartRangePoint`, `ExpressiveChartAnnotation`, `ExpressiveChartSelection`, and `ExpressiveChartSelectionEntry`.
* **Localization, Example Gallery & Tests**:
  * Added 5 chart localization keys (`chartNoData`, `chartClearSelection`, `chartBarSemantics`, `chartLineSemantics`, `chartToggleSeries`) across all 6 supported languages (`en`, `es`, `de`, `fr`, `it`, `pt`).
  * Added an interactive `Charts` playground page (`example/lib/pages/charts_page.dart`) showcasing sample datasets and live parameter controls.
  * Added 8 new unit and widget test suites (`269` passing tests total, **99.62%** line coverage `6565/6590` lines, **0** `dart analyze` issues).

## 2.0.1

* **Static Analysis & Lint Compliance (`Flutter 3.50.1` / `very_good_analysis`)**:
  * Resolved all 311 analyzer issues across `lib/`, `test/`, and `pubspec.yaml` without adding any `// ignore:` directives.
  * Updated `FluentPressable.builder` (`{required bool isPressed}`) and `FluentListTile` helpers to use named boolean parameters (`avoid_positional_boolean_parameters`).
  * Added explicit `on Object` catch clauses, sorted dependencies alphabetically in `pubspec.yaml`, fixed doc-comment references, applied `dart fix` / `dart format`, and wrapped lines to 80 characters.
* **Tests & Coverage**:
  * Updated widget tests for runtime coverage of `const` constructors (`ExpressiveButtonGroupItem`, `ExpressiveDropdownItem`, `ExpressiveNavigationDestination`, `ExpressiveTopAppBar.large`, and `ExpressiveCircularProgressIndicator`), maintaining **100.00% line coverage** (`4961/4961` lines, 237 tests) with **0** `fvm flutter analyze` issues.

## 2.0.0

* **Breaking Changes (`AppDeviceInfo`)**:
  * Generalized `AppDeviceInfo` for cross-platform OS and hardware reporting (`wearos`, `android`, `ios`, `windows`, `macos`, `linux`).
  * Added `platform` (`String?`), `architecture` (`String?`), and `cpuCores` (`int?`) properties.
  * Renamed `sdkInt` to `osBuild`, `physicalRamSize` to `physicalRamMb` (MB), and `availableRamSize` to `availableRamMb` (MB).
  * Updated `AppDeviceInfo.fromJson()` with backwards-compatible fallbacks for legacy keys (`sdkInt`, `physicalRamSize`, `availableRamSize`).
  * Updated `AppDeviceInfo.toJson()` to omit `null` fields for cleaner serialization (e.g., Firestore).
* **Tests**:
  * Updated `test/src/models/app_device_info_test.dart` for the new fields, `toJson()` null-omission, and `fromJson()` legacy key fallbacks.

## 1.0.1

* **Single Year Picker (`ExpressiveDatePicker.showYearPicker`)**:
  * Added `ExpressiveDatePickerMode.year` and `ExpressiveDatePicker.showYearPicker(...)` (returning `Future<DateTime?>`) across both Material 3 Expressive and Microsoft Fluent 2, with 12-year page navigation, `firstDate`/`lastDate` bounds, and localized prompts (`datePickerSelectYear`, `datePickerChooseYear`) across all 6 supported languages (`en`, `es`, `fr`, `de`, `it`, `pt`).
  * Added a `Pick Year` interactive demo button to `example/lib/pages/content_page.dart`.
* **Internal Deduplication & Test Coverage**:
  * Consolidated shared state and boilerplate across Material and Fluent implementations (`ExpressiveBaseDatePickerDialog`, `ExpressiveBaseSlider`, `ExpressiveBaseRadioButton`, and unified `Expressive*` wrapper forwarding) while maintaining **100.00% line coverage** (`4945/4945` lines, 235 tests).

## 1.0.0

* **Adaptive Multi-Platform Design System (`ExpressiveDesignSystem`)**:
  * Added `ExpressiveDesignSystem` (`auto`, `material`, `fluent`), `ExpressiveDesignSystemScope`, and `resolveDesignSystem(context, designSystem)` so every `Expressive*` widget automatically renders **Microsoft Fluent 2** on Windows (`TargetPlatform.windows`) and **Material 3 Expressive** on all other platforms, with optional subtree and per-widget overrides.
  * Encapsulated the public API in `package:expressive_kit/expressive_kit.dart` so consumers exclusively use `Expressive*` components, while organizing Material 3 Expressive and Fluent 2 implementations symmetrically under internal `src/material/` and `src/fluent/` modules.
* **New `ExpressiveRadioButton<T>` Widget**:
  * Added `ExpressiveRadioButton<T>` supporting `toggleable` deselection, `label`, `subtitle`, `isError`, and custom `activeColor`/`inactiveColor` across both Material 3 Expressive and Fluent 2.
* **`ExpressiveButton` & `ExpressiveSplitButton` Enhancements**:
  * Expanded `ExpressiveButtonVariant` to 5 variants (`filled`, `tonal`, `outlined`, `elevated`, `text`) with corresponding named constructors (`.filled()`, `.tonal()`, `.outlined()`, `.elevated()`, `.text()`), 5 `ExpressiveButtonSize` tiers (`extraSmall`, `small`, `medium`, `large`, `extraLarge`), and optional `trailingIcon`.
* **Visual & Interaction Refinements**:
  * Improved `ExpressiveDatePicker` light-mode range highlight contrast (`monthRange` and `yearRange`) and unified horizontal/vertical range pill padding for symmetric alignment.
  * Aligned `ExpressiveSlider` in Fluent 2 mode with the Figma specification (`4px` rail, `18px` concentric thumb, interior-only division ticks, and state-reactive active track/thumb colors).
  * Redesigned `ExpressiveButtonGroup` in Fluent 2 mode as a horizontal `Subtle` Tablist (`44px` height, `Icon before` + label, subtle active background, `3px` brand indicator bar) without hover or selection flicker.
* **Testing, Coverage & Documentation**:
  * Achieved **100.00% line coverage** across the entire library (`5492/5492` lines, 230 tests) and reorganized `test/` to mirror `lib/` 1-to-1 across 81 test files.
  * Updated `example/` gallery with a live `Auto` / `Material` / `Fluent` design system switcher.
  * Updated `README.md` with animated GIF showcases for both Material 3 Expressive and Fluent 2, and updated `SKILL.md` for `1.0.0`.

## 0.1.3

* **`ExpressiveSlider` Enhancements**:
  * Added optional `onChangeStart` and `onChangeEnd` (`ValueChanged<double>?`) callbacks fired once per drag, tap, cancel, or stepper interaction.
  * Added optional `double? step` parameter to customize `-`/`+` stepper increments independently of `divisions` (with `assert(step == null || step > 0)`).
  * Hid `-`/`+` stepper buttons automatically when `divisions` is `null` (or `<= 0`) and added `assert(divisions != null || step == null)` preventing `step` without `divisions`.
* **Example Gallery & Tests**:
  * Updated `example/lib/pages/controls_page.dart` to showcase continuous (`divisions: null`), discrete (`divisions: 4`), and custom-step (`divisions: 20, step: 5`) sliders with `onChangeEnd`.
  * Expanded `test/src/widgets/expressive_slider_test.dart` maintaining **100.0% line coverage** on `expressive_slider.dart`.

## 0.1.2

* **Dialogs, Pickers & Feedback**:
  * Added `ExpressiveAlertDialog` and `showExpressiveAlertDialog<T>()` with 28dp rounded corners, responsive `maxWidth` (`400dp` standard / `480dp` for `isForm: true`) with auto-scroll across mobile/web/desktop, optional top `ExpressiveBadge` icon, destructive styling (`isDestructive`), loading state (`isConfirmLoading`), and configurable `ExpressiveButton` actions.
  * Added `ExpressiveDatePicker` (`showDayPicker`, `showMonthPicker`, `showMonthRangePicker`, `showYearRangePicker`) and `ExpressiveDatePickerDialog` supporting day, single month, month range, and 12-year range selection with range connectors, today indicators, `firstDate`/`lastDate` bounds, and locale-safe date formatting.
  * Added `ExpressiveSnackBar` and `showExpressiveSnackBar()` with 20dp floating geometry, 5 semantic tonal variants (`neutral`, `info`, `success`, `warning`, `error`), distinct `HugeIcons` leading icons (`strokeRoundedAlertCircle` for error), optional title/action/close button, and responsive width (margins on mobile `< 600px`, bounded `maxWidth` on web/desktop `>= 600px`).
* **Example Gallery & Tests**:
  * Added interactive demos for `ExpressiveAlertDialog`, `ExpressiveDatePicker`, and `ExpressiveSnackBar` in `example/lib/pages/content_page.dart`.
  * Added dedicated widget test suites in `test/src/widgets/expressive_alert_dialog_test.dart`, `test/src/widgets/expressive_date_picker_test.dart`, and `test/src/widgets/expressive_snack_bar_test.dart`.

## 0.1.1

* **Modal Bottom Sheet & List Tile Enhancements**:
  * Added `showExpressiveModalBottomSheet<T>()` helper (`lib/src/widgets/expressive_modal_bottom_sheet.dart`) providing a reusable 28dp rounded Material 3 Expressive modal bottom sheet with optional drag handle, centered title, `maxHeightFraction`, `SafeArea`, automatic scrolling, and support for `itemsBuilder` or custom `builder`.
  * Added `ExpressiveListTile.modal(...)` named constructor that automatically opens `showExpressiveModalBottomSheet` on tap (`modalTitle`, `modalItemsBuilder` / `modalBuilder`, `maxHeightFraction`, `modalBackgroundColor`, `showDragHandle`) and renders an automatic trailing chevron (`showChevron: true`, combinable with custom `trailing` widgets).
  * Refactored `ExpressiveDropdownButton` to delegate modal presentation to `showExpressiveModalBottomSheet`.
* **Example Gallery & Tests**:
  * Added interactive demos for `ExpressiveListTile.modal` (stateful `Sync frequency` selector and custom `Storage overview` sheet) and direct `showExpressiveModalBottomSheet` calls (`itemsBuilder` and `builder`) in `example/lib/pages/content_page.dart`.
  * Added dedicated unit/widget tests in `test/src/widgets/expressive_modal_bottom_sheet_test.dart` and expanded `test/src/widgets/expressive_list_tile_test.dart`.

## 0.1.0

* **New Form & Selection Widgets**:
  * Added `ExpressiveTextFormField` (extending `FormField<String>`) with `filled`, `outlined`, and `tonal` variants (plus named constructors `.filled()`, `.outlined()`, and `.tonal()`), Material 3 Expressive rounded-corner focus morphing (`ExpressiveMotion.springGentle`), built-in `Form` validation/save/reset support, optional `showClearButton` and `showPasswordToggle` actions powered by `HugeIcons`, character counters, and full color/border/padding customization.
  * Added `ExpressiveDropdownButton<T>` and `ExpressiveDropdownItem<T>` encapsulating an `ExpressiveCardGroup` + `ExpressiveListTile` + `ExpressiveBadge` trigger that opens a 28dp rounded `showModalBottomSheet` picker with icons, subtitles, disabled states, empty state, and error display.
* **Progress Indicators**:
  * Fixed the 180° wrap jump in `ExpressiveCircularProgressIndicator` indeterminate mode by synchronizing periodic rotation, sweep pulse, and wave phase frequencies over integer cycles.
  * Synchronized `ExpressiveLinearProgressIndicator` (`1389ms`) and `ExpressiveCircularProgressIndicator` (`4167ms`, 3 rotations) to the same smooth forward-moving cadence with continuous expansion/contraction and zero pauses or reversals.
* **Example Gallery & Tests**:
  * Modularized `example/lib/main.dart` into dedicated page files (`controls_page.dart`, `content_page.dart`, `progress_page.dart`, `navigation_page.dart`, `fonts_page.dart`) and shared `SectionHeader`, adding interactive demos for `ExpressiveTextFormField` and `ExpressiveDropdownButton`.
  * Added comprehensive widget tests achieving **100.0% line coverage** on `expressive_text_form_field.dart` and `expressive_dropdown_button.dart`.

## 0.0.11

* **Localization & Packaging**:
  * Restored tracked generated localization files under `lib/src/l10n/generated/` (with `// ignore_for_file: deprecated_member_use` headers) and removed `lib/src/l10n/generated/*` from `.gitignore` for out-of-the-box package consumption.

## 0.0.10

* **Environment & Dependencies**:
  * Raised minimum Dart SDK constraint from `>=3.12.0 <4.0.0` to `>=3.14.0 <4.0.0` and Flutter constraint from `>=3.47.0` to `>=3.50.0`.
  * Upgraded `material_ui` from `^1.9.0` to `^1.11.1`.
* **Localization & Tooling**:
  * Updated `l10n.yaml` `header` to include `// ignore_for_file: deprecated_member_use` on generated localization files.
  * Excluded generated localization outputs (`lib/src/l10n/generated/*`) from version control in `.gitignore`.

## 0.0.9

* **Dependencies**:
  * Upgraded `hugeicons` from `^1.2.0` to `^4.4.0`.
  * Upgraded `material_ui` from `^1.8.0` to `^1.9.0`.

## 0.0.8

* **Widgets & Layout Precision**:
  * Fixed indicator pill vertical spacing in `ExpressiveNavigationBar` on mobile platforms (Android, iOS) by scoping the `height` constraint inside `SafeArea`.
  * Preserved uniform, centered vertical alignment and consistent spacing between the active indicator pill and the top boundary of the navigation bar across all desktop (macOS, Windows, Linux) and mobile devices regardless of system gesture bar or home indicator insets.
  * Added unit and widget regression tests verifying cross-platform safe area bottom padding and indicator distance consistency.

## 0.0.7

* **Models & Cross-Cutting Properties**:
  * Added `AppDeviceInfo` model supporting device hardware, OS version release, SDK API level, processor, physical and available RAM sizes, and low-RAM flags with `toJson()`, `fromJson()`, `copyWith()`, and value equality via `Equatable`.
  * Added `AppPackageInfo` model supporting application name, semantic version, build number, and update time (ISO 8601 UTC) with `toJson()`, `fromJson()`, `copyWith()`, and value equality via `Equatable`.
  * Exported models directly via `package:expressive_kit/expressive_kit.dart`.
  * Added comprehensive unit test suites maintaining **100.0% line coverage** across all library source files.

## 0.0.6

* **Theme Persistence & Helpers**:
  * Added `ExpressiveTheme.fromKey()` and `ExpressiveTheme.toKey()` for serializing and deserializing `ThemeMode` to/from string keys (`'LIGHT'`, `'DARK'`, `'SYSTEM'`) for local storage (SharedPreferences, Hive, SQLite).
  * Added convenience aliases `ExpressiveTheme.getThemeByName()` and `ExpressiveTheme.getThemeName()`.
  * Added `ThemeHelper` class (and alias `ExpressiveThemeHelper`) providing standardized methods `getThemeName()`, `getThemeByName()`, `fromKey()`, and `toKey()`.
  * Added `.key` getter on `ThemeMode` (`ExpressiveThemeModeX`) and `Color` (`ExpressiveColorX`) for direct key lookup.

## 0.0.5

* **Internationalization & Localization (i18n / l10n)**:
  * Added `ExpressiveLanguages` (and alias `ExpressiveLocales`) providing `defaultLocale` (`Locale('en', 'US')`), predefined `supportedLocales` with language and country codes, individual language constants (`english`, `spanish`, `italian`, `german`, `french`, `portuguese`), and `fromLanguageCode()` resolver.
  * Added dedicated unit tests for `ExpressiveLanguages` maintaining **100.0% line coverage** across all library source files.

## 0.0.4

* **Internationalization & Localization (i18n / l10n)**:
  * Added built-in `ExpressiveLocalizations` supporting 6 locales: English (`en`), Spanish (`es`), Italian (`it`), German (`de`), French (`fr`), and Portuguese (`pt`).
  * Included localized strings for theme modes (`themeLight`, `themeDark`, `themeSystem`), language names, and all 19 standardized Material colors.
  * Added `ExpressiveLocalizationExtensions` providing convenient `.localizedName(context)` extension methods on `ThemeMode`, `Locale`, and `Color`.
  * Exported `ExpressiveLocalizations` directly in `package:expressive_kit/expressive_kit.dart`.
* **Theme & Colors**:
  * Added `ExpressiveColors` with standardized 19-color `palette`, `defaultColor` (`Colors.teal`), and `fromKey()` / `toKey()` helpers.
  * Adopted `ExpressiveColors.defaultColor` as the default `baseColor` parameter in `ExpressiveTheme.light()` and `ExpressiveTheme.dark()`.
  * Added `ExpressiveTheme.defaultTheme` initialized to `ThemeMode.system`.
  * Replaced deprecated `Color.value` access with `Color.toARGB32()` for Flutter 3.27+ wide color gamut support.
* **Typography**:
  * Unified `ExpressiveFonts` by replacing the redundant `getAvailableFonts()` method with the compile-time constant `availableFonts`.
  * Added `ExpressiveFonts.defaultFont` constant (`ExpressiveFonts.googleSansFlex`) and adopted it as default parameter in `ExpressiveTheme`.

## 0.0.3

* **Widgets & Enhancements**:
  * Fixed destination transition flicker in `ExpressiveNavigationBar` by transitioning color alpha directly (`activeIndicator.withValues(alpha: ...)`) rather than lerping to `Colors.transparent`.
  * Prevented color overshoots and white flashes in `ExpressiveNavigationBar` pill indicators by adopting `Curves.easeOutCubic`.
  * Added synchronized icon color tweening (`TweenAnimationBuilder<Color?>`) and smooth cross-fading for `selectedIcon` (`AnimatedSwitcher`).
  * Updated `ExpressiveNavigationBar` widget tests to maintain **100.0% line coverage** across all library source files.
* **AI Agent Skill**:
  * Added [`SKILL.md`](SKILL.md) (in repository root and `.agents/skills/expressive-kit/`) as an actionable guide for AI coding assistants (Antigravity, Cursor, Windsurf, Claude Code, GitHub Copilot).
  * Included complete component usage patterns, theme and variable font configurations, and a comprehensive widget-by-widget migration guide from standard Material/Cupertino to `expressive_kit`.
* **Documentation & Examples**:
  * Added dedicated interactive Typography tab in `example/lib/main.dart` showcasing all 9 bundled variable font specimens (`ExpressiveFonts`), live custom text preview, optical weight variations, and live global theme font switching.
  * Refined input field prefix icon sizing in `example/lib/main.dart` for visual precision.
  * Added `screenshots/fonts_components.png` and updated `README.md` with Section 5 "Typography & Variable Fonts".
  * Updated `README.md` with instructions on utilizing the AI agent skill and bumped installation version to `^0.0.3`.

## 0.0.2

* **Typography & Fonts**:
  * Added `ExpressiveFonts` utility with package-prefixed family constants and `getAvailableFonts()` lookup.
  * Bundled 9 curated variable fonts: Google Sans Flex, Merriweather, Montserrat, Nunito, Open Sans, Orbitron, Playfair Display, Roboto, and Source Code Pro.
  * Set `ExpressiveFonts.googleSansFlex` as default typography in `ExpressiveTheme.light()` and `ExpressiveTheme.dark()`.
  * Added comprehensive unit test coverage for typography utilities.
* **Icons Ecosystem**:
  * Fully unified icon ecosystem using `hugeicons: ^1.2.0` across all components and gallery example.
* **Documentation & Examples**:
  * Overhauled `README.md` with comprehensive English documentation, component showcases, and UI screenshots.
* **CI/CD & Automation**:
  * Configured automated pub.dev publishing via GitHub Actions with OpenID Connect (OIDC) token authentication on semantic release tags (`v*`).

## 0.0.1

* **Initial release of `expressive_kit`** — A cohesive Flutter design system implementing Material 3 Expressive guidelines.
* **Buttons & Actions**:
  * Added `ExpressiveButton` with filled, tonal, outlined variants, loading indicator, and full-width mode.
  * Added `ExpressiveSplitButton` with primary action and contextual trailing dropdown.
  * Added `ExpressiveButtonGroup` segmented picker with continuous sliding pill indicator.
  * Added `ExpressiveIconButton` supporting circle, squircle, and rounded rectangle shapes with badge/dot options.
* **Navigation**:
  * Added `ExpressiveNavigationBar` with animated pill selector, icon morphing, and badge dots.
  * Added `ExpressiveTopAppBar` with standard and large heading variants (`ExpressiveTopAppBar.large`).
  * Added `ExpressiveFabMenu` expandable floating speed dial menu.
  * Added `ExpressiveFab` in small (44dp), regular (56dp), large (80dp) sizes and `ExpressiveExtendedFab`.
* **Controls & Inputs**:
  * Added `ExpressiveSwitch` with capsule track and animated thumb check/cross icons.
  * Added `ExpressiveSlider` with thick capsule tracks and active progress feedback.
  * Added `ExpressiveSearchBar` 28dp pill container with trailing action slots and read-only mode.
* **Layout & Content**:
  * Added `ExpressiveCardGroup`, `ExpressiveListTile`, and `ExpressiveBadge` for Pixel Settings-style lists.
  * Added `ExpressiveCard` with 24dp adaptive corners and tactile touch reaction.
  * Added `ExpressiveCarousel` multi-browse horizontal scrolling with spring physics.
* **Progress & Motion**:
  * Added `ExpressiveLinearProgressIndicator` and `ExpressiveCircularProgressIndicator` with sinusoidal wavy paths (determinate and indeterminate).
  * Added `ExpressiveMotion` tokens (`springBouncy`, `springGentle`, `emphasized`).
  * Added `ExpressivePressable` for physical tactile compression on tap.
* **Theme & Typography**:
  * Added `ExpressiveTheme.light()` and `ExpressiveTheme.dark()` generators.
  * Added `ExpressiveFonts` with 9 bundled variable font families (Google Sans Flex, Merriweather, Montserrat, Nunito, Open Sans, Orbitron, Playfair Display, Roboto, Source Code Pro).
