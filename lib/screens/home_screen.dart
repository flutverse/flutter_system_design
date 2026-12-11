import 'package:flutter/material.dart';
import '../theme/flutter_boot_theme.dart';
import '../widgets/theme_customizer_bar.dart';
import '../widgets/component_showcase_sections.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Access current responsive breakpoint tier & screen width
    final screen = context.screen;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.bolt_rounded, color: context.colors.primary),
            const SizedBox(width: 8),
            const Text('Flutter Boot Theme'),
          ],
        ),
        actions: [
          // Live Breakpoint Indicator Badge
          Center(
            child: BootBadge.pill(
              '${screen.currentTier.toUpperCase()} (${screen.width.round()}px)',
              variant: BootVariant.secondary,
            ),
          ),
          const SizedBox(width: 8),
          // Built-in Light / Dark Mode Toggle Button
          const ThemeToggleButton(),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: BootContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Banner
              BootText.h2('Bootstrap 5 Design System for Flutter'),
              BootSpace.gap1,
              'Resize your window or toggle Dark Mode in the top right to see the 12-column responsive grid and adaptive theme engine in action.'
                  .lead,
              BootSpace.gap4,

              // Theme Customizer Card (Full width)
              const ThemeCustomizerCard(),
              BootSpace.gap4,

              // Responsive 12-Column Grid Showcase
              BootRow(
                gutter: 16,
                children: [
                  // Left Column: 12 cols on mobile, 6 cols on desktop (lg+)
                  BootCol(
                    xs: 12,
                    lg: 6,
                    child: const TypographySection(),
                  ),
                  // Right Column: 12 cols on mobile, 6 cols on desktop (lg+)
                  BootCol(
                    xs: 12,
                    lg: 6,
                    child: const ButtonsAndBadgesSection(),
                  ),
                  // Full-width Form Section
                  BootCol(
                    xs: 12,
                    child: const FormInputsSection(),
                  ),
                  // Full-width Alerts & Feedback Section
                  BootCol(
                    xs: 12,
                    child: const AlertsAndFeedbackSection(),
                  ),
                ],
              ),
              BootSpace.gap5,
            ],
          ),
        ),
      ),
    );
  }
}
