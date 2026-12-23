---
name: expressive-kit
description: Use this skill to implement, style, or migrate Flutter applications using expressive_kit (adaptive Material 3 Expressive and Fluent 2 design system via unified Expressive* components, themes, typography, localization, and motion).
---

# Expressive Kit — AI Agent Skill & Implementation Guide

`expressive_kit` is an adaptive Flutter UI kit that exposes a single unified `Expressive*` API (`package:expressive_kit/expressive_kit.dart`). Every `Expressive*` component automatically adapts to the host operating system (`TargetPlatform`) or to an explicit `ExpressiveDesignSystem` override (`auto`, `material`, `fluent`), providing cohesive shapes, physical motion curves, wavy progress indicators, bundled variable fonts, and built-in localization.

> **IMPORTANT API RULE**: Always import `package:expressive_kit/expressive_kit.dart` and use **only** the public `Expressive*` components, helpers, tokens, and models documented below. Never import or reference internal package implementation files under `lib/src/`.

Use this guide to:
1. Initialize or configure themes, adaptive design system scope, fonts, and localizations in any Flutter app.
2. Build new UI interfaces using `Expressive*` components.
3. Migrate and replace standard Flutter widgets (Material/Cupertino) with `Expressive*` equivalents.

---

## 1. Quick Setup & Dependencies

Ensure `pubspec.yaml` includes `expressive_kit` and `hugeicons`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  expressive_kit: ^2.1.3
  hugeicons: ^4.4.0
```

> **CRITICAL RULE FOR ICONS**: All `Expressive*` components are designed to pair with **HugeIcons**. Prefer `HugeIcon` over Flutter's default `Icons.xxx`:
> ```dart
> import 'package:hugeicons/hugeicons.dart';
>
> const HugeIcon(
>   icon: HugeIcons.strokeRoundedSparkles,
>   color: Colors.white,
>   size: 20,
> )
> ```

---

## 2. Adaptive Design System (`ExpressiveDesignSystem`)

Every `Expressive*` widget accepts an optional `designSystem` parameter defaulting to `ExpressiveDesignSystem.auto`:
- `ExpressiveDesignSystem.auto`: resolves automatically from the platform (`TargetPlatform.windows` adapts to desktop Fluent styling; other platforms adapt to Material 3 Expressive).
- `ExpressiveDesignSystem.material`: forces Material 3 Expressive styling.
- `ExpressiveDesignSystem.fluent`: forces desktop Fluent styling.

Use `ExpressiveDesignSystemScope` to set a default for a widget subtree, or pass `designSystem:` directly to any `Expressive*` widget:

```dart
ExpressiveDesignSystemScope(
  designSystem: ExpressiveDesignSystem.fluent,
  child: Column(
    children: [
      ExpressiveButton(label: 'Follows Scope', onPressed: () {}),
      ExpressiveButton(
        label: 'Per-Widget Override',
        designSystem: ExpressiveDesignSystem.material,
        onPressed: () {},
      ),
    ],
  ),
);

