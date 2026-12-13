# Flutter Named Routing — User Documentation

This routing setup keeps all named route strings and page mappings in one file.
It is suitable for a Flutter MVC-style project where each screen has its own
view and (optionally) controller.

## 1. Suggested project structure

```text
lib/
├── main.dart
├── routing.dart
└── views/
    ├── home/
    │   └── responsive_home.dart
    ├── notification/
    │   └── notification_view.dart
    ├── profile/
    │   └── profile_view.dart
    ├── settings/
    │   └── settings_view.dart
    ├── about/
    │   └── about_view.dart
    ├── contact/
    │   └── contact_view.dart
    ├── terms/
    │   └── terms_conditions_view.dart
    ├── privacy/
    │   └── privacy_policy_view.dart
    ├── help/
    │   └── help_view.dart
    └── not_found/
        └── not_found_view.dart
```

Change the import paths in `routing.dart` to match your real folders and files.
The sample page classes must exist and have the same names, or you should rename
the imports and constructors to match your own classes.

## 2. Connect routing in main.dart

```dart
import 'package:flutter/material.dart';
import 'routing.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.ResponsiveHome,
      routes: AppRouting.routes,
      onUnknownRoute: AppRouting.onUnknownRoute,
    );
  }
}
```

If you already configure `theme`, `darkTheme`, and `themeMode` in
`MaterialApp`, keep those properties and add the routing properties above.
Do not create a second `MaterialApp`.

## 3. Navigate between pages

Use the route constants anywhere in the app:

```dart
// Open notifications.
Navigator.pushNamed(context, AppRoutes.notification);

// Open profile.
Navigator.pushNamed(context, AppRoutes.profile);

// Open settings.
Navigator.pushNamed(context, AppRoutes.settings);

// Return to the first page.
Navigator.popUntil(
  context,
  (route) => route.isFirst,
);
```

## 4. Replace the placeholder package name

The sample imports use:

```dart
import 'package:your_app/...';
```

Replace `your_app` with the `name` value in your project's `pubspec.yaml`, or
use relative imports if that is your project's convention.

## 5. Routes included

| Constant | Route path |
|---|---|
| `AppRoutes.ResponsiveHome` | `/` |
| `AppRoutes.notification` | `/notification` |
| `AppRoutes.profile` | `/profile` |
| `AppRoutes.settings` | `/settings` |
| `AppRoutes.about` | `/about` |
| `AppRoutes.contact` | `/contact` |
| `AppRoutes.termsConditions` | `/terms-conditions` |
| `AppRoutes.privacyPolicy` | `/privacy-policy` |
| `AppRoutes.help` | `/help` |

## 6. Add another route

1. Create the new page view.
2. Import it in `routing.dart`.
3. Add a route constant to `AppRoutes`.
4. Add its `WidgetBuilder` to `AppRouting.routes`.

For example:

```dart
// In AppRoutes:
static const String search = '/search';

// In AppRouting.routes:
AppRoutes.search: (context) => const SearchView(),
```

## 7. Notes

- `AppRoutes` is the single source of truth for route names.
- `AppRouting.routes` maps route paths to page widgets.
- `onUnknownRoute` displays your fallback page for an unknown named route.
- This is Flutter's built-in named-routing API. For complex deep-linking or
  nested navigation, consider a dedicated router such as go_router.
