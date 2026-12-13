import 'package:flutter/material.dart';

import '../../../../config/app/routing.dart';
import '../../../../tools/design_system/bootstrap.dart';

/// ============================================================================
/// LINUX LAYOUT
/// ============================================================================
///
/// Main dashboard layout for Linux desktop applications.
///
/// Features:
/// - Linux / GTK-inspired sidebar.
/// - Desktop application toolbar.
/// - Responsive dashboard.
/// - Named route navigation.
/// - Light and dark theme support.
///
class LinuxLayout extends StatefulWidget {
  const LinuxLayout({super.key});

  @override
  State<LinuxLayout> createState() => _LinuxLayoutState();
}

class _LinuxLayoutState extends State<LinuxLayout> {
  int _selectedIndex = 0;

  final List<_LinuxNavigationItem> _navigationItems = const [
    _LinuxNavigationItem(
      title: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      route: AppRoutes.responsiveHome,
    ),
    _LinuxNavigationItem(
      title: 'Notifications',
      icon: Icons.notifications_outlined,
      selectedIcon: Icons.notifications,
      route: AppRoutes.notification,
    ),
    _LinuxNavigationItem(
      title: 'Profile',
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      route: AppRoutes.profile,
    ),
    _LinuxNavigationItem(
      title: 'Settings',
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
      route: AppRoutes.settings,
    ),
  ];

  void _handleNavigation(int index) {
    if (index < 0 || index >= _navigationItems.length) return;

    final item = _navigationItems[index];

    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) return;

    Navigator.pushNamed(context, item.route).then((_) {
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
            // LINUX SIDEBAR
            // ================================================================
            _LinuxSidebar(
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
                  const _LinuxToolbar(),

                  Expanded(
                    child: _LinuxHomeContent(onNavigate: _handleNavigation),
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
// NAVIGATION ITEM
// ============================================================================

class _LinuxNavigationItem {
  final String title;
  final IconData icon;
  final IconData selectedIcon;
  final String route;

  const _LinuxNavigationItem({
    required this.title,
    required this.icon,
    required this.selectedIcon,
    required this.route,
  });
}

// ============================================================================
// LINUX SIDEBAR
// ============================================================================

class _LinuxSidebar extends StatelessWidget {
  final int selectedIndex;
  final List<_LinuxNavigationItem> navigationItems;
  final ValueChanged<int> onDestinationSelected;

  const _LinuxSidebar({
    required this.selectedIndex,
    required this.navigationItems,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 230,

      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        border: Border(
          right: BorderSide(color: theme.dividerColor.withValues(alpha: 0.4)),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Application identity
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(
                  Icons.computer,
                  size: 28,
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
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              'APPLICATION',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.1,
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
                    dense: true,
                    selected: isSelected,

                    selectedTileColor: theme.colorScheme.primaryContainer,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),

                    leading: Icon(
                      isSelected ? item.selectedIcon : item.icon,
                      size: 21,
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

                Text('Linux Desktop', style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// LINUX TOOLBAR
// ============================================================================

class _LinuxToolbar extends StatelessWidget {
  const _LinuxToolbar();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 22),

      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: theme.dividerColor.withValues(alpha: 0.4)),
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
// LINUX HOME CONTENT
// ============================================================================

class _LinuxHomeContent extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const _LinuxHomeContent({required this.onNavigate});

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
                    'Manage your application and settings.',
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
                      _LinuxDashboardCard(
                        title: 'Notifications',
                        subtitle: 'View recent notifications',
                        value: '12',
                        icon: Icons.notifications_outlined,
                        onTap: () => onNavigate(1),
                      ),

                      _LinuxDashboardCard(
                        title: 'Profile',
                        subtitle: 'Manage your account',
                        value: 'Account',
                        icon: Icons.person_outline,
                        onTap: () => onNavigate(2),
                      ),

                      _LinuxDashboardCard(
                        title: 'Settings',
                        subtitle: 'Configure application',
                        value: 'Configure',
                        icon: Icons.settings_outlined,
                        onTap: () => onNavigate(3),
                      ),

                      _LinuxDashboardCard(
                        title: 'Application',
                        subtitle: 'Application information',
                        value: 'Linux',
                        icon: Icons.computer_outlined,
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
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(
                        color: theme.dividerColor.withValues(alpha: 0.4),
                      ),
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

                          const _LinuxInfoRow(
                            label: 'Platform',
                            value: 'Linux Desktop',
                          ),

                          const _LinuxInfoRow(
                            label: 'Architecture',
                            value: 'MVC',
                          ),

                          const _LinuxInfoRow(
                            label: 'Interface',
                            value: 'GTK-inspired Material Design',
                          ),

                          const _LinuxInfoRow(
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
// LINUX DASHBOARD CARD
// ============================================================================

class _LinuxDashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  const _LinuxDashboardCard({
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
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: theme.dividerColor.withValues(alpha: 0.4)),
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(10),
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
// LINUX INFORMATION ROW
// ============================================================================

class _LinuxInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _LinuxInfoRow({required this.label, required this.value});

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
