import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Privacy policy')),
    body: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 760),
      child: Padding(padding: const EdgeInsets.all(24), child: Column(
        mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.description_outlined, size: 48, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 16),
          Text('Privacy policy', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text('Privacy and data-use information.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge),
        ],
      )),
    )),
  );
}
