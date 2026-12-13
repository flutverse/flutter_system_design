import 'package:flutter/material.dart';

class LayoutBuilderExampleWidget extends StatelessWidget {
  const LayoutBuilderExampleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: isWide ? Colors.blue.shade50 : Colors.orange.shade50,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isWide ? 'Layout: Wide' : 'Layout: Compact',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Available width: ${constraints.maxWidth.toStringAsFixed(0)} px'),
              const SizedBox(height: 8),
              const Text(
                'Resize the browser or rotate the device to see the layout update.',
              ),
            ],
          ),
        );
      },
    );
  }
}
