import 'package:flutter/material.dart';
import 'theme/flutter_boot_theme.dart';
import 'screens/home_screen.dart';

void main() {
  // Optional: Customize initial brand color, radius, or theme mode
  // themeController.setPrimaryColor(BootColors.indigo);
  // themeController.setThemeMode(ThemeMode.light);
  runApp(const BootDemoApp());
}

class BootDemoApp extends StatelessWidget {
  const BootDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ListenableBuilder automatically rebuilds MaterialApp when
    // themeController.toggleTheme(), setPrimaryColor(), or setBorderRadius() is called.
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) {
        return MaterialApp(
          title: 'Flutter Boot Theme Demo',
          debugShowCheckedModeBanner: false,
          theme: themeController.lightTheme,
          darkTheme: themeController.darkTheme,
          themeMode: themeController.themeMode,
          home: const HomeScreen(),
        );
      },
    );
  }
}
