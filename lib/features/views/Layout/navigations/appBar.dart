import 'package:flutter/material.dart';
import '../../../../tools/design_system/theme.dart';
import '../../../../config/app/routing.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onChat;
  final String softwareName;
  const AppHeader({super.key, required this.onChat, this.softwareName = 'Demo Software'});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) => AppBar(
    leading: Builder(builder: (context) => IconButton(tooltip: 'Open pages', icon: const Icon(Icons.menu), onPressed: () => Scaffold.of(context).openDrawer())),
    titleSpacing: 12,
    title: Text(softwareName, style: const TextStyle(fontWeight: FontWeight.w700)),
    actions: [
      IconButton(
        tooltip: 'Toggle theme',
        icon: Icon(Theme.of(context).brightness == Brightness.dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
        onPressed: themeController.toggleTheme,
      ),
      IconButton(tooltip: 'Profile', icon: const Icon(Icons.account_circle_outlined),
        onPressed: () => Navigator.pushNamed(context, AppRoutes.profile)),
      IconButton(tooltip: 'Notifications', icon: const Icon(Icons.notifications_none),
        onPressed: () => Navigator.pushNamed(context, AppRoutes.notification)),
      IconButton(tooltip: 'Open chat', icon: const Icon(Icons.chat_bubble_outline), onPressed: onChat),
      const SizedBox(width: 8),
    ],
  );
}
