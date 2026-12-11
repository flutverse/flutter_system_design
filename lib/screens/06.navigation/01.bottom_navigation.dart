import 'package:flutter/material.dart';

class BottomNavExampleWidget extends StatefulWidget {
  const BottomNavExampleWidget({super.key});

  @override
  State<BottomNavExampleWidget> createState() => _BottomNavExampleWidgetState();
}

class _BottomNavExampleWidgetState extends State<BottomNavExampleWidget> {
  int _currentIndex = 0;

  final List _screens = const [
    Center(
      child: Text('Home Dashboard Screen', style: TextStyle(fontSize: 18)),
    ),
    Center(child: Text('Notifications Screen', style: TextStyle(fontSize: 18))),
    Center(child: Text('Profile Screen', style: TextStyle(fontSize: 18))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bottom Navigation Example')),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.indigo,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Updates state to switch tabs
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Alerts',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
