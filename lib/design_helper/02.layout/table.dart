import 'package:flutter/material.dart';

Widget buildTableWidget() {
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: Table(
      border: TableBorder.all(color: Colors.grey.shade300, width: 1),
      columnWidths: const {0: FlexColumnWidth(2), 1: FlexColumnWidth(1)},
      children: const [
        TableRow(
          decoration: BoxDecoration(color: Colors.indigo),
          children: [
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Text(
                'Module Name',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Text(
                'Status',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        TableRow(
          children: [
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Text('1. Content Components'),
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Text('Completed', style: TextStyle(color: Colors.green)),
            ),
          ],
        ),
        TableRow(
          children: [
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Text('2. Layout Widgets'),
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: Text(
                'In Progress',
                style: TextStyle(color: Colors.orange),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
