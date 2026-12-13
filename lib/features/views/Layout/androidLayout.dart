import 'package:flutter/material.dart';
import '../../../config/app/routing.dart';

class AndroidLayout extends StatelessWidget {
  const AndroidLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Android Layout')),

      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.notification);
          },
          child: const Text('Open Notifications'),
        ),
      ),
    );
  }
}
