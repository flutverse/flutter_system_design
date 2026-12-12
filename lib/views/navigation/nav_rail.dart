import 'package:flutter/material.dart';
import 'package:flutterui/models/nav_item.dart';

/// Side navigation rail used on web / desktop / tablet screens.
class NavRail extends StatelessWidget {
  const NavRail({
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
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return NavigationRail(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      labelType: NavigationRailLabelType.none,
      minWidth: 72,
      backgroundColor: scheme.surface,
      destinations: [
        for (final NavItem item in items)
          NavigationRailDestination(
            icon: Icon(item.icon),
            selectedIcon: Icon(item.selectedIcon),
            label: Text(item.label),
          ),
      ],
    );
  }
}
