import 'package:flutter/material.dart';

import '../../../../../models/navigationCatalog.dart';

class DemoWebDrawer extends StatelessWidget {
  const DemoWebDrawer({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Demo Software',
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            // TABS
            const ListTile(
              title: Text(
                'TABS',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            for (int i = 0; i < appTabItems.length; i++)
              ListTile(
                leading: Icon(appTabItems[i].icon),
                title: Text(appTabItems[i].label),
                selected: selectedIndex == i,
                onTap: () {
                  Navigator.pop(context);
                  onTabSelected(i);
                },
              ),

            const Divider(),

            // PAGES
            const ListTile(
              title: Text(
                'PAGES',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),

            for (final page in appPageItems)
              ListTile(
                leading: Icon(page.icon),
                title: Text(page.label),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, page.route);
                },
              ),
          ],
        ),
      ),
    );
  }
}
