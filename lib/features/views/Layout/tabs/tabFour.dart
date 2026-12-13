import 'package:flutter/material.dart';

class TabFour extends StatelessWidget {
  const TabFour({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Page Four',
      home: Scaffold(
        body: Text(
          'Tab Four Content',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
