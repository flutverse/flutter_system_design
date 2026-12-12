# Flutter Boot Theme (`flutter_boot_theme`)

A single-file, zero-dependency Bootstrap 5 UI & Light/Dark Material 3 theme engine for Flutter. It brings Bootstrap's familiar 12-column responsive grid, breakpoints, spacing utilities, typography, buttons, alerts, badges, cards, inputs, and modals into Flutter—paired with a live Light/Dark theme controller.

---

## Table of Contents

1. [Installation &amp; Setup](#1-installation--setup)
2. [Theme Setup &amp; Live Dark Mode](#2-theme-setup--live-dark-mode)
3. [Colors &amp; Theme Context Extensions](#3-colors--theme-context-extensions)
4. [Responsive Breakpoints](#4-responsive-breakpoints)
5. [12-Column Responsive Grid System](#5-12-column-responsive-grid-system)
6. [Typography (`BootText` &amp; String Extensions)](#6-typography-boottext--string-extensions)
7. [Spacing &amp; Widget Utilities](#7-spacing--widget-utilities)
8. [Buttons (`BootButton`)](#8-buttons-bootbutton)
9. [UI Components (`BootAlert`, `BootBadge`, `BootCard`, `BootInput`)](#9-ui-components)
10. [Feedback &amp; Overlays (`BootProgress`, `BootSpinner`, `BootModal`)](#10-feedback--overlays)

---

## 1. Installation & Setup

Add `flutter_boot_theme` to your `pubspec.yaml` (or drop `flutter_boot_theme.dart` directly into your `lib/` folder) and import it:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_boot_theme/flutter_boot_theme.dart';
```

---

## 2. Theme Setup & Live Dark Mode

Wrap your `MaterialApp` in a `ListenableBuilder` listening to the built-in `themeController` singleton so your entire app updates immediately when switching between Light/Dark mode or changing brand colors.

### App Entry Point Setup

```dart
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) {
        return MaterialApp(
          title: 'Flutter Boot Theme Demo',
          debugShowCheckedModeBanner: false,
          themeMode: themeController.themeMode,
          theme: themeController.lightTheme,
          darkTheme: themeController.darkTheme,
          home: const HomeScreen(),
        );
      },
    );
  }
}
```

### Toggling Theme & Customizing Brand Settings

Use the drop-in `ThemeToggleButton()` inside any `AppBar`, or control `themeController` programmatically:

```dart
// 1. Drop-in AppBar toggle icon
AppBar(
  title: const Text('Dashboard'),
  actions: const [
    ThemeToggleButton(),
  ],
)

// 2. Programmatic controls
themeController.toggleTheme();                        // Switches Light <-> Dark
themeController.setThemeMode(ThemeMode.dark);         // Forces Dark mode
themeController.setPrimaryColor(BootColors.indigo);   // Live-updates primary brand color
themeController.setBorderRadius(12.0);                // Live-updates global corner radius
```

### Static Theme Usage (Without `ThemeController`)

If you manage themes with Riverpod, Bloc, or Provider, use `BootTheme.light()` and `BootTheme.dark()` directly:

```dart
MaterialApp(
  theme: BootTheme.light(primary: BootColors.emerald, borderRadius: 10),
  darkTheme: BootTheme.dark(primary: BootColors.emerald, borderRadius: 10),
)
```

---

## 3. Colors & Theme Context Extensions

### `BootColors` Palette & Brand Presets

```dart
// Bootstrap 5 Semantic Colors
BootColors.primary    // #0D6EFD
BootColors.secondary  // #6C757D
BootColors.success    // #198754
BootColors.danger     // #DC3545
BootColors.warning    // #FFC107
BootColors.info       // #0DCAF0
BootColors.light      // #F8F9FA
BootColors.dark       // #212529

// Curated Brand Presets
BootColors.indigo
BootColors.teal
BootColors.emerald
BootColors.rose
BootColors.amber
BootColors.slate
BootColors.royalPurple

// Neutral Grayscale
BootColors.white
BootColors.gray100 // through BootColors.gray900
BootColors.black
```

### `BuildContext` Theme Shorthands

Access Material `ColorScheme`, `TextTheme`, brightness, and custom `AppBrandColors` directly on `context`:

```dart
Widget build(BuildContext context) {
  final isDark = context.isDarkMode;
  final primaryColor = context.colors.primary;
  final bodyStyle = context.text.bodyMedium;

  // Custom theme-adaptive semantic tokens (AppBrandColors)
  final successColor = context.brandColors.success;
  final cardBg = context.brandColors.cardBg;
  final border = context.brandColors.cardBorder;
  final muted = context.brandColors.mutedText;

  return Container(
    color: cardBg,
    child: Text('Dark Mode: $isDark', style: TextStyle(color: successColor)),
  );
}
```

---

## 4. Responsive Breakpoints

`flutter_boot_theme` implements standard Bootstrap 5 screen widths (`BootBreakpoints`):

| Tier              | Breakpoint    | Description                    |
| :---------------- | :------------ | :----------------------------- |
| **`xs`**  | `< 576px`   | Extra small (portrait phones)  |
| **`sm`**  | `>= 576px`  | Small (landscape phones)       |
| **`md`**  | `>= 768px`  | Medium (tablets)               |
| **`lg`**  | `>= 992px`  | Large (desktops)               |
| **`xl`**  | `>= 1200px` | Extra large (large desktops)   |
| **`xxl`** | `>= 1400px` | Extra extra large (widescreen) |

### Checking Screen Size (`context.screen`)

```dart
// Min-width checks (true at breakpoint and above)
if (context.screen.sm) { /* >= 576px */ }
if (context.screen.md) { /* >= 768px */ }
if (context.screen.lg) { /* >= 992px */ }

// Exact single-tier checks
if (context.screen.onlyXs) { /* < 576px only */ }
if (context.screen.onlyMd) { /* 768px - 991px only */ }

// Device convenience helpers
if (context.screen.isMobile)  { /* < 768px */ }
if (context.screen.isTablet)  { /* 768px - 991px */ }
if (context.screen.isDesktop) { /* >= 992px */ }

// Current tier name ('xs', 'sm', 'md', 'lg', 'xl', 'xxl')
String tier = context.screen.currentTier;
```

### Responsive Value Resolver (`context.responsive<T>()`)

Return different values (columns, padding, font sizes, widgets) per screen size:

```dart
int crossAxisCount = context.responsive<int>(
  xs: 1,
  sm: 2,
  md: 3,
  lg: 4,
);
```

---

## 5. 12-Column Responsive Grid System

Build responsive layouts using `BootContainer`, `BootRow`, and `BootCol` (1 to 12 spans).

```dart
SingleChildScrollView(
  child: BootContainer( // Use BootContainer.fluid(...) for 100% full-bleed width
    child: BootRow(
      gutter: 16.0,
      children: [
        // Full width (12 cols) on mobile, half (6 cols) on tablet, third (4 cols) on desktop
        BootCol(
          xs: 12,
          md: 6,
          lg: 4,
          child: BootCard(body: const Text('Column 1')),
        ),
        BootCol(
          xs: 12,
          md: 6,
          lg: 4,
          child: BootCard(body: const Text('Column 2')),
        ),
        BootCol(
          xs: 12,
          md: 12,
          lg: 4,
          child: BootCard(body: const Text('Column 3')),
        ),
      ],
    ),
  ),
)
```

---

## 6. Typography (`BootText` & String Extensions)

You can render Bootstrap-styled headings and text in **two ways**:

1. **Static methods on `BootText`** (supports optional `color` and `align` parameters).
2. **Concise `String` extensions** (`.h1` through `.h6`, `.lead`, `.textMuted`).

### Method 1: Using `BootText` Class (with Custom Color & Alignment)

```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    BootText.h1('Heading 1 (36px Bold)', color: BootColors.primary),
    BootText.h2('Heading 2 (30px Bold)'),
    BootText.h3('Heading 3 (26px SemiBold)'),
    BootText.h4('Heading 4 (22px SemiBold)', align: TextAlign.center),
    BootText.h5('Heading 5 (18px SemiBold)'),
    BootText.h6('Heading 6 (16px SemiBold)'),
    BootText.lead('Lead paragraph (19px Light) for introductions.'),
    BootText.muted('Muted helper text (14px Gray)', fontSize: 13),
  ],
)
```

### Method 2: Using `String` Extensions (Quick Shorthand)

```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    'Heading 1'.h1,
    'Heading 2'.h2,
    'Heading 3'.h3,
    'Heading 4'.h4,
    'Heading 5'.h5,
    'Heading 6'.h6,
    'This is a lead subtitle paragraph.'.lead,
    'Last updated 5 mins ago'.textMuted,
  ],
)
```

---

## 7. Spacing & Widget Utilities

`BootSpace` provides a 0–5 spacing scale (`0px`, `4px`, `8px`, `16px`, `24px`, `48px`).

### `BootSpace` Presets & Gaps

```dart
Column(
  children: [
    const Text('First item'),
    BootSpace.gap2, // SizedBox(width: 8, height: 8)
    const Text('Second item'),
    BootSpace.gap4, // SizedBox(width: 24, height: 24)
    Padding(
      padding: BootSpace.p3, // EdgeInsets.all(16)
      child: const Text('Padded box'),
    ),
  ],
)
```

### Chainable `Widget` Extension Modifiers

Apply padding, margin, rounded corners, shadows, or conditional visibility directly to any widget:

```dart
const Text('Styled Box')
    .p(3)                          // Padding all sides: 16px (scale 3)
    .px(4)                         // Horizontal padding: 24px (scale 4)
    .py(2)                         // Vertical padding: 8px (scale 2)
    .m(t: 2, b: 3, s: 1, e: 1)     // Directional margins (top, bottom, start, end)
    .rounded                       // BorderRadius.circular(8)
    .shadow                        // Subtle drop shadow
    .dNone(false);                 // Pass `true` to hide (SizedBox.shrink)

// Pill-shaped clipping
Image.network('https://example.com/avatar.png').roundedPill;
```

---

## 8. Buttons (`BootButton`)

Create semantic buttons using named constructors (`.primary`, `.secondary`, `.success`, `.danger`, `.warning`) or `BootButton(variant: BootVariant.info, ...)` and chain modifiers like `.sm`, `.lg`, `.outline`, `.block`, and `.pill`.

```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    // Standard semantic buttons
    BootButton.primary('Save Changes', onPressed: () {}),
    BootButton.secondary('Cancel', onPressed: () {}),
    BootButton.success('Confirm', onPressed: () {}, icon: Icons.check),
    BootButton.danger('Delete Account', onPressed: () {}),
    BootButton.warning('Proceed with Caution', onPressed: () {}),

    // Chainable modifiers (.sm, .lg, .outline, .pill, .block)
    BootButton.primary('Large Pill Button', onPressed: () {}).lg.pill,
    BootButton.danger('Small Outline', onPressed: () {}).sm.outline,
    BootButton.success('Full-Width Block Button', onPressed: () {}).block,

    // Loading state (automatically disables onPressed and shows spinner)
    BootButton.primary(
      'Submitting...',
      isLoading: true,
      onPressed: () {},
    ),
  ],
)
```

---

## 9. UI Components

### `BootAlert`

Theme-aware alert banners with optional titles, icons, and dismiss buttons:

```dart
BootAlert.success(
  'Your profile settings have been saved.',
  title: 'Success!',
  dismissible: true,
)

