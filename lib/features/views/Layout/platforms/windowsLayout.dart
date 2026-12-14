import 'package:flutter/material.dart';
import 'adaptivePlatformLayout.dart';

/// Windows responsive application shell.
class WindowsLayout extends StatelessWidget {
  const WindowsLayout({super.key});
  @override
  Widget build(BuildContext context) => const AdaptivePlatformLayout(platform: 'windows');
}
