import 'package:flutter/material.dart';
import 'package:flutterui/features/views/Layout/component/navigations/material/webDrawer.dart';
import '../component/navigations/material/materialNavigation.dart';
import '../../../../tools/design_system/responsive.dart';

// import '../../Layout/component/navigations/material/sideRailLG.dart';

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
  Widget build(BuildContext context) {
    final screen = context.screen;

    final wide = screen.xl;
    final medium = screen.md && !screen.xl;
    final small = screen.width < BootBreakpoints.md;

    return Scaffold(
      key: _scaffoldKey,
      drawer: small
          ? DemoWebDrawer(
              selectedIndex: _tab,
              onTabSelected: (index) {
                setState(() => _tab = index);
              },
            )
          : null,
      endDrawer: const DemoChatDrawer(),
      appBar: DemoAppBar(
        onChat: () => _scaffoldKey.currentState?.openEndDrawer(),
      ),
      body: Column(
        children: [
          // DemoTopNavigation(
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
  }
}
