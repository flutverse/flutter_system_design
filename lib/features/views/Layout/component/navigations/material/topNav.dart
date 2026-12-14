import 'package:flutter/material.dart';
import '../../../../../models/navigationCatalog.dart';

class DemoTopNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  const DemoTopNavigation({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });
  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surface,
    child: SizedBox(
      height: 58,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            const SizedBox(width: 12),
            for (var i = 0; i < appTabItems.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: TextButton.icon(
                  onPressed: () => onSelected(i),
                  icon: Icon(appTabItems[i].icon, size: 18),
                  label: Text(appTabItems[i].label),
                  style: TextButton.styleFrom(
                    foregroundColor: selectedIndex == i
                        ? Theme.of(context).colorScheme.primary
                        : null,
                    backgroundColor: selectedIndex == i
                        ? Theme.of(context).colorScheme.primaryContainer
                        : null,
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
