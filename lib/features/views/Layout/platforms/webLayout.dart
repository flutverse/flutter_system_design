import 'package:flutter/material.dart';
import '../component/navigations/material/materialNavigation.dart';

/// Web: horizontal top navigation, dashboard toolbar and collapsible desktop sidebar on wide screens.
class WebLayout extends StatefulWidget {
  const WebLayout({super.key});
  @override
  State<WebLayout> createState() => _WebLayoutState();
}

class _WebLayoutState extends State<WebLayout> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _tab = 0;
  bool _expanded = true;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final wide = c.maxWidth >= 1150;
      final medium = c.maxWidth >= 700 && c.maxWidth < 1150;
      return Scaffold(
        key: _scaffoldKey,
        drawer: const DemoLeftDrawer(),
        endDrawer: const DemoChatDrawer(),
        appBar: DemoAppBar(
          onChat: () => _scaffoldKey.currentState?.openEndDrawer(),
        ),
        body: Column(
          children: [
            // // DemoTopNavigation(
            //   selectedIndex: _tab,
            //   onSelected: (v) => setState(() => _tab = v),
            // ),
            Expanded(
              child: Row(
                children: [
                  if (wide)
                    DemoSideRailLG(
                      selectedIndex: _tab,
                      onSelected: (v) => setState(() => _tab = v),
                      expanded: _expanded,
                      onToggle: () => setState(() => _expanded = !_expanded),
                    )
                  else if (medium)
                    DemoSideRailSM(
                      selectedIndex: _tab,
                      onSelected: (v) => setState(() => _tab = v),
                      extended: false,
                      onToggle: () => setState(() => _expanded = !_expanded),
                    ),
                  Expanded(child: DemoTabContent(selectedIndex: _tab)),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}
