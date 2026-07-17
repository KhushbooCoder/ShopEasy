// import 'package:flutter/material.dart';
//
// class DashboardProvider extends ChangeNotifier {
//   String _selectedCategory = "All";
//
//   String get selectedCategory => _selectedCategory;
//
//   void changeCategory(String category) {
//     if (_selectedCategory == category) return;
//
//     _selectedCategory = category;
//
//     notifyListeners();
//   }
// }

import 'package:flutter/material.dart';

class DashboardProvider extends ChangeNotifier {
  String _selectedCategory = "All";

  String get selectedCategory => _selectedCategory;

  void changeCategory(String category) {
    _selectedCategory = category;

    notifyListeners();
  }
}
