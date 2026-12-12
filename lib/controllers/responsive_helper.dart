//responsive_helper
import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
enum ScreenSize { small, medium, large }

enum AppPlatform { web, android, ios, windows, macos, linux, fuchsia }

class Breakpoints {
  Breakpoints._();

  static const double small = 800;
  static const double medium = 1100;
}

class ResponsiveHelper {
  const ResponsiveHelper(this.context);

  final BuildContext context;

  Size get size => MediaQuery.sizeOf(context);
  double get width => size.width;
  double get height => size.height;
  bool get isPortrait => height >= width;
  bool get isLandscape => width > height;
  bool get isWeb => kIsWeb;

  ScreenSize get screenSize {
    if (width < Breakpoints.small) return ScreenSize.small;
    if (width < Breakpoints.medium) return ScreenSize.medium;
    return ScreenSize.large;
  }

  bool get isSmall => screenSize == ScreenSize.small;
  bool get isMedium => screenSize == ScreenSize.medium;
  bool get isLarge => screenSize == ScreenSize.large;

  AppPlatform get platform {
    if (kIsWeb) return AppPlatform.web;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => AppPlatform.android,
      TargetPlatform.iOS => AppPlatform.ios,
      TargetPlatform.windows => AppPlatform.windows,
      TargetPlatform.macOS => AppPlatform.macos,
      TargetPlatform.linux => AppPlatform.linux,
      TargetPlatform.fuchsia => AppPlatform.fuchsia,
    };
  }

  bool get isMobilePlatform =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  bool get isDesktopPlatform =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.linux);

  int get gridColumns => isSmall
      ? 1
      : isMedium
      ? 2
      : 3;
  double get pagePadding => isSmall
      ? 16
      : isMedium
      ? 24
      : 32;
  double get maxContentWidth => 1200;

  T value<T>({required T small, T? medium, required T large}) {
    if (isLarge) return large;
    if (isMedium) return medium ?? small;
    return small;
  }
}
