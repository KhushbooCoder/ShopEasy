import 'package:flutter/material.dart';

class SearchProvider extends ChangeNotifier {
  String _search = "";

  String get search => _search;

  void changeSearch(String value) {
    _search = value;
    notifyListeners();
  }
}