// Programmatic resolution inside custom widgets:
final activeSystem = resolveDesignSystem(context);
```

---

## 3. Theme, Typography, Colors & Localization

### 3.1 Applying `ExpressiveTheme`
Replace standard `ThemeData` inside `MaterialApp`:

```dart
import 'package:expressive_kit/expressive_kit.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expressive App',
      theme: ExpressiveTheme.light(
        baseColor: ExpressiveColors.defaultColor,
        fontFamily: ExpressiveFonts.defaultFont,
      ),
      darkTheme: ExpressiveTheme.dark(
        baseColor: ExpressiveColors.defaultColor,
        fontFamily: ExpressiveFonts.defaultFont,
      ),
      themeMode: ExpressiveTheme.defaultTheme,
      localizationsDelegates: ExpressiveLocalizations.localizationsDelegates,
      supportedLocales: ExpressiveLocalizations.supportedLocales,
      home: const HomeScreen(),
    );
  }
}
```

### 3.2 Bundled Variable Fonts (`ExpressiveFonts`)
9 bundled variable font families ready to use with zero network requests:

| Constant | Font Name | Best For |
| :--- | :--- | :--- |
| `ExpressiveFonts.googleSansFlex` | Google Sans Flex | Modern, clean UI & headings (`defaultFont`) |
| `ExpressiveFonts.merriweather` | Merriweather | Serif • Editorial reading |
| `ExpressiveFonts.montserrat` | Montserrat | Geometric, punchy branding & cards |
| `ExpressiveFonts.nunito` | Nunito | Rounded sans • Friendly & playful |
| `ExpressiveFonts.openSans` | Open Sans | Humanist sans • Neutral mobile UI |
| `ExpressiveFonts.orbitron` | Orbitron | Futuristic, tech, numbers |
| `ExpressiveFonts.playfairDisplay` | Playfair Display | High-contrast classical serif |
| `ExpressiveFonts.roboto` | Roboto | Neo-grotesque sans • Standard copy |
| `ExpressiveFonts.sourceCodePro` | Source Code Pro | Monospace • Code & terminals |

```dart
final allFonts = ExpressiveFonts.availableFonts; // static const Map<String, String>
```

### 3.3 Color Palette & Helpers (`ExpressiveColors`)
```dart
final defaultColor = ExpressiveColors.defaultColor; // Colors.teal
final redColor = ExpressiveColors.fromKey('RED');
final colorKey = ExpressiveColors.toKey(Colors.teal); // 'TEAL'
final palette = ExpressiveColors.palette; // 19 curated colors
```

### 3.4 Built-in Localization (`ExpressiveLocalizations` & `ExpressiveLanguages`)
Supports 6 locales (`en`, `es`, `it`, `de`, `fr`, `pt`):

```dart
// Context extensions via ExpressiveLocalizationExtensions
final themeLabel = ThemeMode.system.localizedName(context);
final localeLabel = const Locale('it').localizedName(context);
final colorLabel = Colors.teal.localizedName(context);

// Locale utilities
final defaultLocale = ExpressiveLanguages.defaultLocale; // Locale('en', 'US')
final locales = ExpressiveLanguages.supportedLocales;
final resolved = ExpressiveLanguages.fromLanguageCode('es'); // Locale('es', 'ES')
```

### 3.5 Theme Persistence (`ExpressiveTheme` / `ThemeHelper`)
```dart
final key = ExpressiveTheme.toKey(ThemeMode.dark); // 'DARK'
final directKey = ThemeMode.system.key;            // 'SYSTEM'
final theme = ExpressiveTheme.fromKey(key);        // ThemeMode
final name = ThemeHelper.getThemeName(theme);
final mode = ThemeHelper.getThemeByName(name, fallback: ThemeMode.light);
```

### 3.6 Cross-Cutting Models (`AppDeviceInfo`, `AppPackageInfo`)
Immutable `Equatable` models with `toJson()`, `fromJson()`, and `copyWith()`:

```dart
final deviceInfo = AppDeviceInfo(
  id: 'device_01',
  platform: 'android',
  model: 'Pixel 9 Pro',
  brand: 'Google',
  versionRelease: '14',
  osBuild: 34,
  architecture: 'arm64-v8a',
  processor: 'Tensor G4',
  cpuCores: 8,
  physicalRamMb: 16384,
  availableRamMb: 8192,
  isLowRamDevice: false,
  isPhysicalDevice: true,
);

final packageInfo = AppPackageInfo(
  appName: 'Expressive Showcase',
  version: '2.0.1',
  buildNumber: '1',
  updateTime: DateTime.now(),
);
```

---

## 4. Motion & Tactile Feedback (`ExpressiveMotion` & `ExpressivePressable`)

```dart
// Curves
ExpressiveMotion.springBouncy
ExpressiveMotion.springGentle
ExpressiveMotion.emphasized

