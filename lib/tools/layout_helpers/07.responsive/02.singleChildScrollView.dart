import 'package:flutter/material.dart';

Widget buildScrollableFormContainerWidget() {
  return SingleChildScrollView(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      children: List.generate(
        10,
        (index) => Container(
          margin: const EdgeInsets.symmetric(vertical: 6.0),
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Scrollable Item Row ${index + 1}'),
              const Icon(Icons.check_circle, color: Colors.green, size: 18),
            ],
          ),
        ),
      ),
    ),
  );
}
