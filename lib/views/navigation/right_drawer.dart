import 'package:flutter/material.dart';

import 'package:flutterui/models/info_destination.dart';
import 'package:flutterui/app/app_logo.dart';

class RightDrawer extends StatelessWidget {
  const RightDrawer({super.key, required this.onPageSelected});

  final ValueChanged<WidgetBuilder> onPageSelected;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Row(
                children: <Widget>[
                  const AppLogoMark(size: 40),
                  const SizedBox(width: 12),
                  Text('More', style: Theme.of(context).textTheme.titleLarge),
                ],
              ),
            ),
            const Divider(),
            for (final InfoDestination destination in kInfoDestinations)
              Material(
                color: Colors.transparent,
                child: ListTile(
                  leading: Icon(destination.icon),
                  title: Text(destination.label),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  onTap: () {
                    Navigator.of(context).pop();
                    onPageSelected(destination.pageBuilder);
                  },
                ),
              ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'More information',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
