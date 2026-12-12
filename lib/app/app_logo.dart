import 'package:flutter/material.dart';

class AppLogoMark extends StatelessWidget {
  const AppLogoMark({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.widgets_rounded,
        size: size * 0.62,
        color: scheme.onPrimary,
      ),
    );
  }
}
