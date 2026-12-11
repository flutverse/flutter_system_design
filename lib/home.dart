import 'package:flutter/material.dart';

import 'theme/flutter_boot_theme.dart';
import 'models/info_destination.dart';
import 'models/nav_item.dart';
import 'pages/explore_page.dart';
import 'pages/home_page.dart';
import 'pages/notifications_page.dart';
import 'pages/profile_page.dart';
import 'pages/settings_page.dart';
import 'widgets/responsive_helper.dart';
import 'widgets/app_drawer.dart';
import 'widgets/bottom_nav.dart';
import 'widgets/nav_rail.dart';
import 'widgets/top_nav.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  static const List<Widget> _pages = [
    HomePage(),
    ExplorePage(),
    NotificationsPage(),
    ProfilePage(),
    SettingsPage(),
  ];

  int _selectedIndex = 0;

  void _selectPage(int index) {
    if (index != _selectedIndex) setState(() => _selectedIndex = index);
  }

  void _openInformationPage(
    WidgetBuilder builder, {
    bool afterDrawerCloses = false,
  }) {
    void open() {
      if (mounted) {
        Navigator.of(context).push(MaterialPageRoute<void>(builder: builder));
      }
    }

    if (afterDrawerCloses) {
      WidgetsBinding.instance.addPostFrameCallback((_) => open());
    } else {
      open();
    }
  }

  @override
  Widget build(BuildContext context) {
    final responsive = ResponsiveHelper(context);
    final useRail =
        responsive.isDesktopPlatform ||
        responsive.isMedium ||
        (responsive.isWeb && responsive.isLarge);
    final useTopNavigation = responsive.isWeb && !responsive.isSmall;
    final useBottomNavigation =
        responsive.isSmall && !responsive.isDesktopPlatform;

    return Scaffold(
      appBar: useTopNavigation
          ? TopNavigation(
              onPageSelected: _openInformationPage,
              actions: const [
                SizedBox(width: 8),
                ThemeToggleButton(),
              ],
            )
          : AppBar(
              title: Text(kNavItems[_selectedIndex].label),
              actions: [
                if (responsive.isDesktopPlatform)
                  for (final destination in kInfoDestinations)
                    IconButton(
                      tooltip: destination.label,
                      icon: Icon(destination.icon),
                      onPressed: () =>
                          _openInformationPage(destination.pageBuilder),
                    ),
                const ThemeToggleButton(),
                const SizedBox(width: 4),
              ],
            ),
      drawer: useBottomNavigation
          ? AppDrawer(
              onPageSelected: (builder) =>
                  _openInformationPage(builder, afterDrawerCloses: true),
            )
          : null,
      body: useRail
          ? Row(
              children: [
                NavRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _selectPage,
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: IndexedStack(index: _selectedIndex, children: _pages),
                ),
              ],
            )
          : IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: useBottomNavigation
          ? BottomNavigation(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _selectPage,
            )
          : null,
    );
  }
}
