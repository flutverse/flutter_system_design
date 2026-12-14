import 'package:flutter/material.dart';
import '../../../../config/app/routing.dart';
import '../../../models/navigation_models.dart';

class AppLeftDrawer extends StatelessWidget {
  const AppLeftDrawer({super.key});
  static const pages = <AppPageLink>[
    AppPageLink('Profile', Icons.account_circle_outlined, AppRoutes.profile),
    AppPageLink('Notifications', Icons.notifications_none, AppRoutes.notification),
    AppPageLink('About', Icons.info_outline, AppRoutes.about),
    AppPageLink('Contact', Icons.contact_support_outlined, AppRoutes.contact),
    AppPageLink('Help', Icons.help_outline, AppRoutes.help),
    AppPageLink('Settings', Icons.settings_outlined, AppRoutes.settings),
    AppPageLink('Privacy policy', Icons.privacy_tip_outlined, AppRoutes.privacyPolicy),
    AppPageLink('Terms & conditions', Icons.description_outlined, AppRoutes.termsConditions),
  ];

  @override
  Widget build(BuildContext context) => Drawer(
    child: SafeArea(child: ListView(padding: EdgeInsets.zero, children: [
      const DrawerHeader(child: Align(alignment: Alignment.bottomLeft,
        child: Text('Navigation', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)))),
      for (final page in pages) ListTile(
        leading: Icon(page.icon), title: Text(page.label),
        onTap: () { Navigator.pop(context); Navigator.pushNamed(context, page.route); },
      ),
    ])),
  );
}
