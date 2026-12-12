import 'package:flutter/material.dart';

import '../10.responsive_boot_theme/responsive_boot_theme.dart';

class ResponsivePage extends StatelessWidget {
  const ResponsivePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final responsive = ResponsiveHelper(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(responsive.pagePadding),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: responsive.maxContentWidth),
          child: SizedBox(
            width: double.infinity,
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
      ),
    );
  }
}
