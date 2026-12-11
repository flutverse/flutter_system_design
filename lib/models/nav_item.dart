import 'package:flutter/material.dart';

/// A single navigation destination shared by every navigation widget
/// (bottom bar, rail, top bar, and drawer).
class NavItem {
  const NavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// The 5 destinations used across the whole app.
const List<NavItem> kNavItems = [
  NavItem(label: 'Home', icon: Icons.home_outlined, selectedIcon: Icons.home),
  NavItem(
    label: 'Explore',
    icon: Icons.explore_outlined,
    selectedIcon: Icons.explore,
  ),
  NavItem(
    label: 'Notifications',
    icon: Icons.notifications_outlined,
    selectedIcon: Icons.notifications,
  ),
  NavItem(
    label: 'Profile',
    icon: Icons.person_outline,
    selectedIcon: Icons.person,
  ),
  NavItem(
    label: 'Settings',
    icon: Icons.settings_outlined,
    selectedIcon: Icons.settings,
  ),
];
