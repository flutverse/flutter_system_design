import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../features/views/Layout/androidLayout.dart';
import '../../features/views/Layout/iosLayout.dart';
import '../../features/views/Layout/windowsLayout.dart';
import '../../features/views/Layout/macLayout.dart';
import '../../features/views/Layout/linuxLayout.dart';
import '../../features/views/Layout/fuchsiaLayout.dart';
import '../../features/views/Layout/webLayout.dart';

enum AppPlatform {
  web,
  android,
  ios,
  windows,
  linux,
  macos,
  fuchsia,
  unknown,
}

class PlatformDetector {
  PlatformDetector._();

  /// Detects the platform where this Flutter application is running.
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

  static String get name => current.name;

  static bool get isWeb => current == AppPlatform.web;
  static bool get isAndroid => current == AppPlatform.android;
  static bool get isIOS => current == AppPlatform.ios;
  static bool get isWindows => current == AppPlatform.windows;
  static bool get isLinux => current == AppPlatform.linux;
  static bool get isMacOS => current == AppPlatform.macos;
  static bool get isFuchsia => current == AppPlatform.fuchsia;

  /// Returns the layout that matches the detected platform.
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
