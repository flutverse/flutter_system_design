import 'package:flutter/foundation.dart';

/// Owns the selected page state for the responsive application shell.
class HomeController extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  /// Selects a page and notifies the view only when the selection changes.
  void selectPage(int index) {
    if (index == _selectedIndex) return;
    _selectedIndex = index;
    notifyListeners();
  }
}
