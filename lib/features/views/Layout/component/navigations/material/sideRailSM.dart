import 'package:flutter/material.dart';
import '../../../../../models/navigationCatalog.dart';

class DemoSideRailSM extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool extended;
  final VoidCallback onToggle;
  const DemoSideRailSM({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    required this.extended,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
    width: extended ? 238 : 82,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          right: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              tooltip: extended ? 'Collapse navigation' : 'Expand navigation',
              onPressed: onToggle,
              icon: Icon(extended ? Icons.menu_open : Icons.menu),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                for (var i = 0; i < appTabItems.length; i++)
                  ListTile(
                    dense: true,
                    selected: selectedIndex == i,
                    leading: Icon(appTabItems[i].icon),
                    title: extended ? Text(appTabItems[i].label) : null,
                    onTap: () => onSelected(i),
                  ),
                const Divider(),
                for (final page in appPageItems)
                  ListTile(
                    dense: true,
                    leading: Icon(page.icon),
                    title: extended
                        ? Text(
                            page.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        : null,
                    onTap: () => Navigator.pushNamed(context, page.route),
                  ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
