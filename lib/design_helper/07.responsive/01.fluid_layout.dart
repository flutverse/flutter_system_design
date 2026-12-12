import 'package:flutter/material.dart';

Widget buildExpandedExampleWidget() {
  return LayoutBuilder(
    builder: (context, constraints) {
      final useRow = constraints.maxWidth >= 320;
      final fixedBox = Container(
        width: 80,
        height: 60,
        color: Colors.indigo,
        child: const Center(
          child: Text('Fixed', style: TextStyle(color: Colors.white)),
        ),
      );
      final flexibleBox = Container(
        height: 60,
        color: Colors.indigo.shade100,
        child: const Center(
          child: Text(
            'Flexible space',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      );

      return Padding(
        padding: const EdgeInsets.all(16),
        child: useRow
            ? Row(
                children: [
                  fixedBox,
                  const SizedBox(width: 8),
                  Expanded(child: flexibleBox),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  fixedBox,
                  const SizedBox(height: 8),
                  flexibleBox,
                ],
              ),
      );
    },
  );
}
