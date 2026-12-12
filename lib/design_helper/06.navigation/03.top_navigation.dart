import 'package:flutter/material.dart';

class TopTabNavigationWidget extends StatelessWidget {
  const TopTabNavigationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Top Tab Navigation'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.book), text: 'Lessons'),
              Tab(icon: Icon(Icons.code), text: 'Snippets'),
              Tab(icon: Icon(Icons.quiz), text: 'Quizzes'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Text('Lesson Content View')),
            Center(child: Text('Code Snippets View')),
            Center(child: Text('Quizzes View')),
          ],
        ),
      ),
    );
  }
}
