# Responsive layout system

## Responsibility
`responsive.dart` is the only file responsible for screen geometry and responsive page composition:
- Available viewport width and height
- Bootstrap-style breakpoints
- Mobile / tablet / desktop width categories
- Portrait / landscape orientation
- Responsive value selection
- Centered containers and a 12-column wrapping grid
- A responsive page scaffold and width-based layout switcher

It does **not** detect the operating system. Android, iOS, Windows, and Web are platform concerns, while responsive layout should be based on the available window size. For example, a browser on a phone is still Web, but its page can use the mobile layout.

## Import

```dart
import 'package:your_app/core/design_system/responsive.dart';
```

## Read screen size and orientation

```dart
final screen = context.screen;

if (screen.isPortrait) {
  // Portrait composition
} else {
  // Landscape composition
}

if (screen.isMobile) {
  // Width below 768 logical pixels
} else if (screen.isTablet) {
  // 768–991 logical pixels
} else {
  // 992 logical pixels and wider
}

debugPrint('Width: ${screen.width}');
debugPrint('Height: ${screen.height}');
debugPrint('Breakpoint: ${screen.currentTier}');
```

These categories are based on the app window's available logical-pixel width, not the device marketing name. A narrow desktop window can therefore use the mobile layout.

## Breakpoints

| Tier | Minimum width |
|---|---:|
| `xs` | 0 |
| `sm` | 576 |
| `md` | 768 |
| `lg` | 992 |
| `xl` | 1200 |
| `xxl` | 1400 |

`screen.md` means the width is at least 768. `screen.onlyMd` means the width is between 768 and 991.

## Select responsive values

```dart
final columns = context.responsive<int>(
  xs: 1,
  sm: 2,
  md: 3,
  lg: 4,
  xl: 5,
);
```

The largest matching breakpoint is selected. If a tier is omitted, the resolver falls back to `xs`.

## One page, three width-based layouts

```dart
Scaffold(
  body: BootResponsiveLayout(
    mobile: (context) => const MobileContent(),
    tablet: (context) => const TabletContent(),
    desktop: (context) => const DesktopContent(),
  ),
)
```

All three widgets are still part of one route/page. The builder selects the content structure based on available width.

## Handle orientation inside the same page

```dart
Builder(
  builder: (context) {
    final screen = context.screen;

    return screen.isPortrait
        ? const PortraitContent()
        : const LandscapeContent();
  },
)
```

You can combine width and orientation checks when a tablet or phone needs a different composition in landscape.

## Responsive page scaffold

```dart
BootResponsivePage(
  appBar: AppBar(title: const Text('Responsive page')),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Content', style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 16),
      const Text('This content stays centered and width-constrained.'),
    ],
  ),
)
```

`BootResponsivePage` adds `SafeArea`, scrolling, responsive page padding, and a centered maximum content width.

## 12-column grid

```dart
BootContainer(
  child: BootRow(
    gutter: 16,
    children: [
      BootCol(
        xs: 12,
        md: 6,
        lg: 4,
        child: const Card(child: Text('First')),
      ),
      BootCol(
        xs: 12,
        md: 6,
        lg: 4,
        child: const Card(child: Text('Second')),
      ),
      BootCol(
        xs: 12,
        md: 12,
        lg: 4,
        child: const Card(child: Text('Third')),
      ),
    ],
  ),
)
```

`BootCol` spans 1–12 grid units. `xs: 12` makes the item full width on narrow screens; `md: 6` makes it half width from the medium breakpoint; `lg: 4` makes it one-third width on large screens.

Use `BootContainer.fluid` when the content should use the full available width.

## Avoid duplicated logic
Use `responsive.dart` for width/orientation decisions only. Do not copy breakpoint constants into pages, `bootstrap.dart`, or `theme.dart`. Use `theme.dart` for colors and typography, `bootstrap.dart` for reusable UI components, and `responsive.dart` for page layout decisions.
