import 'package:flutter/material.dart';

class IOSLayout extends StatelessWidget {
  const IOSLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('iOS Layout')),
      body: const Center(
        child: Text('iOS platform layout is selected'),
      ),
    );
  }
}
