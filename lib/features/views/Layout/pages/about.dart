import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('About')),
    body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 760),
      child: Padding(padding: const EdgeInsets.all(24), child: Column(
        mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.description_outlined, size: 48, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 16),
          Text('About', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text('Information about this application.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge),
        ],
      )),
    )),
  );
}
