import 'package:flutter/material.dart';
import '../component/navigations/material/materialNavigation.dart';

/// macOS desktop: desktop toolbar with collapsible navigation sidebar.
class MacLayout extends StatefulWidget {
  const MacLayout({super.key});
  @override
  State<MacLayout> createState() => _MacLayoutState();
}

class _MacLayoutState extends State<MacLayout> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _tab = 0;
  bool _expanded = true;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final narrow = c.maxWidth < 850;
      return Scaffold(
        key: _scaffoldKey,
        drawer: const DemoLeftDrawer(),
        endDrawer: const DemoChatDrawer(),
        body: SafeArea(
          child: Column(
            children: [
              DemoAppBar(
                onChat: () => _scaffoldKey.currentState?.openEndDrawer(),
              ),
              Expanded(
                child: Row(
                  children: [
                    if (!narrow)
                      DemoSideRailLG(
                        selectedIndex: _tab,
                        onSelected: (v) => setState(() => _tab = v),
                        expanded: _expanded,
                        onToggle: () => setState(() => _expanded = !_expanded),
                      ),
                    Expanded(
                      child: Column(
                        children: [
                          if (narrow)
                            DemoTopNavigation(
                              selectedIndex: _tab,
                              onSelected: (v) => setState(() => _tab = v),
                            ),
                          Expanded(child: DemoTabContent(selectedIndex: _tab)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
