import 'package:flutter/material.dart';

Widget buildColumnRowProfileWidget() {
  return Container(
    padding: const EdgeInsets.all(16.0),
    margin: const EdgeInsets.all(16.0),
    decoration: BoxDecoration(
      color: Colors.indigo.shade50,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        const CircleAvatar(
          radius: 30,
          backgroundColor: Colors.indigo,
          child: Text(
            'AI',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 16),
        // Expanded forces the Column to take up remaining horizontal space nicely
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Md. Ariful Islam Khan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Lead Flutter Instructor & Curriculum Developer',
                style: TextStyle(fontSize: 13, color: Colors.indigo),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.star, size: 16, color: Colors.amber.shade700),
                  const SizedBox(width: 4),
                  const Text(
                    'Expert Track',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
