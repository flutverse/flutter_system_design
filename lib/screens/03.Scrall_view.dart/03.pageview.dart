import 'package:flutter/material.dart';

class PageViewWidgetSection extends StatefulWidget {
  const PageViewWidgetSection({super.key});

  @override
  State<PageViewWidgetSection> createState() => _PageViewWidgetSectionState();
}

class _PageViewWidgetSectionState extends State<PageViewWidgetSection> {
  final PageController _pageController = PageController();
  int _activePageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 140,
          child: PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _activePageIndex = index;
              });
            },
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    'Slide 1: Beginner Fundamentals',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    'Slide 2: Intermediate Architecture',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Active Slide: ${_activePageIndex + 1} of 2',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}
