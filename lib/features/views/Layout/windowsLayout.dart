import 'package:flutter/material.dart';

import '../../../../config/app/routing.dart';
import '../../../../tools/design_system/bootstrap.dart';

/// ============================================================================
/// WINDOWS LAYOUT
/// ============================================================================
///
/// Main dashboard layout for Windows desktop applications.
///
/// Features:
/// - Windows-inspired navigation sidebar.
/// - Responsive dashboard content.
/// - Desktop-friendly layout.
/// - Light and dark theme support.
/// - Named route navigation.
///
class WindowsLayout extends StatefulWidget {
  const WindowsLayout({super.key});

  @override
  State<WindowsLayout> createState() => _WindowsLayoutState();
}

class _WindowsLayoutState extends State<WindowsLayout> {
  int _selectedIndex = 0;

  final List<_WindowsNavigationItem> _navigationItems = const [
    _WindowsNavigationItem(
      title: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      route: AppRoutes.responsiveHome,
    ),
    _WindowsNavigationItem(
      title: 'Notifications',
      icon: Icons.notifications_outlined,
      selectedIcon: Icons.notifications,
      route: AppRoutes.notification,
    ),
    _WindowsNavigationItem(
      title: 'Profile',
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      route: AppRoutes.profile,
    ),
    _WindowsNavigationItem(
      title: 'Settings',
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
      route: AppRoutes.settings,
    ),
  ];

  void _handleNavigation(int index) {
    if (index < 0 || index >= _navigationItems.length) return;

    final selectedItem = _navigationItems[index];

    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) return;

    Navigator.pushNamed(context, selectedItem.route).then((_) {
      if (!mounted) return;

      setState(() {
        _selectedIndex = 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,

      body: SafeArea(
        child: Row(
          children: [
            // ================================================================
            // WINDOWS SIDEBAR
            // ================================================================
            _WindowsSidebar(
              selectedIndex: _selectedIndex,
              navigationItems: _navigationItems,
              onDestinationSelected: _handleNavigation,
            ),

            // ================================================================
            // MAIN CONTENT
            // ================================================================
            Expanded(
              child: Column(
                children: [
                  const _WindowsTopBar(),

                  Expanded(
                    child: _WindowsHomeContent(onNavigate: _handleNavigation),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// WINDOWS NAVIGATION ITEM
// ============================================================================

class _WindowsNavigationItem {
  final String title;
  final IconData icon;
  final IconData selectedIcon;
  final String route;

  const _WindowsNavigationItem({
    required this.title,
    required this.icon,
    required this.selectedIcon,
    required this.route,
  });
}

// ============================================================================
// WINDOWS SIDEBAR
// ============================================================================

class _WindowsSidebar extends StatelessWidget {
  final int selectedIndex;
  final List<_WindowsNavigationItem> navigationItems;
  final ValueChanged<int> onDestinationSelected;

  const _WindowsSidebar({
    required this.selectedIndex,
    required this.navigationItems,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 240,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        border: Border(
          right: BorderSide(color: theme.dividerColor.withValues(alpha: 0.5)),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // App identity
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(
                  Icons.dashboard_rounded,
                  size: 30,
                  color: theme.colorScheme.primary,
                ),

                BootSpace.gap2,

                Expanded(
                  child: Text(
                    'Flutter System',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          BootSpace.gap3,

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'MENU',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),

          BootSpace.gap2,

          // Navigation destinations
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: navigationItems.length,
              itemBuilder: (context, index) {
                final item = navigationItems[index];
                final isSelected = selectedIndex == index;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: ListTile(
                    selected: isSelected,
                    selectedTileColor: theme.colorScheme.primaryContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    leading: Icon(
                      isSelected ? item.selectedIcon : item.icon,
                      color: isSelected
                          ? theme.colorScheme.onPrimaryContainer
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.normal,
                        color: isSelected
                            ? theme.colorScheme.onPrimaryContainer
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                    onTap: () => onDestinationSelected(index),
                  ),
                );
              },
            ),
          ),

          // Sidebar footer
          const Divider(height: 1),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  Icons.computer,
                  size: 18,
                  color: theme.colorScheme.onSurfaceVariant,
                ),

                BootSpace.gap2,

                Expanded(
                  child: Text(
                    'Windows Desktop',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// WINDOWS TOP BAR
// ============================================================================

class _WindowsTopBar extends StatelessWidget {
  const _WindowsTopBar();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: theme.dividerColor.withValues(alpha: 0.5)),
        ),
      ),

      child: Row(
        children: [
          Text(
            'Dashboard',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),

          const Spacer(),

          IconButton(
            tooltip: 'Notifications',
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.notification);
            },
            icon: const Icon(Icons.notifications_outlined),
          ),

          BootSpace.gap2,

          IconButton(
            tooltip: 'Settings',
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.settings);
            },
            icon: const Icon(Icons.settings_outlined),
          ),

          BootSpace.gap2,

          CircleAvatar(
            radius: 17,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Icon(
              Icons.person,
              size: 19,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// WINDOWS HOME CONTENT
// ============================================================================

class _WindowsHomeContent extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const _WindowsHomeContent({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final int columns = width >= 1100
            ? 4
            : width >= 800
            ? 3
            : width >= 550
            ? 2
            : 1;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1500),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Page heading
                  Text(
                    'Welcome Back!',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  BootSpace.gap2,

                  Text(
                    'Manage your application from one place.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),

                  BootSpace.gap4,

                  // Dashboard cards
                  GridView.count(
                    crossAxisCount: columns,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.7,

                    children: [
                      _WindowsDashboardCard(
                        title: 'Notifications',
                        subtitle: 'View your notifications',
                        icon: Icons.notifications_outlined,
                        value: '12',
                        onTap: () => onNavigate(1),
                      ),

                      _WindowsDashboardCard(
                        title: 'Profile',
                        subtitle: 'Manage your profile',
                        icon: Icons.person_outline,
                        value: 'Account',
                        onTap: () => onNavigate(2),
                      ),

                      _WindowsDashboardCard(
                        title: 'Settings',
                        subtitle: 'Customize your application',
                        icon: Icons.settings_outlined,
                        value: 'Configure',
                        onTap: () => onNavigate(3),
                      ),

                      _WindowsDashboardCard(
                        title: 'Application',
                        subtitle: 'Application information',
                        icon: Icons.desktop_windows_outlined,
                        value: 'Windows',
                        onTap: () {},
                      ),
                    ],
                  ),

                  BootSpace.gap4,

                  // Information panel
                  Card(
                    elevation: 0,
                    color: theme.colorScheme.surfaceContainerLow,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(24),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Application Information',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          BootSpace.gap3,

                          const _WindowsInfoRow(
                            label: 'Platform',
                            value: 'Windows Desktop',
                          ),

                          const _WindowsInfoRow(
                            label: 'Architecture',
                            value: 'MVC',
                          ),

                          const _WindowsInfoRow(
                            label: 'Interface',
                            value: 'Windows-inspired Material Design',
                          ),

                          const _WindowsInfoRow(
                            label: 'Theme',
                            value: 'System / Light / Dark',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ============================================================================
// WINDOWS DASHBOARD CARD
// ============================================================================

class _WindowsDashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  const _WindowsDashboardCard({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.dividerColor.withValues(alpha: 0.4)),
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, size: 28, color: theme.colorScheme.primary),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall,
                  ),

                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// WINDOWS INFORMATION ROW
// ============================================================================

class _WindowsInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _WindowsInfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: Row(
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),

          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
