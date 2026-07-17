// import 'product_model.dart';
//
// class FavoriteModel {
//
//   ProductModel product;
//
//   FavoriteModel({
//     required this.product,
//   });
//
//   Map<String, dynamic> toJson() {
//     return {
//       "product": product.toJson(),
//     };
//   }
//
//   factory FavoriteModel.fromJson(Map<String, dynamic> json) {
//     return FavoriteModel(
//       product: ProductModel.fromJson(json["product"]),
//     );
//   }
// }

import 'dart:convert';

import 'product_model.dart';

class FavoriteModel {
  ProductModel product;

  FavoriteModel({required this.product});

  Map<String, dynamic> toJson() {
    return {"product": product.toJson()};
  }

  factory FavoriteModel.fromJson(Map<String, dynamic> json) {
    return FavoriteModel(product: ProductModel.fromJson(json["product"]));
  }

  static List<FavoriteModel> fromJsonList(String data) {
    final List decodedData = jsonDecode(data);

    return decodedData.map((item) => FavoriteModel.fromJson(item)).toList();
  }
}
