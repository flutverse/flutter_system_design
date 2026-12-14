import 'package:flutter/material.dart';
import 'adaptivePlatformLayout.dart';

/// Android responsive application shell.
class AndroidLayout extends StatelessWidget {
  const AndroidLayout({super.key});
  @override
  Widget build(BuildContext context) => const AdaptivePlatformLayout(platform: 'android');
}