BootAlert.danger('Invalid email or password.', title: 'Login Failed')
BootAlert.warning('Your subscription expires in 3 days.')
BootAlert.info('A new software update is available.')

// Custom variant
const BootAlert(
  message: 'Custom primary alert banner.',
  variant: BootVariant.primary,
  icon: Icons.campaign,
)
```

### `BootBadge`

Compact status labels and pill counters:

```dart
Row(
  children: const [
    BootBadge('New'),
    BootSpace.gap2,
    BootBadge('Active', variant: BootVariant.success),
    BootSpace.gap2,
    BootBadge.pill('99+', variant: BootVariant.danger),
  ],
)
```

### `BootCard`

Structured card container with optional header, full-bleed image, body, footer, and shadow:

```dart
BootCard(
  shadow: true,
  header: 'Featured Article'.h5,
  image: Image.network('https://picsum.photos/600/200', fit: BoxFit.cover),
  body: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      'Card Title'.h4,
      BootSpace.gap2,
      'Quick example text to build on the card title.'.textMuted,
    ],
  ),
  footer: Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      BootButton.primary('Read More', onPressed: () {}).sm,
    ],
  ),
)
```

### `BootInput`

Clean, theme-aware text fields with labels, helper text, error states, and size presets (`BootSize.sm`, `BootSize.md`, `BootSize.lg`):

```dart
BootInput(
  label: 'Email Address',
  placeholder: 'name@example.com',
  helperText: 'We will never share your email.',
  prefixIcon: const Icon(Icons.email_outlined),
  keyboardType: TextInputType.emailAddress,
  size: BootSize.md,
  onChanged: (value) => print(value),
)

