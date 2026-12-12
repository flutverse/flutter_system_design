import 'package:flutter/material.dart';
import 'package:flutterui/models/nav_item.dart';

/// Bottom navigation used on small (mobile) screens.
class BottomNavigation extends StatelessWidget {
  const BottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.items = kNavItems,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<NavItem> items;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
      destinations: [
        for (final NavItem item in items)
          NavigationDestination(
            icon: Icon(item.icon),
            selectedIcon: Icon(item.selectedIcon),
            label: item.label,
          ),
      ],
    );
  }
}
