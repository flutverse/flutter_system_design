import 'package:flutter/material.dart';

import '../../design_helper/10.responsive_boot_theme/responsive_boot_theme.dart';
import '../../controllers/responsive_helper.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final responsive = ResponsiveHelper(context);

    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) {
        final isDark = context.isDarkMode;

        return SingleChildScrollView(
          padding: EdgeInsets.all(responsive.pagePadding),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: responsive.maxContentWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BootText.h2('Settings'),
                  BootSpace.gap1,
                  'Customize your appearance, theme mode, and interface preferences.'
                      .lead,
                  BootSpace.gap4,

                  // Appearance Card with Light / Dark Switch
                  BootCard(
                    header: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BootText.h5('Appearance'),
                        BootBadge.pill(
                          isDark ? 'DARK MODE' : 'LIGHT MODE',
                          variant: isDark
                              ? BootVariant.info
                              : BootVariant.primary,
                        ),
                      ],
                    ),
                    body: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Material(
                          color: Colors.transparent,
                          child: SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            secondary: Icon(
                              isDark
                                  ? Icons.dark_mode_rounded
                                  : Icons.light_mode_rounded,
                              color: context.colors.primary,
                            ),
                            title: const Text(
                              'Dark Theme',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            subtitle: Text(
                              isDark
                                  ? 'Dark mode is currently enabled'
                                  : 'Switch between light and dark theme',
                            ),
                            value: isDark,
                            onChanged: (value) {
                              themeController.setThemeMode(
                                value ? ThemeMode.dark : ThemeMode.light,
                              );
                            },
                          ),
                        ),
                        const Divider().py(2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            'Use System Theme'.textMuted,
                            BootButton.secondary(
                              'Reset to System',
                              onPressed: () => themeController.setThemeMode(
                                ThemeMode.system,
                              ),
                            ).sm.outline,
                          ],
                        ),
                      ],
                    ),
                  ),
                  BootSpace.gap4,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
