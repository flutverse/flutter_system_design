import 'package:flutter/material.dart';
import 'adaptivePlatformLayout.dart';

/// Mac responsive application shell.
class MacLayout extends StatelessWidget {
  const MacLayout({super.key});
  @override
  Widget build(BuildContext context) => const AdaptivePlatformLayout(platform: 'mac');
}
