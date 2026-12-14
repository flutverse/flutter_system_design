import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../features/views/Layout/platforms/androidLayout.dart';
import '../../features/views/Layout/platforms/iosLayout.dart';
import '../../features/views/Layout/platforms/windowsLayout.dart';
import '../../features/views/Layout/platforms/macLayout.dart';
import '../../features/views/Layout/platforms/linuxLayout.dart';
import '../../features/views/Layout/platforms/fuchsiaLayout.dart';
import '../../features/views/Layout/platforms/webLayout.dart';

enum AppPlatform { web, android, ios, windows, linux, macos, fuchsia, unknown }

/// =============================================================
/// PLATFORM DETECTOR
/// =============================================================
/// Detects the current Flutter platform.
///
/// Responsibilities:
/// 1. Detect current platform.
/// 2. Provide platform name.
/// 3. Provide platform boolean checks.
/// 4. Return the correct platform layout.
///
/// Root application selection is handled by MyApp.
/// =============================================================

class PlatformDetector {
  PlatformDetector._();

  /// Detect current platform.
  static AppPlatform get current {
    if (kIsWeb) return AppPlatform.web;

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return AppPlatform.android;

      case TargetPlatform.iOS:
        return AppPlatform.ios;

      case TargetPlatform.windows:
        return AppPlatform.windows;

      case TargetPlatform.linux:
        return AppPlatform.linux;

      case TargetPlatform.macOS:
        return AppPlatform.macos;

      case TargetPlatform.fuchsia:
        return AppPlatform.fuchsia;
    }
  }

  /// Platform name.
  static String get name => current.name;

  /// Platform checks.
  static bool get isWeb => current == AppPlatform.web;
  static bool get isAndroid => current == AppPlatform.android;
  static bool get isIOS => current == AppPlatform.ios;
  static bool get isWindows => current == AppPlatform.windows;
  static bool get isLinux => current == AppPlatform.linux;
  static bool get isMacOS => current == AppPlatform.macos;
  static bool get isFuchsia => current == AppPlatform.fuchsia;

  /// Return the appropriate platform layout.
  static Widget get home {
    switch (current) {
      case AppPlatform.web:
        return const WebLayout();

      case AppPlatform.android:
        return const AndroidLayout();

      case AppPlatform.ios:
        return const IOSLayout();

      case AppPlatform.windows:
        return const WindowsLayout();

      case AppPlatform.linux:
        return const LinuxLayout();

      case AppPlatform.macos:
        return const MacLayout();

      case AppPlatform.fuchsia:
        return const FuchsiaLayout();

      case AppPlatform.unknown:
        return const Scaffold(
          body: Center(child: Text('Unsupported platform')),
        );
    }
  }
}
