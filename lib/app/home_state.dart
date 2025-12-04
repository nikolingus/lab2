import 'package:flutter/material.dart';

class HomeState extends ChangeNotifier {
  bool _showBottomNavigationBar = true;

  bool get showBottomNavigationBar => _showBottomNavigationBar;

  void showBottomNav() {
    if (!_showBottomNavigationBar) {
      _showBottomNavigationBar = true;
      notifyListeners();
    }
  }

  void hideBottomNav() {
    if (_showBottomNavigationBar) {
      _showBottomNavigationBar = false;
      notifyListeners();
    }
  }
}