// Durations
ExpressiveMotion.durationShort    // 150ms
ExpressiveMotion.durationMedium   // 300ms
ExpressiveMotion.durationLong     // 500ms
```

```dart
ExpressivePressable(
  onTap: () => print('Tapped'),
  child: Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.primaryContainer,
      borderRadius: BorderRadius.circular(16),
    ),
    child: const Text('Tap for tactile feedback'),
  ),
)
```

---

## 5. Components Catalog & Usage (`Expressive*`)

All `Expressive*` widgets support `designSystem: ExpressiveDesignSystem.auto` (optional).

### 5.1 Buttons & Triggers

#### • `ExpressiveButton`
Variants: `ExpressiveButtonVariant.filled`, `.tonal`, `.elevated`, `.outlined`, `.text` (and named constructors `.filled()`, `.tonal()`, `.elevated()`, `.outlined()`, `.text()`).
Sizes: `ExpressiveButtonSize.extraSmall`, `.small`, `.medium`, `.large`, `.extraLarge`.

```dart
ExpressiveButton.filled(
  label: 'Get Started',
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedArrowRight01, size: 20),
  trailingIcon: const HugeIcon(icon: HugeIcons.strokeRoundedSparkles, size: 18),
  size: ExpressiveButtonSize.medium,
  isLoading: false,
  isExpanded: false,
  onPressed: () {},
)
```

#### • `ExpressiveSplitButton`
Primary button + contextual trailing action sharing `ExpressiveButtonVariant` and `ExpressiveButtonSize`:

```dart
ExpressiveSplitButton(
  label: 'Export Document',
  leadingIcon: const HugeIcon(icon: HugeIcons.strokeRoundedDownload01, size: 20),
  variant: ExpressiveButtonVariant.filled,
  size: ExpressiveButtonSize.medium,
  onPressed: () => print('Primary export tapped'),
  onTrailingPressed: () => print('Open export formats'),
)
```

#### • `ExpressiveButtonGroup<T>`
Option selector (`ExpressiveButtonGroupItem<T>`) with optional icons, `isExpanded`, `height`, `backgroundColor`, `selectedColor`, and `borderRadius`:

```dart
ExpressiveButtonGroup<String>(
  selectedValue: currentFilter,
  onSelected: (val) => setState(() => currentFilter = val),
  items: const [
    ExpressiveButtonGroupItem(
      value: 'all',
      label: 'All',
      icon: HugeIcon(icon: HugeIcons.strokeRoundedFilter, size: 18),
    ),
    ExpressiveButtonGroupItem(
      value: 'active',
      label: 'Active',
      icon: HugeIcon(icon: HugeIcons.strokeRoundedFlash, size: 18),
    ),
  ],
)
```

#### • `ExpressiveIconButton`
Shapes: `.circle()`, `.squircle()`, or `shape: ExpressiveIconButtonShape.roundedRectangle`.
Variants: `ExpressiveIconButtonVariant.standard`, `.tonal`, `.filled`, `.outlined`.
Sizes: `ExpressiveIconButtonSize.small`, `.medium`, `.large`. Supports `badgeText`, `showBadgeDot`, and `tooltip`:

```dart
ExpressiveIconButton.circle(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedFavourite),
  variant: ExpressiveIconButtonVariant.filled,
  size: ExpressiveIconButtonSize.medium,
  onPressed: () {},
)

ExpressiveIconButton.squircle(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedMail01),
  variant: ExpressiveIconButtonVariant.tonal,
  badgeText: '9+',
  onPressed: () {},
)
```

---

### 5.2 Form & Interactive Controls

#### • `ExpressiveRadioButton<T>`
Supports `value`, `groupValue`, `onChanged`, `toggleable`, `label`, `subtitle`, `isError`, `activeColor`, and `inactiveColor`:

```dart
ExpressiveRadioButton<String>(
  value: 'standard',
  groupValue: selectedOption,
  label: 'Standard',
  subtitle: 'Default delivery cadence',
  toggleable: true,
  onChanged: (val) => setState(() => selectedOption = val),
)
```

#### • `ExpressiveSwitch`
Supports `value`, `onChanged`, `showIcons`, `activeThumbIcon`, `inactiveThumbIcon`, and custom track/thumb colors:

```dart
ExpressiveSwitch(
  value: isEnabled,
  onChanged: (val) => setState(() => isEnabled = val),
)
```

#### • `ExpressiveSlider`
Supports `value`, `min`, `max`, `divisions`, `step`, `title`, `subtitle`, `showSteppers` (auto-shown when `divisions > 0`), `onChangeStart`, `onChanged`, and `onChangeEnd`:

```dart
ExpressiveSlider(
  value: sliderValue,
  min: 0,
  max: 100,
  divisions: 20,
  step: 5,
  title: 'Volume',
  subtitle: 'Media & notifications',
  onChangeStart: (val) {},
  onChanged: (val) => setState(() => sliderValue = val),
  onChangeEnd: (val) {},
)
```

#### • `ExpressiveTextFormField`
Extends `FormField<String>` with `.filled()`, `.outlined()`, and `.tonal()` constructors, `Form` validation/save/reset, `showClearButton`, `obscureText`, `showPasswordToggle`, `maxLength`, and `isDense`:

```dart
ExpressiveTextFormField.filled(
  labelText: 'Email address',
  hintText: 'alex@expressive.dev',
  showClearButton: true,
  prefixIcon: const HugeIcon(icon: HugeIcons.strokeRoundedMail01),
  validator: (val) =>
      (val == null || !val.contains('@')) ? 'Enter a valid email' : null,
)

