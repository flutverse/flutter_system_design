import 'package:flutter/material.dart';

class WebLayout extends StatelessWidget {
  const WebLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Web Layout')),
      body: const Center(
        child: Text('Web platform layout is selected'),
      ),
    );
  }
}
