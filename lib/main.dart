import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'config/app/routing.dart';
import 'config/platform_config/platformDetector.dart';
import 'config/platform_config/desktopSizeService.dart';
import 'tools/design_system/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize desktop window settings where supported.
  await DesktopSizeService.initialize();

  runApp(const MyApp());
}

/// =============================================================
/// MAIN APPLICATION
/// =============================================================
/// Detects the platform and initializes the correct root app.
///
/// iOS                 -> CupertinoApp
/// Android             -> MaterialApp
/// Windows             -> MaterialApp
/// Linux               -> MaterialApp
/// macOS               -> MaterialApp
/// Web                 -> MaterialApp
/// Fuchsia             -> MaterialApp
/// =============================================================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // iOS gets its own native Cupertino application.
    if (PlatformDetector.isIOS) {
      return const IOSApp();
    }

    // All other platforms use Material Design.
    return const MaterialRootApp();
  }
}

/// =============================================================
/// MATERIAL APPLICATION
/// =============================================================

class MaterialRootApp extends StatelessWidget {
  const MaterialRootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeController,
      builder: (context, _) => MaterialApp(
      title: 'Flutter System Design UI',
      debugShowCheckedModeBanner: false,

      theme: themeController.lightTheme,
      darkTheme: themeController.darkTheme,
      themeMode: themeController.themeMode,

      initialRoute: AppRoutes.responsiveHome,
      routes: AppRouting.routes,
      onUnknownRoute: AppRouting.onUnknownRoute,
    ));
  }
}

/// =============================================================
/// iOS CUPERTINO APPLICATION
/// =============================================================

class IOSApp extends StatelessWidget {
  const IOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeController,
      builder: (context, _) => CupertinoApp(
      title: 'Flutter System Design UI',
      debugShowCheckedModeBanner: false,

      theme: const CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: CupertinoColors.activeBlue,
      ),

      initialRoute: AppRoutes.responsiveHome,
      routes: AppRouting.routes,
      onUnknownRoute: AppRouting.onUnknownRoute,

      // Keep Material widgets usable inside Cupertino pages.
      // Also synchronize their theme with system brightness.
      builder: (context, child) {
        final systemBrightness =
            MediaQuery.maybeOf(context)?.platformBrightness ??
            WidgetsBinding.instance.platformDispatcher.platformBrightness;
        final isDark = themeController.themeMode == ThemeMode.system
            ? systemBrightness == Brightness.dark
            : themeController.themeMode == ThemeMode.dark;

        return Theme(
          data: isDark ? themeController.darkTheme : themeController.lightTheme,
          child: child ?? const SizedBox.shrink(),
        );
      },
    ));
  }
}
