import 'package:flutter/material.dart';
import '../../../../config/app/routing.dart';
import '../../../models/navigation_models.dart';


class AppSideRailLG extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool extended;
  final VoidCallback onToggle;
  const AppSideRailLG({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    required this.extended,
    required this.onToggle,
  });
  static const pages = <AppPageLink>[
    AppPageLink('Profile', Icons.account_circle_outlined, AppRoutes.profile),
    AppPageLink(
      'Notifications',
      Icons.notifications_none,
      AppRoutes.notification,
    ),
    AppPageLink('About', Icons.info_outline, AppRoutes.about),
    AppPageLink('Contact', Icons.contact_support_outlined, AppRoutes.contact),
    AppPageLink('Help', Icons.help_outline, AppRoutes.help),
    AppPageLink('Settings', Icons.settings_outlined, AppRoutes.settings),
    AppPageLink(
      'Privacy policy',
      Icons.privacy_tip_outlined,
      AppRoutes.privacyPolicy,
    ),
    AppPageLink(
      'Terms & conditions',
      Icons.description_outlined,
      AppRoutes.termsConditions,
    ),
  ];
  @override
  Widget build(BuildContext context) => SizedBox(
    width: extended ? 250 : 82,
    child: Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            onPressed: onToggle,
            icon: Icon(extended ? Icons.chevron_left : Icons.chevron_right),
            tooltip: 'Collapse/expand navigation',
          ),
        ),
        Expanded(
          child: ListView(
            children: [
              for (var i = 0; i < appTabs.length; i++)
                Tooltip(
                  message: appTabs[i].label,
                  child: ListTile(
                    selected: selectedIndex == i,
                    leading: Icon(appTabs[i].icon),
                    title: extended ? Text(appTabs[i].label) : null,
                    onTap: () => onSelected(i),
                  ),
                ),
              const Divider(),
              for (final page in pages)
                Tooltip(
                  message: page.label,
                  child: ListTile(
                    leading: Icon(page.icon),
                    title: extended ? Text(page.label) : null,
                    onTap: () => Navigator.pushNamed(context, page.route),
                  ),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}
