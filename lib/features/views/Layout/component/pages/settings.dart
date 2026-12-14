import 'package:flutter/material.dart';

import '../../../../../tools/design_system/theme.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeController,

      builder: (context, child) {
        final selectedMode = themeController.themeMode;

        final isDark = Theme.of(context).brightness == Brightness.dark;

        return Scaffold(
          appBar: AppBar(title: const Text('Settings')),

          body: ListView(
            padding: const EdgeInsets.all(16),

            children: [
              // ==========================================
              // APPEARANCE
              // ==========================================

              Text('Appearance', style: Theme.of(context).textTheme.titleLarge),

              const SizedBox(height: 12),

              // ==========================================
              // THEME MODE
              // ==========================================
              Card(
                child: ListTile(
                  leading: Icon(
                    isDark
                        ? Icons.dark_mode_outlined
                        : Icons.light_mode_outlined,
                  ),

                  title: const Text('Theme mode'),

                  subtitle: Text(
                    selectedMode == ThemeMode.system
                        ? 'Using system appearance'
                        : selectedMode == ThemeMode.dark
                        ? 'Dark mode enabled'
                        : 'Light mode enabled',
                  ),

                  trailing: DropdownButton<ThemeMode>(
                    value: selectedMode,

                    underline: const SizedBox.shrink(),

                    items: const [
                      DropdownMenuItem(
                        value: ThemeMode.system,
                        child: Text('System'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.light,
                        child: Text('Light'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.dark,
                        child: Text('Dark'),
                      ),
                    ],

                    onChanged: (mode) {
                      if (mode == null) return;

                      themeController.setThemeMode(mode);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // ==========================================
              // RESET TO SYSTEM
              // ==========================================
              Card(
                child: ListTile(
                  leading: const Icon(Icons.restart_alt),

                  title: const Text('Reset appearance'),

                  subtitle: const Text(
                    'Follow your device appearance settings.',
                  ),

                  trailing: TextButton.icon(
                    onPressed: themeController.resetToSystem,

                    icon: const Icon(Icons.refresh),

                    label: const Text('Reset'),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ==========================================
              // CURRENT THEME INFORMATION
              // ==========================================
              Text(
                'Current appearance',
                style: Theme.of(context).textTheme.titleMedium,
              ),

              const SizedBox(height: 8),

              Card(
                child: ListTile(
                  leading: Icon(
                    isDark ? Icons.nightlight_round : Icons.wb_sunny_outlined,
                  ),

                  title: Text(isDark ? 'Dark appearance' : 'Light appearance'),

                  subtitle: Text(
                    'Selected mode: ${selectedMode.name.toUpperCase()}',
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
