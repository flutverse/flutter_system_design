import 'package:flutter/material.dart';
import '../../../../../models/navigationCatalog.dart';

class DemoSideRailLG extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool expanded;
  final VoidCallback onToggle;
  const DemoSideRailLG({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    required this.expanded,
    required this.onToggle,
  });
  @override
  Widget build(BuildContext context) => AnimatedContainer(
    // color: Colors.teal,
    duration: const Duration(milliseconds: 180),
    width: expanded ? 258 : 78,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      border: Border(right: BorderSide(color: Theme.of(context).dividerColor)),
    ),
    child: Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            tooltip: expanded ? 'Collapse sidebar' : 'Expand sidebar',
            onPressed: onToggle,
            icon: Icon(expanded ? Icons.chevron_left : Icons.chevron_right),
          ),
        ),
        Expanded(
          child: ListView(
            children: [
              for (var i = 0; i < appTabItems.length; i++)
                ListTile(
                  selected: selectedIndex == i,
                  leading: Icon(appTabItems[i].icon),
                  title: expanded ? Text(appTabItems[i].label) : null,
                  onTap: () => onSelected(i),
                ),
              const Divider(),
              for (final page in appPageItems)
                Tooltip(
                  message: page.label,
                  child: ListTile(
                    leading: Icon(page.icon),
                    title: expanded ? Text(page.label) : null,
                    onTap: () => Navigator.pushNamed(context, page.route),
                  ),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}
