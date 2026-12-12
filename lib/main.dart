import 'package:flutter/material.dart';
import 'design_helper/10.responsive_boot_theme/responsive_boot_theme.dart';
import 'app/routes.dart';

void main() {
  runApp(const MyApp());
}

/// Root widget: wires up flutter_boot_theme + live ThemeController + routes.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) {
        return MaterialApp(
          title: 'Responsive Layout',
          debugShowCheckedModeBanner: false,
          theme: themeController.lightTheme,
          darkTheme: themeController.darkTheme,
          themeMode: themeController.themeMode,
          initialRoute: AppRoutes.home,
          routes: AppRoutes.routes,
        );
      },
    );
  }
}
