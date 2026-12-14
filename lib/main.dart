import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'config/app/routing.dart';
import 'config/platform_config/platformDetector.dart';
import 'config/platform_config/desktopSizeService.dart';
import 'tools/design_system/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DesktopSizeService.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeController,
      builder: (context, child) {
        if (PlatformDetector.isIOS) {
          return IOSApplication();
        }

        return MaterialApplication();
      },
    );
  }
}

// ============================================================
// MATERIAL APPLICATION
// Android, Windows, Linux, Web, Fuchsia
// ============================================================

class MaterialApplication extends StatelessWidget {
  MaterialApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Software',
      debugShowCheckedModeBanner: false,

      theme: themeController.lightTheme,
      darkTheme: themeController.darkTheme,
      themeMode: themeController.themeMode,

      initialRoute: AppRoutes.responsiveHome,
      routes: AppRouting.routes,
      onUnknownRoute: AppRouting.onUnknownRoute,
    );
  }
}

// ============================================================
// CUPERTINO APPLICATION
// iPhone and iPad
// ============================================================

class IOSApplication extends StatefulWidget {
  IOSApplication({super.key});

  @override
  State<IOSApplication> createState() => _IOSApplicationState();
}

class _IOSApplicationState extends State<IOSApplication>
    with WidgetsBindingObserver {
  bool get _isDark {
    if (themeController.themeMode == ThemeMode.dark) {
      return true;
    }

    if (themeController.themeMode == ThemeMode.light) {
      return false;
    }

    return WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangePlatformBrightness() {
    if (mounted && themeController.themeMode == ThemeMode.system) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = _isDark;

    return CupertinoApp(
      title: 'Demo Software',
      debugShowCheckedModeBanner: false,

      theme: CupertinoThemeData(
        brightness: dark ? Brightness.dark : Brightness.light,
        primaryColor: CupertinoColors.activeBlue,
        scaffoldBackgroundColor: dark
            ? CupertinoColors.black
            : CupertinoColors.systemGroupedBackground,
      ),

      initialRoute: AppRoutes.responsiveHome,
      routes: AppRouting.routes,
      onUnknownRoute: AppRouting.onUnknownRoute,

      // Provides shared semantic theme colors to reusable widgets.
      builder: (context, child) {
        return Theme(
          data: dark ? themeController.darkTheme : themeController.lightTheme,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
