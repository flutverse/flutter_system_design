import 'package:flutter/material.dart';
import '../tabs/home.dart';
import '../tabs/tabOne.dart';
import '../tabs/tabTwo.dart';
import '../tabs/tabThree.dart';
import '../tabs/tabFour.dart';

class AppTab {
  final String label;
  final IconData icon;
  final WidgetBuilder builder;
  const AppTab(this.label, this.icon, this.builder);
}

final List<AppTab> appTabs = [
  AppTab('Home', Icons.home_outlined, (_) => const ResponsiveHome()),
  AppTab('Tab One', Icons.dashboard_outlined, (_) => const TabOne()),
  AppTab('Tab Two', Icons.analytics_outlined, (_) => const TabTwo()),
  AppTab('Tab Three', Icons.folder_open_outlined, (_) => const TabThree()),
  AppTab('Tab Four', Icons.widgets_outlined, (_) => const TabFour()),
];

class AppPageLink {
  final String label;
  final IconData icon;
  final String route;
  const AppPageLink(this.label, this.icon, this.route);
}
