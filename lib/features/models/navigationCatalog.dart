import 'package:flutter/material.dart';
import '../views/Layout/component/tabs/home.dart';
import '../views/Layout/component/tabs/tabOne.dart';
import '../views/Layout/component/tabs/tabTwo.dart';
import '../views/Layout/component/tabs/tabThree.dart';
import '../views/Layout/component/tabs/tabFour.dart';
import '../../config/app/routing.dart';

class AppTabItem {
  final String label;
  final IconData icon;
  final WidgetBuilder builder;
  const AppTabItem(this.label, this.icon, this.builder);
}

const List<AppTabItem> appTabItems = [
  AppTabItem('Home', Icons.home_outlined, _home),
  AppTabItem('Tab One', Icons.dashboard_outlined, _tabOne),
  AppTabItem('Tab Two', Icons.analytics_outlined, _tabTwo),
  AppTabItem('Tab Three', Icons.folder_open_outlined, _tabThree),
  AppTabItem('Tab Four', Icons.widgets_outlined, _tabFour),
];
Widget _home(BuildContext context) => const ResponsiveHome();
Widget _tabOne(BuildContext context) => const TabOne();
Widget _tabTwo(BuildContext context) => const TabTwo();
Widget _tabThree(BuildContext context) => const TabThree();
Widget _tabFour(BuildContext context) => const TabFour();

class AppPageItem {
  final String label;
  final IconData icon;
  final String route;
  const AppPageItem(this.label, this.icon, this.route);
}

const List<AppPageItem> appPageItems = [
  AppPageItem('Profile', Icons.person_outline, AppRoutes.profile),
  AppPageItem(
    'Notifications',
    Icons.notifications_none,
    AppRoutes.notification,
  ),
  AppPageItem('Settings', Icons.settings_outlined, AppRoutes.settings),
  AppPageItem('About', Icons.info_outline, AppRoutes.about),
  AppPageItem('Contact', Icons.contact_support_outlined, AppRoutes.contact),
  AppPageItem('Help', Icons.help_outline, AppRoutes.help),
  AppPageItem(
    'Privacy Policy',
    Icons.privacy_tip_outlined,
    AppRoutes.privacyPolicy,
  ),
  AppPageItem(
    'Terms & Conditions',
    Icons.description_outlined,
    AppRoutes.termsConditions,
  ),
];
