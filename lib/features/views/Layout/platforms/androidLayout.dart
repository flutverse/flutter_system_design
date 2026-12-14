import 'package:flutter/material.dart';
import '../component/navigations/material/materialNavigation.dart';

/// Android: Material 3 shell. Phone uses bottom navigation; tablets use a rail.
class AndroidLayout extends StatefulWidget {
  const AndroidLayout({super.key});
  @override
  State<AndroidLayout> createState() => _AndroidLayoutState();
}

class _AndroidLayoutState extends State<AndroidLayout> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  int _tab = 0;
  bool _railExpanded = false;
  void _select(int value) => setState(() => _tab = value);
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final width = c.maxWidth;
      final phone = width < 600;
      final tablet = width >= 600;
      return Scaffold(
        key: _scaffoldKey,
        appBar: DemoAppBar(
          onChat: () => _scaffoldKey.currentState?.openEndDrawer(),
        ),
        drawer: const DemoLeftDrawer(),
        endDrawer: const DemoChatDrawer(),
        body: Row(
          children: [
            if (tablet)
              DemoSideRailSM(
                selectedIndex: _tab,
                onSelected: _select,
                extended: _railExpanded,
                onToggle: () => setState(() => _railExpanded = !_railExpanded),
              ),
            Expanded(child: DemoTabContent(selectedIndex: _tab)),
          ],
        ),
        bottomNavigationBar: phone
            ? DemoBottomNavigation(selectedIndex: _tab, onSelected: _select)
            : null,
      );
    },
  );
}