ExpressiveTextFormField.outlined(
  labelText: 'Password',
  obscureText: true,
  showPasswordToggle: true,
)

ExpressiveTextFormField.tonal(
  labelText: 'Notes',
  maxLines: 3,
  maxLength: 120,
)
```

#### • `ExpressiveDropdownButton<T>`
Dropdown trigger opening a modal picker with `ExpressiveDropdownItem<T>` (`value`, `label`, `subtitle`, `icon`, `enabled`):

```dart
ExpressiveDropdownButton<String>(
  label: 'Device group',
  modalTitle: 'Select a group',
  hintText: 'No group assigned',
  value: selectedGroup,
  items: const [
    ExpressiveDropdownItem<String>(
      value: 'living_room',
      label: 'Living Room',
      subtitle: 'Lights, TV & Speaker',
      icon: HugeIcon(icon: HugeIcons.strokeRoundedHome01),
    ),
    ExpressiveDropdownItem<String>(
      value: 'workspace',
      label: 'Workspace',
      subtitle: 'Desk lamp & Monitor',
      icon: HugeIcon(icon: HugeIcons.strokeRoundedDashboardSquare01),
    ),
  ],
  onChanged: (val) => setState(() => selectedGroup = val),
)
```

#### • `ExpressiveSearchBar`
Supports `hintText`, `controller`, `onChanged`, `onSubmitted`, `onTap`, `leading`, `trailing`, `readOnly`, and `autoFocus`:

```dart
ExpressiveSearchBar(
  hintText: 'Search documents, files...',
  onChanged: (query) => filterItems(query),
  onSubmitted: (query) => submitSearch(query),
  trailing: ExpressiveIconButton.circle(
    icon: const HugeIcon(icon: HugeIcons.strokeRoundedFilter, size: 20),
    onPressed: () {},
  ),
)
```

---

### 5.3 Progress & Feedback

#### • `ExpressiveLinearProgressIndicator` & `ExpressiveCircularProgressIndicator`
Determinate (`value: 0.0..1.0`) or indeterminate (`value: null`). Determinate value changes animate smoothly across both Material 3 Expressive and Fluent 2 (`ExpressiveMotion.durationMedium`, `ExpressiveMotion.springGentle`), while indeterminate mode retains its continuous infinite loading animation.

```dart
// Determinate
const ExpressiveLinearProgressIndicator(value: 0.65)
const ExpressiveCircularProgressIndicator(value: 0.75, size: 64)

// Indeterminate
const ExpressiveLinearProgressIndicator()
const ExpressiveCircularProgressIndicator(size: 64)
```

#### • `ExpressiveSnackBar` & `showExpressiveSnackBar`
5 semantic variants (`ExpressiveSnackBarType.neutral`, `.info`, `.success`, `.warning`, `.error`):

```dart
showExpressiveSnackBar(
  context: context,
  title: 'Export completed',
  message: 'Your file is ready.',
  type: ExpressiveSnackBarType.success,
  actionLabel: 'Undo',
  onAction: () {},
  showCloseIcon: true,
);
```

---

### 5.4 Navigation, Containment, Dialogs & Pickers

#### • `ExpressiveTopAppBar`
Standard and `.large()` constructors with optional `leading`, `actions`, `centerTitle`, `showBackButton`, `onBack`:

```dart
ExpressiveTopAppBar(
  title: const Text('Dashboard'),
  actions: [
    ExpressiveIconButton.circle(
      icon: const HugeIcon(icon: HugeIcons.strokeRoundedNotification01),
      badgeText: '5',
      onPressed: () {},
    ),
  ],
)

