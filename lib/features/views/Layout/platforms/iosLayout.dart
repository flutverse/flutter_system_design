import 'package:flutter/material.dart';
import 'adaptivePlatformLayout.dart';

/// Ios responsive application shell.
class IOSLayout extends StatelessWidget {
  const IOSLayout({super.key});
  @override
  Widget build(BuildContext context) => const AdaptivePlatformLayout(platform: 'ios');
}
