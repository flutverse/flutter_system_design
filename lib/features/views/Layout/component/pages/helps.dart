import 'package:flutter/material.dart';

class Helps extends StatelessWidget {
  const Helps({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Help')),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          'Help and support content',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
    ),
  );
}
