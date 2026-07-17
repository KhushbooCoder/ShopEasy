// import 'product_model.dart';
//
// class CartModel {
//   ProductModel product;
//
//   int quantity;
//
//   CartModel({required this.product, this.quantity = 1});
// }

// import 'product_model.dart';
//
// class CartModel {
//   ProductModel product;
//
//   int quantity;
//
//   CartModel({required this.product, required this.quantity});
//
// }


import 'product_model.dart';

class CartModel {
  ProductModel product;
  int quantity;

  CartModel({
    required this.product,
    required this.quantity,
  });

  /// Convert Object to JSON
  Map<String, dynamic> toJson() {
    return {
      "product": product.toJson(),
      "quantity": quantity,
    };
  }

  /// Convert JSON to Object
  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      product: ProductModel.fromJson(json["product"]),
      quantity: json["quantity"],
    );
  }
}