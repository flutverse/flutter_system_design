import 'package:flutter/material.dart';

/// Main content for the Home navigation tab. The application shell owns
/// the AppBar and navigation, so tab widgets intentionally do not create
/// another MaterialApp or Scaffold.
class ResponsiveHome extends StatelessWidget {
  const ResponsiveHome({super.key});
  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 900),
      child: Padding(padding: const EdgeInsets.all(24), child: Column(
        mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Home', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text('A responsive workspace for your application.', style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 24),
          Card(child: Padding(padding: const EdgeInsets.all(24), child: Row(children: [
            Icon(Icons.auto_awesome_outlined, size: 32, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 16),
            const Expanded(child: Text('Replace this sample area with your feature widgets.')),
          ]))),
        ],
      )),
    ),
  );
}
