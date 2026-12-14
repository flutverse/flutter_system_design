import 'package:flutter/material.dart';
import '../../../../config/app/routing.dart';
import '../../../models/navigation_models.dart';

class AppSideRailSM extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool extended;
  final VoidCallback onToggle;
  const AppSideRailSM({super.key, required this.selectedIndex, required this.onSelected, required this.extended, required this.onToggle});
  static const pages = <AppPageLink>[
    AppPageLink('Profile', Icons.account_circle_outlined, AppRoutes.profile),
    AppPageLink('Notifications', Icons.notifications_none, AppRoutes.notification),
    AppPageLink('About', Icons.info_outline, AppRoutes.about),
    AppPageLink('Contact', Icons.contact_support_outlined, AppRoutes.contact),
    AppPageLink('Help', Icons.help_outline, AppRoutes.help),
    AppPageLink('Settings', Icons.settings_outlined, AppRoutes.settings),
    AppPageLink('Privacy', Icons.privacy_tip_outlined, AppRoutes.privacyPolicy),
    AppPageLink('Terms', Icons.description_outlined, AppRoutes.termsConditions),
  ];
  @override
  Widget build(BuildContext context) => NavigationRail(
    selectedIndex: selectedIndex, extended: extended,
    labelType: extended ? null : NavigationRailLabelType.all,
    leading: IconButton(tooltip: extended ? 'Collapse navigation' : 'Expand navigation',
      onPressed: onToggle, icon: Icon(extended ? Icons.menu_open : Icons.menu)),
    destinations: [
      for (final tab in appTabs) NavigationRailDestination(icon: Icon(tab.icon), label: Text(tab.label)),
      const NavigationRailDestination(icon: Icon(Icons.more_horiz), label: Text('Pages')),
      for (final page in pages) NavigationRailDestination(icon: Icon(page.icon), label: Text(page.label)),
    ],
    onDestinationSelected: (index) {
      if (index < appTabs.length) { onSelected(index); return; }
      final pageIndex = index - appTabs.length - 1;
      if (pageIndex >= 0 && pageIndex < pages.length) Navigator.pushNamed(context, pages[pageIndex].route);
    },
  );
}
