//
//
// import 'dart:convert';
//
// import '../ model/favorite_model.dart';
// import '../ model/product_model.dart';
// import '../helper/shared_pref.dart';
//
// class FavoriteController {
//
//   static List<FavoriteModel> favoriteItems = [];
//
//   bool addToFavorite(ProductModel product) {
//
//     int index = favoriteItems.indexWhere(
//           (e) => e.product.id == product.id,
//     );
//
//     if (index != -1) {
//       return false;
//     }
//
//     favoriteItems.add(
//       FavoriteModel(product: product),
//     );
//
//     saveFavorite();
//
//     return true;
//   }
//
//   void removeFavorite(int index) {
//
//     favoriteItems.removeAt(index);
//
//     saveFavorite();
//   }
//
//   Future<void> saveFavorite() async {
//
//     List<Map<String, dynamic>> data =
//     favoriteItems.map((e) => e.toJson()).toList();
//
//     await SharedPref.saveFavorite(
//       jsonEncode(data),
//     );
//   }
//
//   Future<void> loadFavorite() async {
//
//     String data = await SharedPref.getFavorite();
//
//     if (data.isNotEmpty) {
//
//       List decoded = jsonDecode(data);
//
//       favoriteItems = decoded
//           .map((e) => FavoriteModel.fromJson(e))
//           .toList();
//     }
//   }
// }

// import '../ model/favorite_model.dart';
// import '../ model/product_model.dart';
//
// class FavoriteController {
//   static List<FavoriteModel> favoriteItems = [];
//
//   bool addToFavorite(ProductModel product) {
//     int index = favoriteItems.indexWhere((e) => e.product.id == product.id);
//
//     if (index != -1) {
//       return false;
//     }
//
//     favoriteItems.add(FavoriteModel(product: product));
//
//     return true;
//   }
//
//   void removeFavorite(int index) {
//     favoriteItems.removeAt(index);
//   }
//
//   bool isFavorite(int id) {
//     return favoriteItems.any((e) => e.product.id == id);
//   }
// }

import 'dart:convert';

import '../ model/favorite_model.dart';
import '../ model/product_model.dart';
import '../helper/shared_pref.dart';

// class FavoriteController {
//   static List<FavoriteModel> favoriteItems = [];
//
//   // Load favorites from SharedPreferences
//   static Future<void> loadFavorites() async {
//     final data = await SharedPref.getFavorite();
//
//     if (data.isEmpty) {
//       favoriteItems = [];
//       return;
//     }
//
//     favoriteItems = FavoriteModel.fromJsonList(data);
//   }
//
//   // Add Favorite
//   static Future<void> addFavorite(ProductModel product) async {
//     // Duplicate product add nahi hoga
//     final alreadyExists = favoriteItems.any(
//       (item) => item.product.id == product.id,
//     );
//
//     if (alreadyExists) return;
//
//     favoriteItems.add(FavoriteModel(product: product));
//
//     await _saveFavorites();
//   }
//
//   // Remove Favorite
//   static Future<void> removeFavorite(int index) async {
//     favoriteItems.removeAt(index);
//
//     await _saveFavorites();
//   }
//
//   // Save list
//   static Future<void> _saveFavorites() async {
//     final data = favoriteItems.map((item) => item.toJson()).toList();
//
//     await SharedPref.saveFavorite(jsonEncode(data));
//   }
//
//
//
//
// }

class FavoriteController {
  static List<FavoriteModel> favoriteItems = [];

  static Future<void> loadFavorites() async {
    final data = await SharedPref.getFavorite();

    print("Saved Favorite : $data");

    if (data.isEmpty) {
      favoriteItems = [];
      return;
    }

    favoriteItems = FavoriteModel.fromJsonList(data);

    print("Favorite Count : ${favoriteItems.length}");
  }

  static Future<void> addFavorite(ProductModel product) async {
    final alreadyExists = favoriteItems.any(
      (item) => item.product.id == product.id,
    );

    if (alreadyExists) return;

    favoriteItems.add(FavoriteModel(product: product));

    await _saveFavorites();
  }

  static Future<void> removeFavorite(int index) async {
    favoriteItems.removeAt(index);

    await _saveFavorites();
  }

  // 👇 Ye method add karo
  static bool isFavorite(int id) {
    return favoriteItems.any((item) => item.product.id == id);
  }

  static Future<void> _saveFavorites() async {
    final data = favoriteItems.map((item) => item.toJson()).toList();

    String json = jsonEncode(data);

    print(json);

    await SharedPref.saveFavorite(json);
  }
}
