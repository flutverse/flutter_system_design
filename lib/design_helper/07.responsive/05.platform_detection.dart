import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

Widget buildPlatformDetectionWidget() {
  return LayoutBuilder(
    builder: (context, constraints) {
      final size = MediaQuery.sizeOf(context);
      final orientation = MediaQuery.orientationOf(context);
      final isWeb = kIsWeb;
      final isCompact = constraints.maxWidth < 600;

      final platformName = isWeb
          ? 'Web browser'
          : switch (defaultTargetPlatform) {
              TargetPlatform.android => 'Android',
              TargetPlatform.iOS => 'iOS',
              TargetPlatform.windows => 'Windows',
              TargetPlatform.macOS => 'macOS',
              TargetPlatform.linux => 'Linux',
              TargetPlatform.fuchsia => 'Fuchsia',
            };

      return Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Platform and screen', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                _detail('Platform', platformName),
                _detail('Layout size', isCompact ? 'Compact' : 'Wide'),
                _detail('Width', '${size.width.toStringAsFixed(0)} px'),
                _detail('Height', '${size.height.toStringAsFixed(0)} px'),
                _detail(
                  'Orientation',
                  orientation == Orientation.portrait ? 'Portrait' : 'Landscape',
                ),
                const SizedBox(height: 8),
                const Text(
                  'Layout size follows the available browser or device width. '
                  'A browser can be compact or wide depending on its window size.',
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

Widget _detail(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        SizedBox(width: 110, child: Text(label)),
        Expanded(child: Text(value)),
      ],
    ),
  );
}
