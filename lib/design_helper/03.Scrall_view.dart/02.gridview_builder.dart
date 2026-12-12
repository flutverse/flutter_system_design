import 'package:flutter/material.dart';

Widget buildGridViewBuilderWidget() {
  return SizedBox(
    height: 240,
    child: GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 2.2,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.indigo.shade50,
            border: Border.all(color: Colors.indigo.shade200),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              'Grid Category ${index + 1}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
          ),
        );
      },
    ),
  );
}
