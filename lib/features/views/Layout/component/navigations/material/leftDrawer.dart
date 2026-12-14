import 'package:flutter/material.dart';
import '../../../../../models/navigationCatalog.dart';

class DemoLeftDrawer extends StatelessWidget {
  const DemoLeftDrawer({super.key});
  @override
  Widget build(BuildContext context) => Drawer(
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
          const ListTile(
            title: Text('PAGES', style: TextStyle(fontWeight: FontWeight.bold)),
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
