import 'package:flutter/material.dart';
import '../../../models/navigation_models.dart';

class AppTopNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  const AppTopNav({super.key, required this.selectedIndex, required this.onSelected});
  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surface,
    child: SizedBox(height: 58, child: Row(children: [
      const SizedBox(width: 16),
      for (var i = 0; i < appTabs.length; i++)
        Padding(padding: const EdgeInsets.symmetric(horizontal: 3),
          child: TextButton.icon(
            onPressed: () => onSelected(i),
            icon: Icon(appTabs[i].icon, size: 18),
            label: Text(appTabs[i].label),
            style: TextButton.styleFrom(
              foregroundColor: selectedIndex == i ? Theme.of(context).colorScheme.primary : null,
              backgroundColor: selectedIndex == i ? Theme.of(context).colorScheme.primaryContainer : null,
            ),
          )),
    ])),
  );
}
