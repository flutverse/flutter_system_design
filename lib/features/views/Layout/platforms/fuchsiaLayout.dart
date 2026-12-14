import 'package:flutter/material.dart';
import 'adaptivePlatformLayout.dart';

/// Fuchsia responsive application shell.
class FuchsiaLayout extends StatelessWidget {
  const FuchsiaLayout({super.key});
  @override
  Widget build(BuildContext context) => const AdaptivePlatformLayout(platform: 'fuchsia');
}
