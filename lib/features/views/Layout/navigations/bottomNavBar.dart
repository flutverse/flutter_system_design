import 'package:flutter/material.dart';
import '../../../models/navigation_models.dart';

class AppBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  const AppBottomNavBar({super.key, required this.selectedIndex, required this.onSelected});

  @override
  Widget build(BuildContext context) => NavigationBar(
    selectedIndex: selectedIndex,
    onDestinationSelected: onSelected,
    destinations: [for (final tab in appTabs) NavigationDestination(icon: Icon(tab.icon), label: tab.label)],
  );
}
