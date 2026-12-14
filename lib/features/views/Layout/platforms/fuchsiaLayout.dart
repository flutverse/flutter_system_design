import 'package:flutter/material.dart';
import '../component/navigations/material/materialNavigation.dart';

/// Fuchsia: Material navigation with a compact-to-expanded responsive rail.
class FuchsiaLayout extends StatefulWidget {
  const FuchsiaLayout({super.key});
  @override
  State<FuchsiaLayout> createState() => _FuchsiaLayoutState();
}

class _FuchsiaLayoutState extends State<FuchsiaLayout> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _tab = 0;
  bool _expanded = true;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final compact = c.maxWidth < 650;
      return Scaffold(
        key: _scaffoldKey,
        appBar: DemoAppBar(
          onChat: () => _scaffoldKey.currentState?.openEndDrawer(),
        ),
        drawer: const DemoLeftDrawer(),
        endDrawer: const DemoChatDrawer(),
        body: Row(
          children: [
            if (!compact)
              DemoSideRailSM(
                selectedIndex: _tab,
                onSelected: (v) => setState(() => _tab = v),
                extended: _expanded,
                onToggle: () => setState(() => _expanded = !_expanded),
              ),
            Expanded(child: DemoTabContent(selectedIndex: _tab)),
          ],
        ),
        bottomNavigationBar: compact
            ? DemoBottomNavigation(
                selectedIndex: _tab,
                onSelected: (v) => setState(() => _tab = v),
              )
            : null,
      );
    },
  );
}
