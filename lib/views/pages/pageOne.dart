import 'package:flutter/material.dart';

import 'package:flutterui/controllers/responsive_page.dart';

class PageOne extends StatelessWidget {
  const PageOne({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Page One',
      home: Scaffold(
        body: const ResponsivePage(title: 'Page One Content'),
      ),
    );
  }
}
