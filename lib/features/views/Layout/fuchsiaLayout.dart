import 'package:flutter/material.dart';

class FuchsiaLayout extends StatelessWidget {
  const FuchsiaLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fuchsia OS Layout')),
      body: const Center(
        child: Text('Fuchsia OS platform layout is selected'),
      ),
    );
  }
}
