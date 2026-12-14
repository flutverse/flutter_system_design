import 'package:flutter/material.dart';
import '../../../../../tools/design_system/theme.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Settings')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          title: const Text('Appearance'),
          subtitle: const Text('Choose light, dark or system theme'),
          trailing: DropdownButton<ThemeMode>(
            value: themeController.themeMode,
            items: const [
              DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
              DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
              DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
            ],
            onChanged: (mode) {
              if (mode != null) themeController.setThemeMode(mode);
            },
          ),
        ),
        const Divider(),
        ListTile(
          title: const Text('Reset appearance'),
          subtitle: const Text('Return to system theme'),
          trailing: TextButton(
            onPressed: () => themeController.setThemeMode(ThemeMode.system),
            child: const Text('Reset'),
          ),
        ),
      ],
    ),
  );
}
