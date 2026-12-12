import 'package:flutter/material.dart';
import '../10.responsive_boot_theme/responsive_boot_theme.dart';

Widget buildImageExample() {
  return Row(
    children: [
      const CircleAvatar(radius: 30, child: Icon(Icons.person)),
      const SizedBox(width: 16),
      BootSpace.gap2,
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            'https://picsum.photos/300/100',
            height: 70,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const Center(child: CircularProgressIndicator());
            },
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.error),
          ),
        ),
      ),
    ],
  );
}
