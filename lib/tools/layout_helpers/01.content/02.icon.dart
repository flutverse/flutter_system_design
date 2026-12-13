import 'package:flutter/material.dart';

Widget buildIconExample() {
  return const Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      Icon(Icons.home, color: Colors.blue, size: 28), // Home
      Icon(Icons.notifications, color: Colors.amber, size: 28), // Notifications
      Icon(Icons.person, color: Colors.green, size: 28), // Profile
      Icon(Icons.settings, color: Colors.grey, size: 28), // Settings
    ],
  );
}