BootInput(
  label: 'Password',
  placeholder: 'Enter password',
  obscureText: true,
  errorText: 'Password must be at least 8 characters',
  suffixIcon: const Icon(Icons.visibility_off),
)
```

---

## 10. Feedback & Overlays

### `BootProgress`

Linear progress bar supporting `0.0` to `1.0` values, semantic variants, and optional percentage labels:

```dart
const BootProgress(
  value: 0.72,
  variant: BootVariant.success,
  height: 20,
  showLabel: true,
)
```

### `BootSpinner`

Loading indicators in `sm`, `md`, or `lg` sizes:

```dart
const BootSpinner(
  variant: BootVariant.primary,
  size: BootSize.md,
)
```

### `BootModal`

Responsive dialog modal with automatic header divider, close button, and action bar:

```dart
BootButton.primary(
  'Open Modal',
  onPressed: () {
    BootModal.show(
      context: context,
      title: 'Confirm Action',
      body: const Text('Are you sure you want to deploy these changes?'),
      actions: [
        BootButton.secondary(
          'Cancel',
          onPressed: () => Navigator.of(context).pop(),
        ).sm,
        BootButton.primary(
          'Confirm',
          onPressed: () {
            // Perform action
            Navigator.of(context).pop();
          },
        ).sm,
      ],
    );
  },
)
```
