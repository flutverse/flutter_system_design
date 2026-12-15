import 'package:flutter/material.dart';
import '../../../../../models/navigationCatalog.dart';

class DemoBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  const DemoBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });
  @override
  Widget build(BuildContext context) => NavigationBar(
    backgroundColor: Colors.teal,
    selectedIndex: selectedIndex,
    onDestinationSelected: onSelected,
    destinations: [
      for (final tab in appTabItems)
        NavigationDestination(icon: Icon(tab.icon), label: tab.label),
    ],
  );
}

class DemoTabContent extends StatelessWidget {
  final int selectedIndex;
  const DemoTabContent({super.key, required this.selectedIndex});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(10),
    child: appTabItems[selectedIndex].builder(context),
  );
}
