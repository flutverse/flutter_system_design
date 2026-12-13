import 'package:flutter/material.dart';

import '../../../../config/app/routing.dart';
import '../../../../tools/design_system/bootstrap.dart';

/// ============================================================================
/// MACOS LAYOUT
/// ============================================================================
///
/// Main dashboard layout for macOS desktop applications.
///
/// Features:
/// - macOS-inspired sidebar.
/// - Desktop toolbar.
/// - Responsive dashboard.
/// - Named route navigation.
/// - Light and dark theme support.
///
class MacLayout extends StatefulWidget {
  const MacLayout({super.key});

  @override
  State<MacLayout> createState() => _MacLayoutState();
}

class _MacLayoutState extends State<MacLayout> {
  int _selectedIndex = 0;

  final List<_MacNavigationItem> _navigationItems = const [
    _MacNavigationItem(
      title: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      route: AppRoutes.responsiveHome,
    ),
    _MacNavigationItem(
      title: 'Notifications',
      icon: Icons.notifications_outlined,
      selectedIcon: Icons.notifications,
      route: AppRoutes.notification,
    ),
    _MacNavigationItem(
      title: 'Profile',
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      route: AppRoutes.profile,
    ),
    _MacNavigationItem(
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
            // MACOS SIDEBAR
            // ================================================================
            _MacSidebar(
              selectedIndex: _selectedIndex,
              navigationItems: _navigationItems,
              onDestinationSelected: _handleNavigation,
            ),

            // ================================================================
            // MAIN APPLICATION AREA
            // ================================================================
            Expanded(
              child: Column(
                children: [
                  const _MacToolbar(),

                  Expanded(
                    child: _MacHomeContent(onNavigate: _handleNavigation),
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

class _MacNavigationItem {
  final String title;
  final IconData icon;
  final IconData selectedIcon;
  final String route;

  const _MacNavigationItem({
    required this.title,
    required this.icon,
    required this.selectedIcon,
    required this.route,
  });
}

// ============================================================================
// MACOS SIDEBAR
// ============================================================================

class _MacSidebar extends StatelessWidget {
  final int selectedIndex;
  final List<_MacNavigationItem> navigationItems;
  final ValueChanged<int> onDestinationSelected;

  const _MacSidebar({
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
          // macOS window controls (visual representation)
          const Padding(
            padding: EdgeInsets.fromLTRB(18, 18, 18, 14),
            child: Row(
              children: [
                _MacWindowDot(color: Color(0xFFFF5F57)),
                SizedBox(width: 8),
                _MacWindowDot(color: Color(0xFFFFBD2E)),
                SizedBox(width: 8),
                _MacWindowDot(color: Color(0xFF28C840)),
              ],
            ),
          ),

          const Divider(height: 1),

          // Application identity
          Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Icon(
                  Icons.dashboard_rounded,
                  size: 27,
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

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              'FAVORITES',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.1,
              ),
            ),
          ),

          BootSpace.gap2,

          // Navigation list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 10),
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
                      size: 20,
                      color: isSelected
                          ? theme.colorScheme.onPrimaryContainer
                          : theme.colorScheme.onSurfaceVariant,
                    ),

                    title: Text(
                      item.title,
                      style: TextStyle(
                        fontSize: 13,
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
                  Icons.desktop_mac_outlined,
                  size: 18,
                  color: theme.colorScheme.onSurfaceVariant,
                ),

                BootSpace.gap2,

                Text('macOS Desktop', style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// MACOS WINDOW CONTROL DOT
// ============================================================================

class _MacWindowDot extends StatelessWidget {
  final Color color;

  const _MacWindowDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

// ============================================================================
// MACOS TOOLBAR
// ============================================================================

class _MacToolbar extends StatelessWidget {
  const _MacToolbar();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 58,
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
            style: theme.textTheme.titleMedium?.copyWith(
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
            radius: 16,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Icon(
              Icons.person,
              size: 18,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// MACOS HOME CONTENT
// ============================================================================

class _MacHomeContent extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const _MacHomeContent({required this.onNavigate});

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
          padding: const EdgeInsets.all(26),

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1500),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Heading
                  Text(
                    'Welcome Back!',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  BootSpace.gap2,

                  Text(
                    'Everything you need, in one place.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),

                  BootSpace.gap4,

                  // Dashboard cards
                  GridView.count(
                    crossAxisCount: columns,
                    crossAxisSpacing: 18,
                    mainAxisSpacing: 18,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 1.7,

                    children: [
                      _MacDashboardCard(
                        title: 'Notifications',
                        subtitle: 'View recent notifications',
                        value: '12',
                        icon: Icons.notifications_outlined,
                        onTap: () => onNavigate(1),
                      ),

                      _MacDashboardCard(
                        title: 'Profile',
                        subtitle: 'Manage your account',
                        value: 'Account',
                        icon: Icons.person_outline,
                        onTap: () => onNavigate(2),
                      ),

                      _MacDashboardCard(
                        title: 'Settings',
                        subtitle: 'Customize preferences',
                        value: 'Configure',
                        icon: Icons.settings_outlined,
                        onTap: () => onNavigate(3),
                      ),

                      _MacDashboardCard(
                        title: 'Application',
                        subtitle: 'Application information',
                        value: 'macOS',
                        icon: Icons.desktop_mac_outlined,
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

                          const _MacInfoRow(
                            label: 'Platform',
                            value: 'macOS Desktop',
                          ),

                          const _MacInfoRow(
                            label: 'Architecture',
                            value: 'MVC',
                          ),

                          const _MacInfoRow(
                            label: 'Interface',
                            value: 'macOS-inspired Material Design',
                          ),

                          const _MacInfoRow(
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
// MACOS DASHBOARD CARD
// ============================================================================

class _MacDashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  const _MacDashboardCard({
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
// MACOS INFORMATION ROW
// ============================================================================

class _MacInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _MacInfoRow({required this.label, required this.value});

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
