import 'package:flutter/material.dart';

class TabTwo extends StatelessWidget {
  const TabTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Page Two',
      home: Scaffold(
        body: Text(
          'Tab Two Content',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
