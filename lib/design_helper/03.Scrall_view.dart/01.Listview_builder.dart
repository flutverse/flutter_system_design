import 'package:flutter/material.dart';

Widget buildListViewBuilderWidget() {
  return SizedBox(
    height: 220,
    child: ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.indigo,
              child: Text(
                'AI',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            title: Text('Curriculum Module Item ${index + 1}'),
            subtitle: const Text('Tap to review lesson contents'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14),
          ),
        );
      },
    ),
  );
}
