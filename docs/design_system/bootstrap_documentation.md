# Bootstrap UI utilities

## Responsibility
`bootstrap.dart` contains reusable UI building blocks:
- Spacing constants and widget modifiers
- Typography helpers
- Buttons, alerts, badges, cards, and inputs
- Progress indicators, spinners, and modal dialogs

It depends on `theme.dart` for `BootColors`, `BootVariant`, and `BootSize`. It does **not** own breakpoints, orientation, page sizing, or theme mode state.

## Import

```dart
import 'package:your_app/core/design_system/bootstrap.dart';
import 'package:your_app/core/design_system/theme.dart';
```

Replace `your_app` with your package name. `bootstrap.dart` already imports `theme.dart` internally, but import the theme separately when using its public classes directly.

## Spacing

```dart
Column(
  children: [
    const SizedBox(height: 24),
    Container(
      padding: BootSpace.p3,
      child: const Text('Padded content'),
    ),
    BootSpace.gap3,
  ],
)
```

The spacing scale is `0, 4, 8, 16, 24, 48` logical pixels. Presets include `p0`–`p5`, horizontal/vertical padding, and `gap1`–`gap5`.

## Widget modifiers

```dart
Container(color: Colors.blue)
    .p(3)
    .px(4)
    .py(2)
    .m(t: 2, b: 3)
    .rounded
    .shadow;
```

Other modifiers include `.roundedPill` and `.dNone(true)`.

## Typography

```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    BootText.h1('Dashboard'),
    BootText.h3('Overview'),
    BootText.lead('A short introduction'),
    BootText.muted('Updated just now'),
  ],
)
```

String shortcuts are available (`'Dashboard'.h1`, `'Overview'.h3`, `'Note'.textMuted`). These helpers use fixed sizes; for text that must scale with accessibility settings, prefer the app's `Theme.of(context).textTheme`.

## Buttons

```dart
BootButton.primary('Save', onPressed: save),
BootButton.success('Confirm', onPressed: confirm).lg.pill,
BootButton.danger('Delete', onPressed: delete).sm.outline,
BootButton.primary('Saving', isLoading: true, onPressed: null),
```

Available variants include primary, secondary, success, danger, and warning. Modifiers include `sm`, `md`, `lg`, `outline`, `block`, and `pill`.

## Common components

```dart
BootAlert.success(
  'Your changes have been saved.',
  title: 'Success',
  dismissible: true,
);

const BootBadge('New');

BootCard(
  header: BootText.h5('Featured'),
  body: const Text('Card content'),
);

BootInput(
  label: 'Email',
  placeholder: 'name@example.com',
  keyboardType: TextInputType.emailAddress,
  onChanged: (value) {},
);
```

Also included: `BootProgress`, `BootSpinner`, and `BootModal`.

## Theme relationship
The components resolve colors from the active `ThemeData` where appropriate. Configure `MaterialApp` with `theme.dart` first. Avoid maintaining another color palette inside page widgets.

## Keep responsive layout separate
Do not add screen-width checks to `bootstrap.dart`. Import `responsive.dart` when a page needs breakpoints, orientation checks, responsive containers, or a 12-column grid.
