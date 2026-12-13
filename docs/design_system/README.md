# Flutter design system package

Copy `lib/core/design_system/` into your Flutter project's `lib/core/design_system/`.
Copy `docs/design_system/` into your project's documentation folder.

The three responsibilities are intentionally separate:

1. `theme.dart` — colors, Material themes, theme controller.
2. `bootstrap.dart` — reusable UI components and spacing; depends on theme.
3. `responsive.dart` — breakpoints, orientation, responsive layouts and grid.

See the three matching Markdown documents in `docs/design_system/`.


Important: Understand these three files
Your three design-system files should have three different responsibilities.
theme.dart

Controls appearance.

- Light theme
- Dark theme
- Color schemes
- Text themes
- Component themes
- Theme mode

bootstrap.dart

Provides reusable design components.

- Spacing
- Typography helpers
- Buttons
- Cards
- Input fields
- Containers

responsive.dart

Controls screen arrangement.

- Screen breakpoints
- Mobile / tablet / desktop
- Portrait / landscape
- Responsive grids
- Responsive page layouts
