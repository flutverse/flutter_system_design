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

/// Chooses a native Cupertino root for iOS and Material root elsewhere.
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: themeController,
    builder: (context, _) => PlatformDetector.isIOS
        ? const IOSApplication()
        : const MaterialApplication(),
  );
}

class MaterialApplication extends StatelessWidget {
  const MaterialApplication({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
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

class IOSApplication extends StatelessWidget {
  const IOSApplication({super.key});
  @override
  Widget build(BuildContext context) {
    final systemDark =
        WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark;
    final dark =
        themeController.themeMode == ThemeMode.dark ||
        (themeController.themeMode == ThemeMode.system && systemDark);
    return CupertinoApp(
      title: 'Demo Software',
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        brightness: dark ? Brightness.dark : Brightness.light,
        primaryColor: CupertinoColors.activeBlue,
      ),
      initialRoute: AppRoutes.responsiveHome,
      routes: AppRouting.routes,
      onUnknownRoute: AppRouting.onUnknownRoute,
      builder: (context, child) => Theme(
        data: dark ? themeController.darkTheme : themeController.lightTheme,
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
