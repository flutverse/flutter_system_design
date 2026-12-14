import 'package:flutter/material.dart';
import 'adaptivePlatformLayout.dart';

/// Web responsive application shell.
class WebLayout extends StatelessWidget {
  const WebLayout({super.key});
  @override
  Widget build(BuildContext context) => const AdaptivePlatformLayout(platform: 'web');
}
