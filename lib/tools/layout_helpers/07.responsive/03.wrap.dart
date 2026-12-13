import 'package:flutter/material.dart';

Widget buildWrapTagsWidget() {
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Wrap Layout (Auto-flows to next line)',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8.0, // Horizontal space between chips
          runSpacing: 4.0, // Vertical space if they wrap to a new line
          children: const [
            Chip(label: Text('Dart')),
            Chip(label: Text('Flutter')),
            Chip(label: Text('Firebase')),
            Chip(label: Text('State Management')),
            Chip(label: Text('GetX')),
            Chip(label: Text('Provider')),
            Chip(label: Text('Bloc')),
          ],
        ),
      ],
    ),
  );
}
