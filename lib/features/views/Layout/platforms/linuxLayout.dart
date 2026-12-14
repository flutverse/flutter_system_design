import 'package:flutter/material.dart';
import 'adaptivePlatformLayout.dart';

/// Linux responsive application shell.
class LinuxLayout extends StatelessWidget {
  const LinuxLayout({super.key});
  @override
  Widget build(BuildContext context) => const AdaptivePlatformLayout(platform: 'linux');
}