ExpressiveTopAppBar.large(
  titleText: 'Settings',
  actions: [
    ExpressiveIconButton.circle(
      icon: const HugeIcon(icon: HugeIcons.strokeRoundedSearch01),
      onPressed: () {},
    ),
  ],
)
```

#### • `ExpressiveNavigationBar`
Bottom navigation bar with `ExpressiveNavigationDestination` (`icon`, `selectedIcon`, `label`, `badgeText`, `showBadgeDot`):

```dart
ExpressiveNavigationBar(
  selectedIndex: currentIndex,
  onDestinationSelected: (index) => setState(() => currentIndex = index),
  destinations: const [
    ExpressiveNavigationDestination(
      label: 'Home',
      icon: HugeIcon(icon: HugeIcons.strokeRoundedHome01),
      selectedIcon: HugeIcon(icon: HugeIcons.strokeRoundedHome02),
    ),
    ExpressiveNavigationDestination(
      label: 'Alerts',
      icon: HugeIcon(icon: HugeIcons.strokeRoundedNotification01),
      badgeText: '3',
    ),
  ],
)
```

#### • `ExpressiveCard`, `ExpressiveCardGroup`, `ExpressiveListTile`, `ExpressiveBadge`
Grouped settings containers and standalone cards with `.modal()` and `.switchTile()` list tile variants:

```dart
ExpressiveCardGroup(
  title: 'Preferences',
  children: [
    ExpressiveListTile.modal(
      leading: const ExpressiveBadge(
        icon: HugeIcon(icon: HugeIcons.strokeRoundedCalendar01),
      ),
      title: const Text('Sync frequency'),
      subtitle: const Text('Tap to choose interval'),
      trailing: Text(syncFrequency),
      modalTitle: 'Sync frequency',
      modalItemsBuilder: (modalContext) => [
        ListTile(
          title: const Text('Every 15 minutes'),
          onTap: () => Navigator.pop(modalContext),
        ),
      ],
    ),
    ExpressiveListTile.switchTile(
      leading: const ExpressiveBadge(
        icon: HugeIcon(icon: HugeIcons.strokeRoundedMoon02),
      ),
      title: const Text('Dark theme'),
      value: isDark,
      onChanged: (val) => toggleTheme(),
    ),
  ],
)
```

#### • `showExpressiveModalBottomSheet`
```dart
showExpressiveModalBottomSheet<void>(
  context: context,
  title: 'Quick actions',
  itemsBuilder: (modalContext) => [
    ListTile(
      leading: const HugeIcon(icon: HugeIcons.strokeRoundedShare01),
      title: const Text('Share'),
      onTap: () => Navigator.pop(modalContext),
    ),
  ],
);
```

#### • `ExpressiveAlertDialog` & `showExpressiveAlertDialog`
```dart
showExpressiveAlertDialog<bool>(
  context: context,
  title: 'Delete device?',
  content: 'This action cannot be undone.',
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedCancel01),
  isDestructive: true,
  confirmLabel: 'Delete',
  cancelLabel: 'Keep',
);
```

#### • `ExpressiveDatePicker` & `ExpressiveDatePickerDialog`
Supports day, single month, month range, single year, and 12-year range selection:

```dart
final day = await ExpressiveDatePicker.showDayPicker(context: context);
final month = await ExpressiveDatePicker.showMonthPicker(context: context);
final monthRange = await ExpressiveDatePicker.showMonthRangePicker(context: context);
final year = await ExpressiveDatePicker.showYearPicker(context: context);
final yearRange = await ExpressiveDatePicker.showYearRangePicker(context: context);
```

#### • `ExpressiveCarousel`
```dart
ExpressiveCarousel(
  height: 180,
  itemExtent: 220,
  items: [
    ExpressiveCarouselItem(
      onTap: () {},
      child: const Center(child: Text('Item #1')),
    ),
  ],
)
```

#### • `ExpressiveFab`, `ExpressiveExtendedFab` & `ExpressiveFabMenu`
```dart
ExpressiveFab(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedAdd01),
  size: ExpressiveFabSize.regular, // .small, .regular, .large
  onPressed: () {},
)

ExpressiveExtendedFab(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedTaskAdd01),
  label: 'New Task',
  onPressed: () {},
)

ExpressiveFabMenu(
  items: [
    ExpressiveFabMenuItem(
      label: 'Document',
      icon: const HugeIcon(icon: HugeIcons.strokeRoundedFile01),
      onTap: () {},
    ),
  ],
)
```

#### • `ExpressiveBarChart` & `ExpressiveLineChart`
Unified adaptive charts backed by `Equatable` models (`ExpressiveChartPoint`, `ExpressiveChartSeries`, `ExpressiveChartReferenceLine`, `ExpressiveChartRangeBand`, `ExpressiveChartRangePoint`, `ExpressiveChartAnnotation`, `ExpressiveChartSelection`):

```dart
ExpressiveBarChart(
  unit: 'km',
  points: const [
    ExpressiveChartPoint(label: 'L', value: 1.10, tooltipLabel: 'Lun, 7 dic'),
    ExpressiveChartPoint(label: 'D', value: 5.67, isHighlighted: true),
  ],
  referenceLine: const ExpressiveChartReferenceLine(value: 8.05, label: '8,05'),
  onSelectionChanged: (selection) {},
)

