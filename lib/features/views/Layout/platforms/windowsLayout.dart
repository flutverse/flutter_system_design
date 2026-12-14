import 'package:flutter/material.dart';
import '../component/navigations/material/materialNavigation.dart';

/// Windows desktop: collapsible left sidebar, command bar and optional chat drawer.
class WindowsLayout extends StatefulWidget {
  const WindowsLayout({super.key});
  @override
  State<WindowsLayout> createState() => _WindowsLayoutState();
}

class _WindowsLayoutState extends State<WindowsLayout> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _tab = 0;
  bool _expanded = true;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final narrow = c.maxWidth < 900;
      return Scaffold(
        key: _scaffoldKey,
        drawer: const DemoLeftDrawer(),
        endDrawer: const DemoChatDrawer(),
        appBar: DemoAppBar(
          onChat: () => _scaffoldKey.currentState?.openEndDrawer(),
        ),
        body: Row(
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
      );
    },
  );
}
