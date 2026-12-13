import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../config/app/routing.dart';
import '../../../tools/design_system/bootstrap.dart';

// import '../../../tools/design_system/theme.dart';

/// =============================================================
/// iOS APPLICATION LAYOUT
/// =============================================================
/// Native iOS-style application layout.
///
/// Supports:
/// - iPhone portrait
/// - iPhone landscape
/// - iPad portrait / landscape
/// - Large iPad screens
///
/// Features:
/// - Cupertino navigation bar
/// - Cupertino bottom tab navigation
/// - Responsive side navigation
/// - Native iOS navigation transitions
/// - Cupertino dashboard cards
/// - Light and dark theme compatibility
///
/// IMPORTANT:
/// Register this layout inside your root CupertinoApp.
/// =============================================================

class IOSLayout extends StatefulWidget {
  const IOSLayout({super.key});

  @override
  State<IOSLayout> createState() => _IOSLayoutState();
}

class _IOSLayoutState extends State<IOSLayout> {
  int _selectedIndex = 0;

  /// Navigation destinations.
  final List<BottomNavigationBarItem> _destinations = const [
    BottomNavigationBarItem(
      icon: Icon(CupertinoIcons.house),
      activeIcon: Icon(CupertinoIcons.house_fill),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(CupertinoIcons.bell),
      activeIcon: Icon(CupertinoIcons.bell_fill),
      label: 'Notifications',
    ),
    BottomNavigationBarItem(
      icon: Icon(CupertinoIcons.person),
      activeIcon: Icon(CupertinoIcons.person_fill),
      label: 'Profile',
    ),
    BottomNavigationBarItem(
      icon: Icon(CupertinoIcons.gear),
      activeIcon: Icon(CupertinoIcons.gear_solid),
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

    await Navigator.of(context, rootNavigator: true).pushNamed(routes[index]);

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

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground.resolveFrom(
        context,
      ),

      // Native iOS navigation bar.
      navigationBar: CupertinoNavigationBar(
        middle: const Text('iOS Dashboard'),
        backgroundColor: CupertinoColors.systemBackground
            .resolveFrom(context)
            .withOpacity(0.92),
        border: Border(
          bottom: BorderSide(
            color: CupertinoColors.separator.resolveFrom(context),
            width: 0.3,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                Navigator.of(
                  context,
                  rootNavigator: true,
                ).pushNamed(AppRoutes.notification);
              },
              child: const Icon(CupertinoIcons.bell),
            ),
            CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {
                Navigator.of(
                  context,
                  rootNavigator: true,
                ).pushNamed(AppRoutes.settings);
              },
              child: const Icon(CupertinoIcons.gear),
            ),
          ],
        ),
      ),

      child: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  // Side navigation for iPad and landscape screens.
                  if (useSideNavigation)
                    _IOSSideNavigation(
                      selectedIndex: _selectedIndex,
                      destinations: _destinations,
                      onDestinationSelected: _handleNavigation,
                    ),

                  // Main responsive page content.
                  Expanded(
                    child: _IOSHomeContent(
                      screenWidth: screenWidth,
                      pagePadding: screenWidth >= 600 ? 24 : 16,
                    ),
                  ),
                ],
              ),
            ),

            // Bottom navigation for iPhone portrait.
            if (!useSideNavigation)
              CupertinoTabBar(
                currentIndex: _selectedIndex,
                onTap: _handleNavigation,
                items: _destinations,
                backgroundColor: CupertinoColors.systemBackground.resolveFrom(
                  context,
                ),
                activeColor: CupertinoTheme.of(context).primaryColor,
                inactiveColor: CupertinoColors.secondaryLabel.resolveFrom(
                  context,
                ),
                border: Border(
                  top: BorderSide(
                    color: CupertinoColors.separator.resolveFrom(context),
                    width: 0.3,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// =============================================================
/// iOS SIDE NAVIGATION
/// =============================================================

class _IOSSideNavigation extends StatelessWidget {
  const _IOSSideNavigation({
    required this.selectedIndex,
    required this.destinations,
    required this.onDestinationSelected,
  });

  final int selectedIndex;
  final List<BottomNavigationBarItem> destinations;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      decoration: BoxDecoration(
        color: CupertinoColors.secondarySystemGroupedBackground.resolveFrom(
          context,
        ),
        border: Border(
          right: BorderSide(
            color: CupertinoColors.separator.resolveFrom(context),
            width: 0.3,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: BootSpace.p3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  'Navigation',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: CupertinoColors.secondaryLabel,
                  ),
                ),
              ),

              ...List.generate(destinations.length, (index) {
                final destination = destinations[index];
                final isSelected = selectedIndex == index;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: CupertinoButton(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    borderRadius: BorderRadius.circular(10),
                    color: isSelected
                        ? CupertinoColors.systemGrey5.resolveFrom(context)
                        : null,
                    onPressed: () => onDestinationSelected(index),
                    child: Row(
                      children: [
                        Icon(
                          isSelected
                              ? (destination.activeIcon as Icon).icon
                              : (destination.icon as Icon).icon,
                          size: 21,
                          color: isSelected
                              ? CupertinoTheme.of(context).primaryColor
                              : CupertinoColors.secondaryLabel.resolveFrom(
                                  context,
                                ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Text(
                            destination.label ?? '',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: isSelected
                                  ? CupertinoColors.label.resolveFrom(context)
                                  : CupertinoColors.secondaryLabel.resolveFrom(
                                      context,
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

/// =============================================================
/// iOS HOME PAGE CONTENT
/// =============================================================

class _IOSHomeContent extends StatelessWidget {
  const _IOSHomeContent({required this.screenWidth, required this.pagePadding});

  final double screenWidth;
  final double pagePadding;

  @override
  Widget build(BuildContext context) {
    final int columns = screenWidth >= 1000
        ? 3
        : screenWidth >= 600
        ? 2
        : 1;

    final colors = CupertinoTheme.of(context);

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
                style: colors.textTheme.navLargeTitleTextStyle.copyWith(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              BootSpace.gap2,

              Text(
                'Your iOS responsive dashboard.',
                style: TextStyle(
                  fontSize: 15,
                  color: CupertinoColors.secondaryLabel.resolveFrom(context),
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
                  _IOSDashboardCard(
                    title: 'Dashboard',
                    subtitle: 'Overview of your application',
                    icon: CupertinoIcons.square_grid_2x2,
                  ),
                  _IOSDashboardCard(
                    title: 'Notifications',
                    subtitle: 'Check your latest notifications',
                    icon: CupertinoIcons.bell,
                  ),
                  _IOSDashboardCard(
                    title: 'Profile',
                    subtitle: 'Manage your personal information',
                    icon: CupertinoIcons.person_crop_circle,
                  ),
                  _IOSDashboardCard(
                    title: 'Settings',
                    subtitle: 'Customize your application',
                    icon: CupertinoIcons.gear,
                  ),
                ],
              ),

              BootSpace.gap4,

              // Additional information section.
              Text(
                'Application Information',
                style: colors.textTheme.navTitleTextStyle.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),

              BootSpace.gap3,

              _IOSInformationCard(
                icon: CupertinoIcons.device_phone_portrait,
                title: 'Current Platform',
                subtitle: 'iOS',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// =============================================================
/// iOS DASHBOARD CARD
/// =============================================================

class _IOSDashboardCard extends StatelessWidget {
  const _IOSDashboardCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final primaryColor = CupertinoTheme.of(context).primaryColor;

    return Container(
      decoration: BoxDecoration(
        color: CupertinoColors.secondarySystemGroupedBackground.resolveFrom(
          context,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      padding: BootSpace.p3,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 32, color: primaryColor),

          BootSpace.gap3,

          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),

          BootSpace.gap1,

          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: CupertinoColors.secondaryLabel.resolveFrom(context),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

/// =============================================================
/// iOS INFORMATION CARD
/// =============================================================

class _IOSInformationCard extends StatelessWidget {
  const _IOSInformationCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: CupertinoColors.secondarySystemGroupedBackground.resolveFrom(
          context,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: BootSpace.p3,
        child: Row(
          children: [
            Icon(
              icon,
              size: 25,
              color: CupertinoTheme.of(context).primaryColor,
            ),

            BootSpace.gap3,

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  BootSpace.gap1,

                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: CupertinoColors.secondaryLabel.resolveFrom(
                        context,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              CupertinoIcons.checkmark_circle_fill,
              color: CupertinoTheme.of(context).primaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
