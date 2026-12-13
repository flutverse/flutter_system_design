import 'package:flutter/material.dart';

class MacLayout extends StatelessWidget {
  const MacLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('macOS Layout')),
      body: const Center(
        child: Text('macOS platform layout is selected'),
      ),
    );
  }
}
