import 'package:flutter/material.dart';
import '../theme/flutter_boot_theme.dart';

class ThemeCustomizerCard extends StatelessWidget {
  const ThemeCustomizerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final presets = <String, Color>{
      'Bootstrap Blue': BootColors.primary,
      'Indigo': BootColors.indigo,
      'Teal': BootColors.teal,
      'Emerald': BootColors.emerald,
      'Rose': BootColors.rose,
      'Royal Purple': BootColors.royalPurple,
    };

    return BootCard(
      header: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          BootText.h5('Live Theme Customizer'),
          BootBadge.pill(
            context.isDarkMode ? 'DARK MODE' : 'LIGHT MODE',
            variant: context.isDarkMode ? BootVariant.info : BootVariant.primary,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          'Pick a brand color preset to dynamically re-theme the entire app:'
              .textMuted,
          BootSpace.gap3,
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: presets.entries.map((entry) {
              final isSelected =
                  themeController.primaryColor.toARGB32() == entry.value.toARGB32();
              return InkWell(
                onTap: () => themeController.setPrimaryColor(entry.value),
                borderRadius: BorderRadius.circular(50),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? entry.value.withValues(alpha: 0.15)
                        : context.brandColors.subtleBg,
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: isSelected
                          ? entry.value
                          : context.brandColors.cardBorder,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(radius: 7, backgroundColor: entry.value),
                      const SizedBox(width: 8),
                      Text(
                        entry.key,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          BootSpace.gap3,
          Row(
            children: [
              const Text('Corner Radius: ',
                  style: TextStyle(fontWeight: FontWeight.w500)),
              Expanded(
                child: Slider(
                  value: themeController.borderRadius,
                  min: 0,
                  max: 20,
                  divisions: 5,
                  label: '${themeController.borderRadius.round()} px',
                  onChanged: (val) => themeController.setBorderRadius(val),
                ),
              ),
              Text('${themeController.borderRadius.round()}px'),
            ],
          ),
        ],
      ),
    );
  }
}