ExpressiveLineChart(
  series: const [
    ExpressiveChartSeries(
      id: 's1',
      name: 'Series A',
      points: [
        ExpressiveChartPoint(label: '03/03', value: 297),
        ExpressiveChartPoint(label: '03/04', value: 284),
      ],
    ),
    ExpressiveChartSeries(
      id: 's2',
      name: 'Series B',
      markerShape: ExpressiveChartMarkerShape.square,
      points: [
        ExpressiveChartPoint(label: '03/03', value: 292),
        ExpressiveChartPoint(label: '03/04', value: 287),
      ],
    ),
  ],
  annotations: const [
    ExpressiveChartAnnotation(pointIndex: 1, label: '3 events'),
  ],
  onSelectionChanged: (selection) {},
)

ExpressiveSegmentChart(
  points: const [
    ExpressiveChartPoint(label: 'Food', value: 420),
    ExpressiveChartPoint(label: 'Transport', value: 185),
  ],
  totalLabel: 'Total',
  unit: 'USD',
  isExpanded: false,
  onSelectionChanged: (selection) {},
  onActionPressed: (point, index) {},
)
```

---

## 6. Migration & Replacement Guide

| Legacy Widget | `expressive_kit` Equivalent |
| :--- | :--- |
| `ElevatedButton` / `FilledButton` | `ExpressiveButton.filled(...)` / `.elevated(...)` |
| `OutlinedButton` / `TextButton` | `ExpressiveButton.outlined(...)` / `.text(...)` / `.tonal(...)` |
| `IconButton` | `ExpressiveIconButton.circle(...)` / `.squircle(...)` |
| `SegmentedButton` | `ExpressiveButtonGroup<T>(...)` |
| `Radio` / `RadioListTile` | `ExpressiveRadioButton<T>(...)` |
| `Switch` / `CupertinoSwitch` | `ExpressiveSwitch(...)` |
| `Slider` | `ExpressiveSlider(...)` |
| `TextFormField` / `TextField` | `ExpressiveTextFormField.filled(...)` / `.outlined(...)` / `.tonal(...)` |
| `DropdownButton` | `ExpressiveDropdownButton<T>(...)` |
| `SearchBar` | `ExpressiveSearchBar(...)` |
| `LinearProgressIndicator` | `ExpressiveLinearProgressIndicator(...)` |
| `CircularProgressIndicator` | `ExpressiveCircularProgressIndicator(...)` |
| `SnackBar` | `showExpressiveSnackBar(...)` / `ExpressiveSnackBar` |
| `AppBar` | `ExpressiveTopAppBar(...)` / `ExpressiveTopAppBar.large(...)` |
| `NavigationBar` / `BottomNavigationBar` | `ExpressiveNavigationBar(...)` |
| `ListTile` | `ExpressiveListTile(...)` / `.modal(...)` / `.switchTile(...)` |
| `Card` | `ExpressiveCard(...)` / `ExpressiveCardGroup(...)` |
| `showModalBottomSheet` | `showExpressiveModalBottomSheet(...)` |
| `AlertDialog` / `showDialog` | `ExpressiveAlertDialog(...)` / `showExpressiveAlertDialog(...)` |
| `showDatePicker` | `ExpressiveDatePicker.showDayPicker(...)` / `.showMonthPicker(...)` / `.showMonthRangePicker(...)` / `.showYearPicker(...)` / `.showYearRangePicker(...)` |
| `FloatingActionButton` | `ExpressiveFab(...)` / `ExpressiveExtendedFab(...)` / `ExpressiveFabMenu(...)` |
| Bar chart | `ExpressiveBarChart(points: [...])` |
| Line chart | `ExpressiveLineChart(series: [...])` |
| Segment / stacked bar chart | `ExpressiveSegmentChart(points: [...])` |
| `ThemeData(...)` | `ExpressiveTheme.light(...)` / `.dark(...)` |
| `GoogleFonts.xxx()` | `ExpressiveFonts.xxx` |
| `Icon(Icons.xxx)` | `HugeIcon(icon: HugeIcons.xxx)` |
