import 'package:flutter/material.dart';
import '../navigations/appBar.dart';
import '../navigations/bottomNavBar.dart';
import '../navigations/leftDrawer.dart';
import '../navigations/rightDrawer.dart';
import '../navigations/sideRailSM.dart';
import '../navigations/sideRaimLG.dart';
import '../navigations/topNav.dart';
import '../../../models/navigation_models.dart';

/// Shared responsive shell. Platform files select a presentation profile;
/// this widget keeps navigation behavior and destinations consistent.
class AdaptivePlatformLayout extends StatefulWidget {
  final String platform;
  const AdaptivePlatformLayout({super.key, required this.platform});

  @override
  State<AdaptivePlatformLayout> createState() => _AdaptivePlatformLayoutState();
}

class _AdaptivePlatformLayoutState extends State<AdaptivePlatformLayout> {
  int _tabIndex = 0;
  bool _railExpanded = true;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  bool get _webTopNavigation => widget.platform == 'web';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      final compact = width < 700;
      final medium = width >= 700 && width < 1100;
      final large = width >= 1100;
      final useBottom = compact;
      final useSmallRail = !useBottom && medium;
      final useLargeRail = !useBottom && large && !_webTopNavigation;

      return Scaffold(
        key: _scaffoldKey,
        appBar: AppHeader(onChat: () => _scaffoldKey.currentState?.openEndDrawer()),
        drawer: const AppLeftDrawer(),
        endDrawer: const AppRightDrawer(),
        body: SafeArea(child: Column(children: [
          if (_webTopNavigation && !compact)
            AppTopNav(selectedIndex: _tabIndex, onSelected: _selectTab),
          Expanded(child: Row(children: [
            if (useSmallRail)
              AppSideRailSM(selectedIndex: _tabIndex, onSelected: _selectTab,
                extended: _railExpanded, onToggle: () => setState(() => _railExpanded = !_railExpanded)),
            if (useLargeRail)
              AppSideRailLG(selectedIndex: _tabIndex, onSelected: _selectTab,
                extended: _railExpanded, onToggle: () => setState(() => _railExpanded = !_railExpanded)),
            Expanded(child: _buildTab(context)),
          ])),
        ])),
        bottomNavigationBar: useBottom
            ? AppBottomNavBar(selectedIndex: _tabIndex, onSelected: _selectTab)
            : null,
      );
    });
  }

  void _selectTab(int index) => setState(() => _tabIndex = index);

  Widget _buildTab(BuildContext context) => KeyedSubtree(
    key: ValueKey(_tabIndex),
    child: Builder(builder: appTabs[_tabIndex].builder),
  );
}
