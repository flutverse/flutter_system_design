import 'package:flutter/material.dart';

import '../../../config/app/routing.dart';
import '../../../tools/design_system/bootstrap.dart';

// import '../../../tools/design_system/theme.dart';

/// =============================================================
/// FUCHSIA APPLICATION LAYOUT
/// =============================================================
/// Main Fuchsia application layout.
///
/// Supports:
/// - Mobile portrait
/// - Mobile landscape
/// - Tablet portrait / landscape
/// - Large-screen Fuchsia devices
///
/// Features:
/// - Responsive navigation
/// - Material 3 design
/// - NavigationBar for smaller screens
/// - NavigationRail for larger screens
/// - Adaptive dashboard cards
/// - Named route navigation
/// - Light and dark theme compatibility
///
/// NOTE:
/// This is a Flutter UI layout for Fuchsia.
/// It does not provide Fuchsia OS-specific APIs.
/// =============================================================

class FuchsiaLayout extends StatefulWidget {
  const FuchsiaLayout({super.key});

  @override
  State<FuchsiaLayout> createState() => _FuchsiaLayoutState();
}

class _FuchsiaLayoutState extends State<FuchsiaLayout> {
  int _selectedIndex = 0;

  /// Navigation destinations.
  final List<NavigationDestination> _destinations = const [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.notifications_outlined),
      selectedIcon: Icon(Icons.notifications),
      label: 'Notifications',
    ),
    NavigationDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person),
      label: 'Profile',
    ),
    NavigationDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
      label: 'Settings',
    ),
  ];

  /// Open the selected named route.
  Future<void> _handleNavigation(int index) async {
    if (index == 0) {
      setState(() => _selectedIndex = 0);
      return;
    }

    final routes = [
      AppRoutes.responsiveHome,
      AppRoutes.notification,
      AppRoutes.profile,
      AppRoutes.settings,
    ];

    setState(() => _selectedIndex = index);

    await Navigator.pushNamed(context, routes[index]);

    if (!mounted) return;

    setState(() => _selectedIndex = 0);
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;

    // Landscape and larger screens use side navigation.
    final bool useSideNavigation =
        mediaQuery.orientation == Orientation.landscape || screenWidth >= 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fuchsia Dashboard'),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: 'Notifications',
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.notification);
            },
          ),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.settings);
            },
          ),
          BootSpace.gap2,
        ],
      ),

      body: SafeArea(
        child: Row(
          children: [
            // Side navigation for tablet and landscape screens.
            if (useSideNavigation)
              NavigationRail(
                selectedIndex: _selectedIndex,
                labelType: NavigationRailLabelType.all,
                onDestinationSelected: _handleNavigation,
                destinations: _destinations.map((destination) {
                  return NavigationRailDestination(
                    icon: destination.icon,
                    selectedIcon: destination.selectedIcon,
                    label: Text(destination.label),
                  );
                }).toList(),
              ),

            // Main responsive page content.
            Expanded(
              child: _FuchsiaHomeContent(
                screenWidth: screenWidth,
                pagePadding: screenWidth >= 600 ? 24 : 16,
              ),
            ),
          ],
        ),
      ),

      // Bottom navigation for smaller screens.
      bottomNavigationBar: useSideNavigation
          ? null
          : NavigationBar(
              selectedIndex: _selectedIndex,
              destinations: _destinations,
              onDestinationSelected: _handleNavigation,
            ),
    );
  }
}

/// =============================================================
/// FUCHSIA HOME PAGE CONTENT
/// =============================================================

class _FuchsiaHomeContent extends StatelessWidget {
  const _FuchsiaHomeContent({
    required this.screenWidth,
    required this.pagePadding,
  });

  final double screenWidth;
  final double pagePadding;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final int columns = screenWidth >= 1000
        ? 3
        : screenWidth >= 600
        ? 2
        : 1;

    return SingleChildScrollView(
      padding: EdgeInsets.all(pagePadding),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome section.
              Text(
                'Welcome Back!',
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              BootSpace.gap2,

              Text(
                'Your Fuchsia responsive dashboard.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),

              BootSpace.gap4,

              // Dashboard cards.
              GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: BootSpace.s4,
                mainAxisSpacing: BootSpace.s4,
                childAspectRatio: columns == 1 ? 2.4 : 1.5,
                children: const [
                  _FuchsiaDashboardCard(
                    title: 'Dashboard',
                    subtitle: 'Overview of your application',
                    icon: Icons.dashboard_outlined,
                  ),
                  _FuchsiaDashboardCard(
                    title: 'Notifications',
                    subtitle: 'Check your latest notifications',
                    icon: Icons.notifications_active_outlined,
                  ),
                  _FuchsiaDashboardCard(
                    title: 'Profile',
                    subtitle: 'Manage your personal information',
                    icon: Icons.account_circle_outlined,
                  ),
                  _FuchsiaDashboardCard(
                    title: 'Settings',
                    subtitle: 'Customize your application',
                    icon: Icons.settings_outlined,
                  ),
                ],
              ),

              BootSpace.gap4,

              // Additional content section.
              Text(
                'Application Information',
                style: Theme.of(context).textTheme.titleLarge,
              ),

              BootSpace.gap3,

              Card(
                child: ListTile(
                  leading: const Icon(Icons.devices_outlined),
                  title: const Text('Current Platform'),
                  subtitle: const Text('Fuchsia'),
                  trailing: Icon(Icons.check_circle, color: colors.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// =============================================================
/// FUCHSIA DASHBOARD CARD
/// =============================================================

class _FuchsiaDashboardCard extends StatelessWidget {
  const _FuchsiaDashboardCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: BootSpace.p3,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 32, color: colors.primary),

            BootSpace.gap3,

            Text(title, style: Theme.of(context).textTheme.titleMedium),

            BootSpace.gap1,

            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
