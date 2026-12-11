import 'package:flutter/material.dart';

import '../widgets/responsive_helper.dart';

/// A topic-free placeholder page.
///
/// Replace the text / cards with your own content. The layout already adapts
/// to the screen through [ResponsiveHelper].
class PageOne extends StatelessWidget {
  const PageOne({super.key});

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
              _Hero(r: r),
              const SizedBox(height: 24),
              Text('Section', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              _CardGrid(columns: r.gridColumns),
            ],
          ),
        ),
      ),
    );
  }
}

/// Top banner with a title, subtitle and a call-to-action button.
class _Hero extends StatelessWidget {
  const _Hero({required this.r});

  final ResponsiveHelper r;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(r.value(small: 20, medium: 28, large: 36)),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Page One',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: scheme.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Responsive hero section. Resize the window to see the layout adapt.',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: scheme.onPrimaryContainer),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Action'),
          ),
        ],
      ),
    );
  }
}

/// Responsive grid of placeholder cards.
class _CardGrid extends StatelessWidget {
  const _CardGrid({required this.columns});

  final int columns;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 6,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.6,
      ),
      itemBuilder: (BuildContext context, int index) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Icon(
                  Icons.image_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const Spacer(),
                const Text(
                  'Card title',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  'Placeholder content #${index + 1}',
                  style: TextStyle(
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
