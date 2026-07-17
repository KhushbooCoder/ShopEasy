import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {

  void refresh() {
    notifyListeners();
  }

}