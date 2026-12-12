import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class HomeController extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void selectPage(int index) {
    // Do nothing if the selected page has not changed.
    if (index == _selectedIndex) return;

    _selectedIndex = index;
    notifyListeners(); // Tell HomeView to rebuild with the new page.
  }
}
