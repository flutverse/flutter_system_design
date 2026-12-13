import 'package:flutter/material.dart';

import '../../../config/platform/platformDetector.dart';

/// Bridge between the app router and the platform-specific layout selector.
///
/// AppRouting opens this widget for `/`.
/// PlatformDetector then chooses the correct platform layout.
class PlatformHome extends StatelessWidget {
  const PlatformHome({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformDetector.home;
  }
}
