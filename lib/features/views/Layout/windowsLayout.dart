import 'package:flutter/material.dart';

class WindowsLayout extends StatelessWidget {
  const WindowsLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Windows Layout')),
      body: const Center(
        child: Text('Windows platform layout is selected'),
      ),
    );
  }
}
