import 'package:flutter/material.dart';


class TabOne extends StatelessWidget {
  const TabOne({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Page One',
      home: Scaffold(body: Text('Tab One Content', style: Theme.of(context).textTheme.headlineMedium)),
    );
  }
}
  