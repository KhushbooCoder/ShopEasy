// import 'package:flutter/material.dart';
//
// class QuantityProvider extends ChangeNotifier {
//
//   int _quantity = 1;
//
//   int get quantity => _quantity;
//
//   void increment() {
//     _quantity++;
//     notifyListeners();
//   }
//
//   void decrement() {
//     if (_quantity > 1) {
//       _quantity--;
//       notifyListeners();
//     }
//   }
// }




import 'package:flutter/material.dart';

class QuantityProvider extends ChangeNotifier {

  final Map<int, int> _quantities = {};

  int getQuantity(int productId) {
    return _quantities[productId] ?? 1;
  }

  void increment(int productId) {
    _quantities[productId] = getQuantity(productId) + 1;
    notifyListeners();
  }

  void decrement(int productId) {
    if (getQuantity(productId) > 1) {
      _quantities[productId] = getQuantity(productId) - 1;
      notifyListeners();
    }
  }

  void reset(int productId) {
    _quantities[productId] = 1;
    notifyListeners();
  }
}