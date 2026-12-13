import 'package:flutter/material.dart';

class LinuxLayout extends StatelessWidget {
  const LinuxLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Linux Layout')),
      body: const Center(
        child: Text('Linux platform layout is selected'),
      ),
    );
  }
}
