import 'package:flutter/material.dart';
import 'package:flutterui/controllers/home_controller.dart';
import 'package:flutterui/models/info_destination.dart';
import 'package:flutterui/models/nav_item.dart';
import 'package:flutterui/views/navigation/bottom_nav.dart';
import 'package:flutterui/views/navigation/left_drawer.dart';
import 'package:flutterui/views/navigation/nav_rail.dart';
import 'package:flutterui/views/navigation/top_nav.dart';
import 'package:flutterui/views/pages/pageOne.dart';
import 'package:flutterui/views/pages/home_page.dart';
import 'package:flutterui/views/pages/pageTwo.dart';
import 'package:flutterui/views/pages/profile_page.dart';
import 'package:flutterui/views/pages/settings_page.dart';
import '../design_helper/10.responsive_boot_theme/responsive_boot_theme.dart';
import '../controllers/responsive_helper.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final HomeController _controller;

  static const List<Widget> _pages = [
    HomePage(),
    PageOne(),
    PageTwo(),
    ProfilePage(),
    SettingsPage(),
  ];

  @override
  void initState() {
    super.initState();
    _controller = HomeController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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

    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final selectedIndex = _controller.selectedIndex;
        return Scaffold(
          appBar: useTopNavigation
              ? TopNavigation(
                  onPageSelected: _openInformationPage,
                  actions: const [SizedBox(width: 8), ThemeToggleButton()],
                )
              : AppBar(
                  title: Text(kNavItems[selectedIndex].label),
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
              ? LeftDrawer(
                  onPageSelected: (builder) =>
                      _openInformationPage(builder, afterDrawerCloses: true),
                )
              : null,
          body: useRail
              ? Row(
                  children: [
                    NavRail(
                      selectedIndex: selectedIndex,
                      onDestinationSelected: _controller.selectPage,
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: IndexedStack(
                        index: selectedIndex,
                        children: _pages,
                      ),
                    ),
                  ],
                )
              : IndexedStack(index: selectedIndex, children: _pages),
          bottomNavigationBar: useBottomNavigation
              ? BottomNavigation(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: _controller.selectPage,
                )
              : null,
        );
      },
    );
  }
}
