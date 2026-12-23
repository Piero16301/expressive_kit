# Expressive Kit

[![pub package](https://img.shields.io/pub/v/expressive_kit.svg)](https://pub.dev/packages/expressive_kit)
[![pub points](https://img.shields.io/pub/points/expressive_kit?color=2E8B57&label=pub%20points)](https://pub.dev/packages/expressive_kit/score)
[![code factor](https://www.codefactor.io/repository/github/Piero16301/expressive_kit/badge)](https://www.codefactor.io/repository/github/Piero16301/expressive_kit)
[![analysis](https://github.com/Piero16301/expressive_kit/actions/workflows/deploy.yaml/badge.svg)](https://github.com/Piero16301/expressive_kit/actions)
[![codecov](https://codecov.io/gh/Piero16301/expressive_kit/graph/badge.svg)](https://codecov.io/gh/Piero16301/expressive_kit)
[![Star on GitHub](https://img.shields.io/github/stars/Piero16301/expressive_kit.svg?style=flat&logo=github&colorB=deeppink&label=stars)](https://github.com/Piero16301/expressive_kit)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20A%20Coffee-FFDD00?logo=buy-me-a-coffee&logoColor=black)](https://buymeacoffee.com/sanjuanpamk)

A modern, adaptive Flutter design system implementing **Material 3 Expressive** and **Microsoft Fluent 2** guidelines from a single unified `Expressive*` API. `expressive_kit` automatically adapts to the host platform (rendering Fluent 2 on Windows and Material 3 Expressive elsewhere, with subtree and per-widget overrides), bringing vibrant UI components, spring motion curves, tactile feedback, wavy progress indicators, curated variable fonts, and full dark/light theme support into your Flutter applications.

---

## Features

- 🎨 **Adaptive Multi-Platform Design**: Automatically renders **Microsoft Fluent 2** on Windows (`TargetPlatform.windows`) and **Material 3 Expressive** on mobile, macOS, Linux, and web — or override via `ExpressiveDesignSystemScope` / `designSystem`.
- ⚡ **Authentic Spring Motion**: Built-in motion tokens (`ExpressiveMotion.springBouncy`, `springGentle`, and `emphasized`) for natural, energetic physical feedback.
- 🌊 **Wavy Progress Indicators**: Sinusoidal linear and circular progress indicators for both determinate and indeterminate loading states with track spacing.
- 🔤 **Curated Variable Fonts**: Bundled typography presets via `ExpressiveFonts` (Google Sans Flex, Montserrat, Roboto, Open Sans, Orbitron, and more).
- 🌍 **Built-in Localization**: Out-of-the-box localizations for theme modes, colors, and languages across 6 languages (`en`, `es`, `it`, `de`, `fr`, `pt`).
- 📱 **Interactive Controls**: 5-variant/5-size buttons with loading states, split buttons, segmented/tablist pickers, multi-shape icon buttons, radio buttons, switches, sliders, configurable text form fields, and modal dropdown buttons.
- 🛡️ **High Test Coverage**: Production-ready, null-safe codebase tested with 99.57% unit and widget test coverage (`281` tests across `91` mirrored test files).
- 🤖 **AI Agent Ready**: Includes a bundled [`SKILL.md`](SKILL.md) skill guide for any AI coding assistant (Cursor, Antigravity, Claude Code, Copilot) to implement components or migrate existing codebases using the unified `Expressive*` API.

---

## Getting Started

Add `expressive_kit` and `hugeicons` to your `pubspec.yaml`:

```yaml
dependencies:
  expressive_kit: ^2.1.3
  hugeicons: ^4.4.0
```

Import it in your Dart code:

```dart
import 'package:expressive_kit/expressive_kit.dart';
import 'package:hugeicons/hugeicons.dart';
```

### Quick Theme Setup

Initialize your application with the expressive theme generator:

```dart
MaterialApp(
  title: 'My Expressive App',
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
```

### Adaptive Design System (`ExpressiveDesignSystem`)

Every `Expressive*` component uses `ExpressiveDesignSystem.auto` by default, resolving to Fluent 2 on Windows and Material 3 Expressive elsewhere. You can override the design system for a subtree with `ExpressiveDesignSystemScope` or per widget via `designSystem`:

```dart
ExpressiveDesignSystemScope(
  designSystem: ExpressiveDesignSystem.fluent,
  child: Column(
    children: [
      ExpressiveButton(label: 'Follows Scope', onPressed: () {}),
      ExpressiveButton(
        label: 'Force Material',
        designSystem: ExpressiveDesignSystem.material,
        onPressed: () {},
      ),
    ],
  ),
);
```

### 🤖 AI Agent Skill & Migration Guide

This repository includes a dedicated [`SKILL.md`](SKILL.md) designed for AI coding assistants (such as **Antigravity**, **Cursor**, **Windsurf**, **Claude Code**, or **GitHub Copilot**).

You can prompt or point your agent to [`SKILL.md`](SKILL.md) to:
- Build new screens using authentic Material 3 Expressive components.
- Configure themes, dynamic color schemes, and bundled variable fonts.
- **Migrate existing apps**: Automatically replace legacy Flutter widgets (`ElevatedButton`, `Switch`, `CircularProgressIndicator`, `AppBar`, etc.) with `expressive_kit` equivalents using the included widget replacement matrix.

---

## Component Showcase

### 1. Controls Components

Interactive input widgets and action triggers crafted with physical feedback and customizable shapes.

| Material 3 Expressive | Microsoft Fluent 2 |
| :---: | :---: |
| ![Controls Material](screenshots/controls_material.gif) | ![Controls Fluent](screenshots/controls_fluent.gif) |

#### • ExpressiveButton
Versatile action buttons supporting `filled`, `tonal`, `outlined`, `elevated`, and `text` variants (plus named constructors `.filled()`, `.tonal()`, `.outlined()`, `.elevated()`, `.text()`), 5 `ExpressiveButtonSize` tiers (`extraSmall` to `extraLarge`), loading states, `trailingIcon`, and full-width expansion:

```dart
ExpressiveButton.filled(
  label: 'With Icon',
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedStar, size: 20),
  size: ExpressiveButtonSize.medium,
  onPressed: () {},
)

ExpressiveButton.tonal(
  label: 'Loading State',
  isLoading: true,
  onPressed: () {},
)
```

#### • ExpressiveSplitButton
Seamless primary action combined with an expandable secondary dropdown:

```dart
ExpressiveSplitButton(
  label: 'Save File',
  leadingIcon: const HugeIcon(icon: HugeIcons.strokeRoundedFloppyDisk, size: 20),
  variant: ExpressiveButtonVariant.filled,
  onPressed: () => print('Primary save tapped'),
  onTrailingPressed: () => print('Open secondary dropdown menu'),
)
```

#### • ExpressiveButtonGroup (Segmented Picker)
Segmented button group with a sliding pill indicator animated with spring physics:

```dart
ExpressiveButtonGroup<String>(
  selectedValue: 'Daily',
  onSelected: (value) => print('Selected: $value'),
  items: const [
    ExpressiveButtonGroupItem(
      value: 'Daily',
      label: 'Daily',
      icon: HugeIcon(icon: HugeIcons.strokeRoundedCalendar01, size: 18),
    ),
    ExpressiveButtonGroupItem(
      value: 'Weekly',
      label: 'Weekly',
      icon: HugeIcon(icon: HugeIcons.strokeRoundedCalendar02, size: 18),
    ),
    ExpressiveButtonGroupItem(
      value: 'Monthly',
      label: 'Monthly',
      icon: HugeIcon(icon: HugeIcons.strokeRoundedCalendar03, size: 18),
    ),
  ],
)
```

#### • ExpressiveIconButton
Expressive icon buttons available in three distinctive geometry styles: `circle`, `squircle`, and `roundedRectangle`, featuring optional badge text and notification dots:

```dart
ExpressiveIconButton.circle(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedFavourite),
  variant: ExpressiveIconButtonVariant.filled,
  onPressed: () {},
)

ExpressiveIconButton.squircle(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedCamera01),
  variant: ExpressiveIconButtonVariant.tonal,
  onPressed: () {},
)

ExpressiveIconButton.circle(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedMail01),
  badgeText: '9+',
  onPressed: () {},
)
```

#### • ExpressiveSwitch
Capsule-track toggle switch displaying animated check and cross icons in the sliding thumb:

```dart
ExpressiveSwitch(
  value: isEnabled,
  onChanged: (val) => setState(() => isEnabled = val),
)
```

#### • ExpressiveRadioButton
Adaptive radio button supporting `toggleable` deselection, `label`, `subtitle`, `isError`, and custom colors:

```dart
ExpressiveRadioButton<String>(
  value: 'standard',
  groupValue: selectedMode,
  label: 'Standard Delivery',
  subtitle: '2-3 business days',
  toggleable: true,
  onChanged: (val) => setState(() => selectedMode = val),
)
```

#### • ExpressiveSlider
Continuous and discrete sliders featuring thick capsule tracks, animated spring thumb, `onChangeStart`/`onChangeEnd` callbacks, and automatic `-`/`+` stepper buttons (shown when `divisions` is provided, with optional custom `step`):

```dart
ExpressiveSlider(
  value: sliderValue,
  min: 0,
  max: 100,
  divisions: 20,
  step: 5,
  title: 'Sound Volume',
  subtitle: 'Media and notifications',
  onChangeStart: (val) => print('Started at $val'),
  onChanged: (val) => setState(() => sliderValue = val),
  onChangeEnd: (val) => print('Ended at $val'),
)
```

#### • ExpressiveTextFormField
Configurable Material 3 Expressive form input (`FormField<String>`) supporting `filled`, `outlined`, and `tonal` variants, rounded-corner focus morphing, `Form` validation, and built-in `HugeIcons` clear/password-toggle actions:

```dart
ExpressiveTextFormField.filled(
  labelText: 'Email address',
  hintText: 'alex@expressive.dev',
  showClearButton: true,
  prefixIcon: const HugeIcon(icon: HugeIcons.strokeRoundedMail01),
  validator: (value) =>
      (value == null || !value.contains('@')) ? 'Invalid email' : null,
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

#### • ExpressiveDropdownButton
Expressive `ExpressiveCardGroup` + `ExpressiveListTile` + `ExpressiveBadge` trigger that opens a 28dp rounded `showModalBottomSheet` selector:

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

---

### 2. Content & Layout Components

Structured data containers, media carousels, and settings groups inspired by Google Pixel OS and Fluent 2 design.

| Material 3 Expressive | Microsoft Fluent 2 |
| :---: | :---: |
| ![Content Material](screenshots/content_material.gif) | ![Content Fluent](screenshots/content_fluent.gif) |

#### • ExpressiveSearchBar
Pill-shaped 28dp radius search container with embedded leading icon, customizable trailing actions, and read-only support:

```dart
ExpressiveSearchBar(
  hintText: 'Search components, colors, or settings...',
  trailing: ExpressiveIconButton.circle(
    icon: const HugeIcon(icon: HugeIcons.strokeRoundedMic01, size: 20),
    onPressed: () {},
  ),
  onSubmitted: (query) => print('Search: $query'),
)
```

#### • ExpressiveCarousel
Smooth horizontal multi-browse carousel with 24dp adaptive corners and spring physics:

```dart
ExpressiveCarousel(
  height: 160,
  itemExtent: 220,
  items: [
    ExpressiveCarouselItem(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1E88E5), Color(0xFF42A5F5)],
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        padding: const EdgeInsets.all(16),
        child: const Text('Expressive Card Item'),
      ),
    ),
  ],
)
```

#### • ExpressiveCardGroup & ExpressiveListTile
Pixel Settings-style grouped cards with vibrant circular badges, split dividers, and secondary action toggles:

```dart
ExpressiveCardGroup(
  title: 'Connectivity Preferences',
  children: [
    ExpressiveListTile(
      leading: const ExpressiveBadge(
        icon: HugeIcon(
          icon: HugeIcons.strokeRoundedWifi01,
          color: Colors.white,
          size: 20,
        ),
        backgroundColor: Color(0xFF1E88E5),
      ),
      title: const Text('Internet & network'),
      subtitle: const Text('Home Wi-Fi 5GHz connected'),
      trailing: const HugeIcon(icon: HugeIcons.strokeRoundedArrowRight01, size: 20),
      onTap: () {},
    ),
    ExpressiveListTile(
      leading: const ExpressiveBadge(
        icon: HugeIcon(
          icon: HugeIcons.strokeRoundedMoon02,
          color: Colors.white,
          size: 20,
        ),
        backgroundColor: Color(0xFFEF6C00),
      ),
      title: const Text('Dark theme'),
      subtitle: const Text('Toggle appearance'),
      showSplitDivider: true,
      secondaryTrailing: ExpressiveSwitch(
        value: isDark,
        onChanged: (val) => toggleTheme(),
      ),
    ),
  ],
)
```

#### • ExpressiveListTile.modal
Settings row that automatically opens a 28dp rounded `showExpressiveModalBottomSheet` on tap, with an automatic trailing chevron (`showChevron: true`) combinable with custom `trailing` widgets:

```dart
ExpressiveListTile.modal(
  leading: const ExpressiveBadge(
    icon: HugeIcon(icon: HugeIcons.strokeRoundedCalendar01, color: Colors.white),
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
    ListTile(
      title: const Text('Every hour'),
      onTap: () => Navigator.pop(modalContext),
    ),
  ],
)
```

#### • showExpressiveModalBottomSheet
Direct helper for 28dp rounded Material 3 Expressive bottom sheets supporting either `itemsBuilder` or a custom `builder`:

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

#### • ExpressiveAlertDialog & showExpressiveAlertDialog
28dp rounded Material 3 Expressive alert dialog with responsive width (`maxWidth` for mobile/web/desktop), optional `ExpressiveBadge` icon, destructive mode, loading state, and `ExpressiveButton` actions:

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

#### • ExpressiveDatePicker
Calendar and period pickers supporting single day, single month, month range, single year, and 12-year range selection across mobile, web, and desktop:

```dart
final day = await ExpressiveDatePicker.showDayPicker(context: context);
final month = await ExpressiveDatePicker.showMonthPicker(context: context);
final monthRange = await ExpressiveDatePicker.showMonthRangePicker(context: context);
final year = await ExpressiveDatePicker.showYearPicker(context: context);
final yearRange = await ExpressiveDatePicker.showYearRangePicker(context: context);
```

#### • ExpressiveSnackBar & showExpressiveSnackBar
20dp floating snack bars with 5 semantic tonal variants (`neutral`, `info`, `success`, `warning`, `error`), `HugeIcons` leading icons, optional action/close button, and responsive width:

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

#### • ExpressiveCard
Elevated standalone surface with 24dp rounded corners, smooth hover effects, and tactile touch feedback:

```dart
ExpressiveCard(
  onTap: () => print('Card pressed'),
  child: Row(
    children: [
      const ExpressiveBadge(
        icon: HugeIcon(icon: HugeIcons.strokeRoundedStar, color: Colors.black87),
        backgroundColor: Colors.amber,
      ),
      const SizedBox(width: 16),
      const Text('Expressive Experience'),
    ],
  ),
)
```

---

### 3. Progress & Motion Components

Fluid sinusoidal wave loaders and authentic spring physics curves.

| Material 3 Expressive | Microsoft Fluent 2 |
| :---: | :---: |
| ![Progress Material](screenshots/progress_material.gif) | ![Progress Fluent](screenshots/progress_fluent.gif) |

#### • ExpressiveLinearProgressIndicator
Sinusoidal wavy progress indicator supporting determinate progress (smoothly animating value changes with `ExpressiveMotion.durationMedium` and `ExpressiveMotion.springGentle`) with end gap or continuous indeterminate waves:

```dart
// Determinate with percentage
ExpressiveLinearProgressIndicator(
  value: 0.65,
)

// Indeterminate moving wave
const ExpressiveLinearProgressIndicator()
```

#### • ExpressiveCircularProgressIndicator
Circular loader rendering geometric wave contours around its perimeter with smooth determinate value transitions (`ExpressiveMotion.durationMedium`, `ExpressiveMotion.springGentle`) and continuous phase shifting in indeterminate mode:

```dart
// Determinate circular wave
ExpressiveCircularProgressIndicator(
  value: 0.75,
  size: 64,
)

// Indeterminate circular wave
const ExpressiveCircularProgressIndicator(
  size: 64,
)
```

#### • ExpressiveMotion
Physical tokens for spring transitions and tactile animations:

| Token | Description | Curve / Specification |
| :--- | :--- | :--- |
| `ExpressiveMotion.springBouncy` | Smooth overshoot with snappy settling | `Cubic(0.34, 1.35, 0.64, 1.0)` |
| `ExpressiveMotion.springGentle` | Gentle progressive damping without overshoot | `Cubic(0.2, 0.0, 0.0, 1.0)` |
| `ExpressiveMotion.emphasized` | Standard state transition & element morphing | `Curves.easeInOutCubicEmphasized` |

#### • ExpressivePressable
Spring tactile feedback wrapper that gracefully compresses and restores when tapped:

```dart
ExpressivePressable(
  onTap: () => print('Tactile press!'),
  child: Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.primaryContainer,
      borderRadius: BorderRadius.circular(16),
    ),
    child: const Text('Tap for physical spring feedback'),
  ),
)
```

---

### 4. Navigation & Floating Action Buttons

Navigation bars, adaptive top app bars, and animated expandable speed dials.

| Material 3 Expressive | Microsoft Fluent 2 |
| :---: | :---: |
| ![Navigation Material](screenshots/navigation_material.gif) | ![Navigation Fluent](screenshots/navigation_fluent.gif) |

#### • ExpressiveFab & ExpressiveExtendedFab
Floating action buttons available in three standard Material 3 Expressive sizes plus an extended variant:

```dart
// Small (44dp)
ExpressiveFab(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedAdd01),
  size: ExpressiveFabSize.small,
  onPressed: () {},
)

// Regular (56dp)
ExpressiveFab(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedEdit02),
  size: ExpressiveFabSize.regular,
  onPressed: () {},
)

// Large (80dp)
ExpressiveFab(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedPaintBrush01),
  size: ExpressiveFabSize.large,
  onPressed: () {},
)

// Extended with label
ExpressiveExtendedFab(
  icon: const HugeIcon(icon: HugeIcons.strokeRoundedTaskAdd01),
  label: 'New Task',
  onPressed: () {},
)
```

#### • ExpressiveFabMenu
Expandable speed dial floating menu with spring physics expansion and backdrop blur:

```dart
ExpressiveFabMenu(
  items: [
    ExpressiveFabMenuItem(
      icon: const HugeIcon(icon: HugeIcons.strokeRoundedShare01),
      label: 'Share',
      onTap: () => print('Share tapped'),
    ),
    ExpressiveFabMenuItem(
      icon: const HugeIcon(icon: HugeIcons.strokeRoundedBookmark02),
      label: 'Save',
      onTap: () => print('Save tapped'),
    ),
    ExpressiveFabMenuItem(
      icon: const HugeIcon(icon: HugeIcons.strokeRoundedAdd01),
      label: 'New item',
      onTap: () => print('New item tapped'),
    ),
  ],
)
```

#### • ExpressiveNavigationBar
Bottom navigation bar featuring smooth pill indicator transitions, animated icons, notification dots, and cross-platform safe area padding consistency:

```dart
ExpressiveNavigationBar(
  selectedIndex: currentIndex,
  onDestinationSelected: (index) => setState(() => currentIndex = index),
  destinations: const [
    ExpressiveNavigationDestination(
      icon: HugeIcon(icon: HugeIcons.strokeRoundedCursorPointer01),
      label: 'Controls',
    ),
    ExpressiveNavigationDestination(
      icon: HugeIcon(icon: HugeIcons.strokeRoundedGridTable),
      selectedIcon: HugeIcon(icon: HugeIcons.strokeRoundedDashboardSquare01),
      label: 'Content',
    ),
    ExpressiveNavigationDestination(
      icon: HugeIcon(icon: HugeIcons.strokeRoundedDashboardSpeed01),
      label: 'Progress',
    ),
    ExpressiveNavigationDestination(
      icon: HugeIcon(icon: HugeIcons.strokeRoundedNavigation03),
      label: 'Navigation',
      showBadgeDot: true,
    ),
  ],
)
```

#### • ExpressiveTopAppBar
Modern top bar supporting standard and large title display, action slots, and automatic adaptive pop buttons:

```dart
// Standard app bar
ExpressiveTopAppBar(
  title: const Text('Page Title'),
  actions: [
    ExpressiveIconButton.circle(
      icon: const HugeIcon(icon: HugeIcons.strokeRoundedNotification01),
      onPressed: () {},
    ),
  ],
)

// Large title app bar
ExpressiveTopAppBar.large(
  titleText: 'Large Heading',
  actions: [
    ExpressiveIconButton.circle(
      icon: const HugeIcon(icon: HugeIcons.strokeRoundedInformationCircle),
      onPressed: () {},
    ),
  ],
)
```

### 5. Typography & Variable Fonts

Curated variable fonts bundled locally with zero network requests, optical weight variations, and live global theme switching.

| Material 3 Expressive | Microsoft Fluent 2 |
| :---: | :---: |
| ![Typography Material](screenshots/fonts_material.gif) | ![Typography Fluent](screenshots/fonts_fluent.gif) |

#### • ExpressiveFonts
Easily apply bundled variable fonts to your themes or individual text styles:

```dart
// Apply to global theme
MaterialApp(
  theme: ExpressiveTheme.light(
    baseColor: const Color(0xFF1E88E5),
    fontFamily: ExpressiveFonts.googleSansFlex,
  ),
  home: const HomeScreen(),
);

// Apply to individual TextStyles
Text(
  'Expressive Heading',
  style: TextStyle(
    fontFamily: ExpressiveFonts.orbitron,
    fontWeight: FontWeight.bold,
  ),
);

// Inspect all available font families
final fontsMap = ExpressiveFonts.availableFonts;
```

| Family Constant | Typeface Name | Style Category |
| :--- | :--- | :--- |
| `ExpressiveFonts.googleSansFlex` | Google Sans Flex | Sans-Serif • Clean UI / Modern (Default) |
| `ExpressiveFonts.merriweather` | Merriweather | Serif • Editorial Reading |
| `ExpressiveFonts.montserrat` | Montserrat | Geometric Sans • Punchy Branding |
| `ExpressiveFonts.nunito` | Nunito | Rounded Sans • Friendly & Approachable |
| `ExpressiveFonts.openSans` | Open Sans | Humanist Sans • Neutral Mobile |
| `ExpressiveFonts.orbitron` | Orbitron | Display • Futuristic / Sci-Fi / Numbers |
| `ExpressiveFonts.playfairDisplay` | Playfair Display | High-Contrast Serif • Classical Elegance |
| `ExpressiveFonts.roboto` | Roboto | Neo-Grotesque Sans • Natural Reading |
| `ExpressiveFonts.sourceCodePro` | Source Code Pro | Monospace • Code & Terminals |

---

### 6. Colors & Localization

#### • ExpressiveColors
Standardized 19-color dynamic palette with key-based resolution and default color:

```dart
// Predefined default color
final defaultColor = ExpressiveColors.defaultColor; // Colors.teal

// Lookup color by key
final redColor = ExpressiveColors.fromKey('RED');
final colorKey = ExpressiveColors.toKey(Colors.teal); // 'TEAL'

// Access the complete palette
final allColors = ExpressiveColors.palette;
```

#### • Built-in Localization (`ExpressiveLocalizations`)
Provides localized labels for themes, colors, and languages across 6 locales: English (`en`), Spanish (`es`), Italian (`it`), German (`de`), French (`fr`), and Portuguese (`pt`).

```dart
// Convenient extension methods
final themeName = ThemeMode.system.localizedName(context);       // e.g. "Sistema" / "System"
final languageName = const Locale('it').localizedName(context);  // e.g. "Italiano" / "Italian"
final colorName = Colors.teal.localizedName(context);            // e.g. "Turquesa" / "Teal"
```

#### • ExpressiveLanguages
Standardized supported locales and language utilities:

```dart
// Default locale
final defaultLocale = ExpressiveLanguages.defaultLocale; // Locale('en', 'US')

// Predefined supported locales list ready for MaterialApp
final locales = ExpressiveLanguages.supportedLocales;
// [ Locale('en', 'US'), Locale('es', 'ES'), Locale('it', 'IT'), ... ]

// Resolve locale from code
final locale = ExpressiveLanguages.fromLanguageCode('es'); // Locale('es', 'ES')
```

#### • Theme Persistence (`ExpressiveTheme` / `ThemeHelper`)
Standardized serialization and deserialization for saving user theme selection to local storage (e.g. `SharedPreferences`, `Hive`):

```dart
// Serialize to store in local storage ('LIGHT', 'DARK', 'SYSTEM')
final key = ExpressiveTheme.toKey(ThemeMode.dark); // 'DARK'

// Direct extension getter
final themeKey = ThemeMode.system.key; // 'SYSTEM'

// Deserialize from stored string
final theme = ExpressiveTheme.fromKey(savedKey); // ThemeMode (fallback: defaultTheme)

// Compatibility helpers & ThemeHelper alias
final name = ThemeHelper.getThemeName(themeMode); // 'LIGHT' | 'DARK' | 'SYSTEM'
final loadedTheme = ThemeHelper.getThemeByName(storedKey, fallback: ThemeMode.light);
```

---

### 7. Cross-Cutting Models

Unified, immutable data models built with `Equatable` for sharing device and package metadata across your Flutter ecosystem:

#### • AppDeviceInfo
Captures cross-platform hardware and OS specifications (ID, platform, brand, model, OS version/build, CPU architecture/cores/processor, RAM capacities in MB, and device flags), omitting `null` fields in `toJson()` and supporting legacy keys in `fromJson()`:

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

// Serialization and copying
final json = deviceInfo.toJson();
final restored = AppDeviceInfo.fromJson(json);
final modified = deviceInfo.copyWith(isLowRamDevice: true);
```

#### • AppPackageInfo
Encapsulates runtime application package metadata with UTC ISO 8601 timestamps:

```dart
final packageInfo = AppPackageInfo(
  appName: 'My App',
  version: '2.1.3',
  buildNumber: '1',
  updateTime: DateTime.now(),
);

// Serialization and copying
final json = packageInfo.toJson(); // updateTime formatted as ISO 8601 UTC
final restored = AppPackageInfo.fromJson(json);
final modified = packageInfo.copyWith(version: '2.1.3');
```

---

### 8. Adaptive Charts & Data Visualization

Unified, interactive charts backed by immutable `Equatable` data models (`ExpressiveChartPoint`, `ExpressiveChartSeries`, `ExpressiveChartReferenceLine`, `ExpressiveChartRangeBand`, `ExpressiveChartRangePoint`, `ExpressiveChartAnnotation`, `ExpressiveChartSelection`). Every chart adapts automatically between **Material 3 Expressive** and **Microsoft Fluent 2**, supporting continuous mouse hover on Web/Desktop and instant press-and-hold scrubbing on touch screens (clearing automatically on release).

| Material 3 Expressive | Microsoft Fluent 2 |
| :---: | :---: |
| ![Charts Material](screenshots/charts_material.gif) | ![Charts Fluent](screenshots/charts_fluent.gif) |

#### • ExpressiveBarChart
Renders rounded capsule/stadium bars with a right-aligned Y-axis, optional goal `referenceLine`, and lifted M3 tooltip in **Material 3 Expressive**, or categorical rectangular bars with a left-aligned Y-axis, horizontal gridlines, top value labels, and `shadow8` accent callout in **Microsoft Fluent 2**:
```dart
ExpressiveBarChart(
  unit: 'km',
  points: const [
    ExpressiveChartPoint(label: 'L', value: 1.10, tooltipLabel: 'Lun, 7 dic'),
    ExpressiveChartPoint(label: 'M', value: 2.06, tooltipLabel: 'Mar, 8 dic'),
    ExpressiveChartPoint(
      label: 'D',
      value: 5.67,
      tooltipLabel: 'Dom, 13 dic',
      isHighlighted: true,
    ),
  ],
  referenceLine: const ExpressiveChartReferenceLine(value: 8.05, label: '8,05'),
  onSelectionChanged: (selection) {},
)
```

#### • ExpressiveLineChart
Supports 1..N overlapping `ExpressiveChartSeries` with a vertical scrubber across all visible series, uniform or stepped `ExpressiveChartRangeBand`s, vertical event `ExpressiveChartAnnotation`s (`isDashed` or solid), `ExpressiveChartReferenceLine`s, optional smooth cubic curves, and an interactive legend to toggle series visibility:

```dart
ExpressiveLineChart(
  series: const [
    ExpressiveChartSeries(
      id: 'legacy',
      name: 'From_Legacy_to_O365',
      points: [
        ExpressiveChartPoint(label: '03/03', value: 297),
        ExpressiveChartPoint(label: '03/04', value: 284),
      ],
    ),
    ExpressiveChartSeries(
      id: 'all',
      name: 'All',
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
```

#### • ExpressiveSegmentChart
Proportional breakdown bar rendering rounded pill segments with summary header, optional action button, and compact chips or content-hugging expanded progress list (`isExpanded: true`) in **Material 3 Expressive**, or a **Microsoft Fluent 2** `StackedBarChart` with hover/touch `shadow16` callouts and interactive legend focus isolation (dimmed segments and hollow square swatches):

```dart
ExpressiveSegmentChart(
  points: const [
    ExpressiveChartPoint(label: 'Food', value: 420, color: Color(0xFF2ED9C3)),
    ExpressiveChartPoint(label: 'Transport', value: 185, color: Color(0xFF1E88E5)),
  ],
  totalLabel: 'Total',
  unit: 'USD',
  isExpanded: false,
  onSelectionChanged: (selection) {},
  onActionPressed: (point, index) {},
)
```

---

## Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://github.com/Piero16301/expressive_kit/issues).

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
