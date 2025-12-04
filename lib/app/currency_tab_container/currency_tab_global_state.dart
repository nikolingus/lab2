import 'package:flutter/material.dart';
import '../currency_list/currency_list_page.dart';

class CurrencyTabGlobalState extends ChangeNotifier {
  List<Widget> _pages = [];
  bool _showDetail = false;

  List<Widget> get pages => List<Widget>.unmodifiable(_pages);
  bool get showDetail => _showDetail;

  void initialize() {
    if (_pages.isEmpty) {
      _pages = [const CurrencyListPage()];
      notifyListeners();
    }
  }

  void showDetailPage(Widget page) {
    if (_pages.length == 1) {
      _pages.add(page);
      _showDetail = true;
      notifyListeners();
    }
  }

  void hideDetailPage() {
    if (_pages.length > 1) {
      _pages.removeLast();
      _showDetail = false;
      notifyListeners();
    }
  }

  void resetToFirstPage() {
    if (_pages.length > 1) {
      _pages = [_pages.first];
      _showDetail = false;
      notifyListeners();
    }
  }
}