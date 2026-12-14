# Platform Layout Guide

This `lib` folder keeps each platform layout independent. There is no shared adaptive-platform shell.

## Platform entry flow

`main.dart` -> `PlatformDetector` -> platform layout selected by the `/` route. iOS starts with `CupertinoApp` and `IOSLayout`; Android, Windows, macOS, Linux, Web and Fuchsia use `MaterialApp` and their own layout class.

## Independent layout files

- `features/views/Layout/platforms/androidLayout.dart` — Material mobile layout; bottom navigation on phone and rail on tablet.
- `features/views/Layout/platforms/iosLayout.dart` — Cupertino navigation bar, Cupertino tab bar on iPhone, page sidebar on iPad, Cupertino chat.
- `features/views/Layout/platforms/windowsLayout.dart` — collapsible desktop sidebar and compact top navigation.
- `features/views/Layout/platforms/macLayout.dart` — macOS-oriented desktop shell and collapsible sidebar.
- `features/views/Layout/platforms/linuxLayout.dart` — independent Linux desktop shell.
- `features/views/Layout/platforms/webLayout.dart` — horizontal top navigation plus responsive sidebar.
- `features/views/Layout/platforms/fuchsiaLayout.dart` — Material responsive rail layout.

## Navigation and content

`navigations/navigationCatalog.dart` is the single list of the five tabs and all eight page destinations: Profile, Notifications, Settings, About, Contact, Help, Privacy Policy and Terms & Conditions. Material controls are in `materialNavigation.dart`; iOS-native controls are in `cupertinoNavigation.dart`. The page widgets remain in `pages/`, and tab widgets remain in `tabs/`.

## Theme

The global `themeController` from `tools/design_system/theme.dart` drives Material light/dark themes and the iOS Cupertino brightness. The Settings page allows System, Light and Dark selection and a reset to System.

## Chat

The chat drawer/modal is a local UI demonstration. It does not send messages to a server or AI service until a backend is connected.

## Customize safely

Edit the individual platform file to change that platform's layout. Edit `navigationCatalog.dart` to add/remove a tab or page destination. Put reusable business logic in controllers/services rather than platform layout widgets.
