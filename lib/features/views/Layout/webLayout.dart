import 'package:flutter/material.dart';

import '../../../config/app/routing.dart';
import '../../../tools/design_system/bootstrap.dart';
import '../../../tools/design_system/responsive.dart';

class WebLayout extends StatefulWidget {
  const WebLayout({super.key});

  @override
  State<WebLayout> createState() => _WebLayoutState();
}

class _WebLayoutState extends State<WebLayout> {
  int _selectedIndex = 0;

  bool _showSidebar = true;

  final List<_WebMenuItem> _menuItems = const [
    _WebMenuItem(
      title: 'Home',
      icon: Icons.home_outlined,
      route: AppRoutes.responsiveHome,
    ),
    _WebMenuItem(
      title: 'Notifications',
      icon: Icons.notifications_outlined,
      route: AppRoutes.notification,
    ),
    _WebMenuItem(
      title: 'Profile',
      icon: Icons.person_outline,
      route: AppRoutes.profile,
    ),
    _WebMenuItem(
      title: 'Settings',
      icon: Icons.settings_outlined,
      route: AppRoutes.settings,
    ),
    _WebMenuItem(
      title: 'About',
      icon: Icons.info_outline,
      route: AppRoutes.about,
    ),
    _WebMenuItem(
      title: 'Contact',
      icon: Icons.contact_support_outlined,
      route: AppRoutes.contact,
    ),
  ];

  void _navigate(int index) {
    if (index == 0) {
      setState(() => _selectedIndex = 0);
      return;
    }

    Navigator.pushNamed(context, _menuItems[index].route);
  }

  @override
  Widget build(BuildContext context) {
    final screen = context.screen;

    final bool isMobile = screen.isMobile;
    final bool isTablet = screen.isTablet;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter System Design'),
        leading: isMobile
            ? Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              )
            : null,
        actions: [
          if (!isMobile && !isTablet)
            IconButton(
              tooltip: 'Toggle sidebar',
              icon: Icon(_showSidebar ? Icons.menu_open : Icons.menu),
              onPressed: () {
                setState(() {
                  _showSidebar = !_showSidebar;
                });
              },
            ),
          IconButton(
            tooltip: 'Notifications',
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.notification);
            },
          ),
          IconButton(
            tooltip: 'Profile',
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
          ),
          BootSpace.gap2,
        ],
      ),

      // Mobile drawer.
      drawer: isMobile
          ? Drawer(
              child: SafeArea(
                child: _WebSidebar(
                  menuItems: _menuItems,
                  selectedIndex: _selectedIndex,
                  onSelected: (index) {
                    Navigator.pop(context);
                    _navigate(index);
                  },
                ),
              ),
            )
          : null,

      body: SafeArea(
        child: Row(
          children: [
            // Desktop sidebar.
            if (!isMobile && !isTablet && _showSidebar)
              SizedBox(
                width: 250,
                child: _WebSidebar(
                  menuItems: _menuItems,
                  selectedIndex: _selectedIndex,
                  onSelected: _navigate,
                ),
              ),

            // Tablet navigation rail.
            if (isTablet)
              NavigationRail(
                selectedIndex: _selectedIndex,
                labelType: NavigationRailLabelType.all,
                onDestinationSelected: _navigate,
                destinations: _menuItems
                    .map(
                      (item) => NavigationRailDestination(
                        icon: Icon(item.icon),
                        label: Text(item.title),
                      ),
                    )
                    .toList(),
              ),

            // Main content.
            Expanded(child: _WebDashboardContent(screen: screen)),
          ],
        ),
      ),

      // Mobile bottom navigation.
      bottomNavigationBar: isMobile
          ? NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _navigate,
              destinations: _menuItems
                  .take(4)
                  .map(
                    (item) => NavigationDestination(
                      icon: Icon(item.icon),
                      label: item.title,
                    ),
                  )
                  .toList(),
            )
          : null,
    );
  }
}

/// Desktop and mobile sidebar.
class _WebSidebar extends StatelessWidget {
  const _WebSidebar({
    required this.menuItems,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<_WebMenuItem> menuItems;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: BootSpace.p4,
          child: Row(
            children: [
              Icon(
                Icons.dashboard_customize,
                color: Theme.of(context).colorScheme.primary,
                size: 30,
              ),
              BootSpace.gap2,
              Text('Workspace', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        ),

        const Divider(),

        Expanded(
          child: ListView.builder(
            itemCount: menuItems.length,
            itemBuilder: (context, index) {
              final item = menuItems[index];

              return ListTile(
                selected: selectedIndex == index,
                leading: Icon(item.icon),
                title: Text(item.title),
                onTap: () => onSelected(index),
              );
            },
          ),
        ),

        const Divider(),

        ListTile(
          leading: const Icon(Icons.help_outline),
          title: const Text('Help'),
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.help);
          },
        ),
      ],
    );
  }
}

/// Responsive dashboard content.
class _WebDashboardContent extends StatelessWidget {
  const _WebDashboardContent({required this.screen});

  final BootScreen screen;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final int columns = screen.width >= 1200
        ? 4
        : screen.width >= 800
        ? 3
        : screen.width >= 600
        ? 2
        : 1;

    return SingleChildScrollView(
      padding: EdgeInsets.all(screen.pagePadding),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Dashboard',
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              BootSpace.gap2,

              Text(
                'Manage your application from one place.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),

              BootSpace.gap4,

              GridView.count(
                crossAxisCount: columns,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: BootSpace.s4,
                mainAxisSpacing: BootSpace.s4,
                childAspectRatio: columns == 1 ? 2.4 : 1.4,
                children: const [
                  _WebDashboardCard(
                    title: 'Overview',
                    subtitle: 'Application overview',
                    icon: Icons.dashboard_outlined,
                  ),
                  _WebDashboardCard(
                    title: 'Users',
                    subtitle: 'Manage application users',
                    icon: Icons.people_outline,
                  ),
                  _WebDashboardCard(
                    title: 'Notifications',
                    subtitle: 'View recent notifications',
                    icon: Icons.notifications_outlined,
                  ),
                  _WebDashboardCard(
                    title: 'Settings',
                    subtitle: 'Configure your application',
                    icon: Icons.settings_outlined,
                  ),
                ],
              ),

              BootSpace.gap4,

              Text(
                'Recent Activity',
                style: Theme.of(context).textTheme.titleLarge,
              ),

              BootSpace.gap3,

              Card(
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.login),
                      title: Text('Application started'),
                      subtitle: Text('Welcome to your workspace'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.devices),
                      title: Text('Responsive interface'),
                      subtitle: Text('Layout adapts to screen size'),
                    ),
                    Divider(height: 1),
                    ListTile(
                      leading: Icon(Icons.palette_outlined),
                      title: Text('Theme system'),
                      subtitle: Text('Light and dark themes supported'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable dashboard card.
class _WebDashboardCard extends StatelessWidget {
  const _WebDashboardCard({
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
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: colors.primary),
            BootSpace.gap3,
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            BootSpace.gap1,
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

/// Internal navigation model.
class _WebMenuItem {
  const _WebMenuItem({
    required this.title,
    required this.icon,
    required this.route,
  });

  final String title;
  final IconData icon;
  final String route;
}
