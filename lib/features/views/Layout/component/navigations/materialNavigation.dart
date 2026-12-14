import 'package:flutter/material.dart';

import '../../../../../config/app/routing.dart';
import '../../../../../tools/design_system/theme.dart';
import '../../../../models/navigationCatalog.dart';

// ============================================================
// APP BAR
// ============================================================

class DemoAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onChat;

  const DemoAppBar({super.key, required this.onChat});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AppBar(
      title: const Text(
        'Demo Software',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
      actions: [
        IconButton(
          tooltip: 'Toggle theme',
          icon: Icon(
            isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
          ),
          onPressed: () {
            themeController.toggleTheme(
              currentBrightness: Theme.of(context).brightness,
            );
          },
        ),

        IconButton(
          tooltip: 'Profile',
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.profile);
          },
          icon: const Icon(Icons.account_circle_outlined),
        ),

        IconButton(
          tooltip: 'Notifications',
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.notification);
          },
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
}

// ============================================================
// BOTTOM NAVIGATION
// ============================================================

class DemoBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const DemoBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onSelected,
      destinations: [
        for (final tab in appTabItems)
          NavigationDestination(icon: Icon(tab.icon), label: tab.label),
      ],
    );
  }
}

// ============================================================
// LEFT DRAWER
// ============================================================

class DemoLeftDrawer extends StatelessWidget {
  const DemoLeftDrawer({super.key});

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

// ============================================================
// RIGHT CHAT DRAWER
// ============================================================

class DemoChatDrawer extends StatefulWidget {
  const DemoChatDrawer({super.key});

  @override
  State<DemoChatDrawer> createState() => _DemoChatDrawerState();
}

class _DemoChatDrawerState extends State<DemoChatDrawer> {
  final TextEditingController _input = TextEditingController();

  final List<String> _messages = [
    'Hello! Welcome to Demo Software. How can I help?',
  ];

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _send() {
    final text = _input.text.trim();

    if (text.isEmpty) return;

    setState(() {
      _messages.add(text);
      _input.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 350,
      child: SafeArea(
        child: Column(
          children: [
            ListTile(
              title: const Text(
                'Chat',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              leading: const Icon(Icons.forum_outlined),
              trailing: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            const Divider(height: 1),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(14),
                children: [
                  for (var i = 0; i < _messages.length; i++)
                    Align(
                      alignment: i.isEven
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        constraints: const BoxConstraints(maxWidth: 260),
                        decoration: BoxDecoration(
                          color: i.isEven
                              ? Theme.of(
                                  context,
                                ).colorScheme.surfaceContainerHighest
                              : Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(_messages[i]),
                      ),
                    ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      onSubmitted: (_) => _send(),
                      decoration: const InputDecoration(
                        hintText: 'Write a message',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),

                  IconButton(onPressed: _send, icon: const Icon(Icons.send)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// KEEP YOUR EXISTING SIDEBAR AND TOP NAVIGATION CLASSES
// ============================================================

// Keep these existing classes from your previous file:
// DemoSideRailSM
// DemoSideRailLG
// DemoTopNavigation
// DemoTabContent
