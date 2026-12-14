import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:window_manager/window_manager.dart';

/// Controls the minimum and initial size of the desktop application window.
///
/// This service is intended for Windows desktop applications.
class DesktopSizeService {
  DesktopSizeService._();

  // Minimum allowed window size.
  static const Size minimumSize = Size(1100, 700);

  // Initial window size.
  static const Size initialSize = Size(1200, 800);

  /// Initializes desktop window settings.
  static Future<void> initialize() async {
    // Do not apply desktop settings to Web or mobile.
    final isDesktop =
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux ||
        defaultTargetPlatform == TargetPlatform.macOS;

    if (kIsWeb || !isDesktop) {
      return;
    }

    final window = WindowManager.instance.getCurrent();

    if (window == null) {
      debugPrint('Window is not available.');
      return;
    }

    // Prevent the user from resizing below the minimum.
    window.minimumSize = minimumSize.toNative();

    // Set the initial window dimensions.
    window.setSize(initialSize.toNative(), false);

    // Center the application window.
    window.center();

    // Display the window.
    window.show();
  }
}
