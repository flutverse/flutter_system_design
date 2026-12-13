import 'package:flutter/material.dart';

class TabThree extends StatelessWidget {
  const TabThree({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Page Three',
      home: Scaffold(
        body: Text(
          'Tab Three Content',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
