import 'package:flutter/material.dart';
import '../component/navigations/material/materialNavigation.dart';

/// Linux desktop: independent desktop shell with a persistent, collapsible sidebar.
class LinuxLayout extends StatefulWidget {
  const LinuxLayout({super.key});
  @override
  State<LinuxLayout> createState() => _LinuxLayoutState();
}

class _LinuxLayoutState extends State<LinuxLayout> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _tab = 0;
  bool _expanded = true;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final narrow = c.maxWidth < 820;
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
