# Theme system

## Responsibility
`theme.dart` owns the application's visual tokens and Material theme:
- Light and dark `ThemeData`
- `BootColors`, `BootVariant`, and `BootSize`
- Adaptive semantic colors through `AppBrandColors`
- `ThemeController` for runtime theme changes
- `ThemeToggleButton` and `BuildContext` theme helpers

It does **not** own spacing widgets, responsive breakpoints, page layout, or navigation.

## Install
Keep the three Dart files together:

```text
lib/
  core/
    design_system/
      theme.dart
      bootstrap.dart
      responsive.dart
```

Import the theme:

```dart
import 'package:flutter/material.dart';
import 'package:your_app/core/design_system/theme.dart';
```

Replace `your_app` with the package name from `pubspec.yaml`.

## Configure `MaterialApp` with runtime theme switching

```dart
import 'package:flutter/material.dart';
import 'package:your_app/core/design_system/theme.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: themeController.lightTheme,
          darkTheme: themeController.darkTheme,
          themeMode: themeController.themeMode,
          home: const HomePage(),
        );
      },
    );
  }
}
```

`ListenableBuilder` is important: it rebuilds `MaterialApp` when `themeController` changes.

## Set the theme mode

```dart
themeController.setThemeMode(ThemeMode.system);
themeController.setThemeMode(ThemeMode.light);
themeController.setThemeMode(ThemeMode.dark);
themeController.toggleTheme();
```

The controller starts in `ThemeMode.system`. `toggleTheme()` switches between explicit light and dark modes.

Add the ready-made toggle to an app bar:

```dart
AppBar(
  title: const Text('Home'),
  actions: const [ThemeToggleButton()],
)
```

## Customize theme tokens

```dart
themeController.setPrimaryColor(BootColors.teal);
themeController.setBorderRadius(12);
```

For a fixed theme without the controller:

```dart
MaterialApp(
  theme: AppTheme.light,
  darkTheme: AppTheme.dark,
  themeMode: ThemeMode.system,
)
```

`AppTheme.light` and `AppTheme.dark` are compatibility shortcuts that delegate to the same `BootTheme` builder. There is only one theme-building implementation.

## Read theme values inside widgets

```dart
final isDark = context.isDarkMode;
final primary = context.colors.primary;
final bodyStyle = context.text.bodyMedium;
final semanticColors = context.brandColors;
```

Use `Theme.of(context)` and `ColorScheme` for ordinary Material colors. Use `context.brandColors` for app-specific semantic colors such as success, warning, danger, card border, and muted text.

## Important
Do not hard-code separate light/dark colors in every page. Prefer `Theme.of(context).colorScheme` or the `AppBrandColors` extension so widgets follow the active theme.
