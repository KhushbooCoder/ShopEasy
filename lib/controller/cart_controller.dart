// import '../ model/cart_model.dart';
// import '../ model/product_model.dart';
//
// class CartController {
//   static List<CartModel> cartItems = [];
//
//   // void addToCart(ProductModel product, int quantity) {
//   //   cartItems.add(CartModel(product: product, quantity: quantity));
//   // }
//   void addToCart(ProductModel product, int quantity) {
//     int index = cartItems.indexWhere((e) => e.product.id == product.id);
//
//     if (index != -1) {
//       cartItems[index].quantity += quantity;
//     } else {
//       cartItems.add(CartModel(product: product, quantity: quantity));
//     }
//   }
//   void removeItem(int index) {
//
//     cartItems.removeAt(index);
//
//   }
// }

// import '../ model/cart_model.dart';
// import '../ model/product_model.dart';
//
// class CartController {
//   static List<CartModel> cartItems = [];
//
//   /// Add To Cart
//   // void addToCart(ProductModel product, int quantity) {
//   //   int index = cartItems.indexWhere(
//   //         (e) => e.product.id == product.id,
//   //   );
//   //
//   //   if (index != -1) {
//   //     cartItems[index].quantity += quantity;
//   //   } else {
//   //     cartItems.add(
//   //       CartModel(
//   //         product: product,
//   //         quantity: quantity,
//   //       ),
//   //     );
//   //   }
//   // }
//
//   bool addToCart(ProductModel product, int quantity) {
//     int index = cartItems.indexWhere((e) => e.product.id == product.id);
//
//     if (index != -1) {
//       return false;
//     }
//
//     cartItems.add(CartModel(product: product, quantity: quantity));
//      saveCart();
//     return true;
//   }
//
//   /// Remove Item
//   void removeItem(int index) {
//     cartItems.removeAt(index);
//     saveCart();
//   }
//
//   /// Increment Quantity
//   void incrementQuantity(int index) {
//     cartItems[index].quantity++;
//     saveCart();
//   }
//
//   /// Decrement Quantity
//   void decrementQuantity(int index) {
//     if (cartItems[index].quantity > 1) {
//       cartItems[index].quantity--;
//       saveCart();
//     }
//   }
// }

import 'dart:convert';

import '../helper/shared_pref.dart';
import '../ model/cart_model.dart';
import '../ model/product_model.dart';

class CartController {
  static List<CartModel> cartItems = [];

  /// Add To Cart
  bool addToCart(ProductModel product, int quantity) {
    int index = cartItems.indexWhere((e) => e.product.id == product.id);

    if (index != -1) {
      return false;
    }

    cartItems.add(CartModel(product: product, quantity: quantity));

    saveCart();

    return true;
  }

  /// Remove Item
  void removeItem(int index) {
    cartItems.removeAt(index);
    saveCart();
  }

  /// Increment Quantity
  void incrementQuantity(int index) {
    cartItems[index].quantity++;
    saveCart();
  }

  /// Decrement Quantity
  void decrementQuantity(int index) {
    if (cartItems[index].quantity > 1) {
      cartItems[index].quantity--;
      saveCart();
    }
  }

  /// Save Cart
  Future<void> saveCart() async {
    List<Map<String, dynamic>> data = cartItems.map((e) => e.toJson()).toList();

    await SharedPref.saveCart(jsonEncode(data));
  }

  /// Load Cart
  Future<void> loadCart() async {
    String data = await SharedPref.getCart();

    if (data.isNotEmpty) {
      List decoded = jsonDecode(data);

      cartItems = decoded.map<CartModel>((e) => CartModel.fromJson(e)).toList();
    }
  }

  // double discountAmount = 0;
  //
  // double getSubtotal() {
  //   double subtotal = 0;
  //
  //   for (var item in cartItems) {
  //     subtotal += item.product.price * item.quantity;
  //   }
  //
  //   return subtotal;
  // }
  //
  // void applyCoupon(String code) {
  //   if (code == "SAVE10") {
  //     discountAmount = getSubtotal() * 0.10;
  //   } else if (code == "SAVE20") {
  //     discountAmount = getSubtotal() * 0.20;
  //   } else if (code == "WELCOME50") {
  //     discountAmount = 50;
  //   } else {
  //     discountAmount = 0;
  //   }
  // }
  //
  // double getDiscount() {
  //   return discountAmount;
  // }
  //
  // double getTotal() {
  //   return getSubtotal() - discountAmount;
  // }

  double discountAmount = 0;

  /// Subtotal
  double getSubtotal() {
    double subtotal = 0;

    for (var item in cartItems) {
      subtotal += item.product.price * item.quantity;
    }

    return subtotal;
  }

  /// Discount
  void applyCoupon(String amount) {

    double? discount = double.tryParse(amount);

    if (discount != null) {

      if (discount > getSubtotal()) {
        discount = getSubtotal();
      }

      discountAmount = discount;

    } else {

      discountAmount = 0;

    }

  }

  /// Discount Amount
  double getDiscount() {
    return discountAmount;
  }

  /// Price After Discount
  double getPriceAfterDiscount() {
    return getSubtotal() - discountAmount;
  }

  /// GST 18%
  double getGST() {
    return getPriceAfterDiscount() * 0.18;
  }

  /// Final Total
  double getTotal() {
    return getPriceAfterDiscount() + getGST();
  }
}
