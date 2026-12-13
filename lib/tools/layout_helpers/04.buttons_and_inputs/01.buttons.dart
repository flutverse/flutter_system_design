import 'package:flutter/material.dart';

Widget buildButtonExamplesWidget(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Standard Button Types',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        // 1. ElevatedButton (Solid primary action button)
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
          ),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Elevated Button Clicked!')),
            );
          },
          child: const Text('Elevated Button'),
        ),
        const SizedBox(height: 10),

        // 2. OutlinedButton (Bordered secondary button)
        OutlinedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Outlined Button Clicked!')),
            );
          },
          child: const Text('Outlined Button'),
        ),
        const SizedBox(height: 10),

        // 3. TextButton (Flat text button for minor actions)
        TextButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Text Button Clicked!')),
            );
          },
          child: const Text('Text Button'),
        ),
        const SizedBox(height: 10),

        // 4. IconButton (Icon-only clickable button)
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.favorite, color: Colors.red, size: 28),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Favorite Icon Clicked!')),
                );
              },
            ),
            const Text('Tap the heart icon'),
          ],
        ),
      ],
    ),
  );
}
