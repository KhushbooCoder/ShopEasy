import 'package:flutter/material.dart';

class ProductTabProvider extends ChangeNotifier {

  int _selectedTab = 0;

  int get selectedTab => _selectedTab;

  void changeTab(int index) {
    _selectedTab = index;
    notifyListeners();
  }
}