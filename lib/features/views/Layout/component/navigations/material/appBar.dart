import 'package:flutter/material.dart';
import '../../../../../../config/app/routing.dart';
import '../../../../../../tools/design_system/theme.dart';

// import '../../../../../models/navigationCatalog.dart';

class DemoAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onChat;
  const DemoAppBar({super.key, required this.onChat});
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) => AppBar(
    backgroundColor: Colors.teal,
    title: const Text(
      'Demo Software',
      style: TextStyle(fontWeight: FontWeight.w700),
    ),
    actions: [
      IconButton(
        tooltip: 'Toggle theme',
        onPressed: themeController.toggleTheme,
        icon: Icon(
          Theme.of(context).brightness == Brightness.dark
              ? Icons.light_mode_outlined
              : Icons.dark_mode_outlined,
        ),
      ),
      IconButton(
        tooltip: 'Profile',
        onPressed: () => Navigator.pushNamed(context, AppRoutes.profile),
        icon: const Icon(Icons.account_circle_outlined),
      ),
      IconButton(
        tooltip: 'Notifications',
        onPressed: () => Navigator.pushNamed(context, AppRoutes.notification),
        icon: const Icon(Icons.notifications_none),
      ),
      IconButton(
        tooltip: 'Chat',
        onPressed: onChat,
        icon: const Icon(Icons.chat_bubble_outline),
      ),
      const SizedBox(width: 8),
    ],
  );
}
