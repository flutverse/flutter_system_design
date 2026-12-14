import 'package:flutter/material.dart';

class ResponsiveHome extends StatelessWidget {
  const ResponsiveHome({super.key});
  @override
  Widget build(BuildContext context) => const _TabPage(
    title: 'Home',
    description:
        'Welcome to Demo Software. Select a tab or open the navigation to explore the application.',
  );
}

class _TabPage extends StatelessWidget {
  final String title;
  final String description;
  const _TabPage({required this.title, required this.description});
  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 900),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 12),
              Text(description, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        ),
      ),
    ),
  );
}
