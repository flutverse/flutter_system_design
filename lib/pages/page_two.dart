import 'package:flutter/material.dart';

import '../widgets/responsive_helper.dart';

/// A topic-free placeholder page.
///
/// Replace the text / tiles with your own content.
class PageTwo extends StatelessWidget {
  const PageTwo({super.key});

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper r = ResponsiveHelper(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(r.pagePadding),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: r.maxContentWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Page Two',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'A simple list layout that works on every screen size.',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              for (int i = 0; i < 8; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _ListTilePlaceholder(index: i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ListTilePlaceholder extends StatelessWidget {
  const _ListTilePlaceholder({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: scheme.secondaryContainer,
          child: Icon(
            Icons.widgets_outlined,
            color: scheme.onSecondaryContainer,
          ),
        ),
        title: Text('Item ${index + 1}'),
        subtitle: const Text('Supporting placeholder text for this item.'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }
}
