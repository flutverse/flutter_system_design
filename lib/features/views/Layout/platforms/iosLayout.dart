import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Brightness, Theme;
import '../../../../tools/design_system/theme.dart';
import '../../../../config/app/routing.dart';
import '../../../models/navigationCatalog.dart';
import '../../Layout/component/navigations/cupertinoNavigation.dart';

class IOSLayout extends StatefulWidget {
  const IOSLayout({super.key});

  @override
  State<IOSLayout> createState() => _IOSLayoutState();
}

class _IOSLayoutState extends State<IOSLayout> {
  int _selectedTab = 0;
  bool _showPages = false;

  void _selectTab(int index) {
    setState(() {
      _selectedTab = index;
      _showPages = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isPhone = constraints.maxWidth < 700;

        // Read the actual active brightness from the application theme.
        final isDark = Theme.of(context).brightness == Brightness.dark;

        return CupertinoPageScaffold(
          backgroundColor: CupertinoColors.systemGroupedBackground.resolveFrom(
            context,
          ),

          navigationBar: CupertinoNavigationBar(
            middle: const Text('Demo Software'),

            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Theme control
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    themeController.toggleTheme(
                      currentBrightness: isDark
                          ? Brightness.dark
                          : Brightness.light,
                    );
                  },
                  child: Icon(
                    isDark ? CupertinoIcons.sun_max : CupertinoIcons.moon,
                  ),
                ),

                // Profile
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Navigator.of(
                      context,
                      rootNavigator: true,
                    ).pushNamed(AppRoutes.profile);
                  },
                  child: const Icon(CupertinoIcons.person_crop_circle),
                ),

                // Notifications
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    Navigator.of(
                      context,
                      rootNavigator: true,
                    ).pushNamed(AppRoutes.notification);
                  },
                  child: const Icon(CupertinoIcons.bell),
                ),

                // Chat
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    showCupertinoModalPopup<void>(
                      context: context,
                      builder: (_) => const DemoCupertinoChat(),
                    );
                  },
                  child: const Icon(CupertinoIcons.chat_bubble),
                ),
              ],
            ),
          ),

          child: SafeArea(
            top: false,
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      if (!isPhone)
                        Container(
                          width: 230,
                          color: CupertinoColors
                              .secondarySystemGroupedBackground
                              .resolveFrom(context),
                          child: SafeArea(
                            child: ListView(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              children: [
                                const Padding(
                                  padding: EdgeInsets.fromLTRB(18, 12, 12, 8),
                                  child: Text(
                                    'TABS',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                for (var i = 0; i < appTabItems.length; i++)
                                  CupertinoButton(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                    onPressed: () => _selectTab(i),
                                    child: Row(
                                      children: [
                                        Icon(
                                          i == _selectedTab
                                              ? CupertinoIcons.circle_fill
                                              : CupertinoIcons.circle,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            appTabItems[i].label,
                                            style: TextStyle(
                                              color: CupertinoColors.label
                                                  .resolveFrom(context),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                const Padding(
                                  padding: EdgeInsets.fromLTRB(18, 20, 12, 8),
                                  child: Text(
                                    'PAGES',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                CupertinoButton(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _showPages = true;
                                    });
                                  },
                                  child: Row(
                                    children: [
                                      const Icon(CupertinoIcons.list_bullet),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          'All pages',
                                          style: TextStyle(
                                            color: CupertinoColors.label
                                                .resolveFrom(context),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                for (final page in appPageItems)
                                  CupertinoButton(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 10,
                                    ),
                                    onPressed: () {
                                      Navigator.of(
                                        context,
                                        rootNavigator: true,
                                      ).pushNamed(page.route);
                                    },
                                    child: Row(
                                      children: [
                                        const Icon(CupertinoIcons.doc_text),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            page.label,
                                            style: TextStyle(
                                              color: CupertinoColors.label
                                                  .resolveFrom(context),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),

                      Expanded(
                        child: _showPages
                            ? const DemoCupertinoPageList()
                            : SingleChildScrollView(
                                padding: const EdgeInsets.all(18),
                                child: appTabItems[_selectedTab].builder(
                                  context,
                                ),
                              ),
                      ),
                    ],
                  ),
                ),

                // Native iPhone tab bar
                if (isPhone)
                  DemoCupertinoTabBar(
                    selectedIndex: _selectedTab,
                    onSelected: _selectTab,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
