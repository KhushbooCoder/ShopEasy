import 'dart:convert';

import 'package:http/http.dart' as http;

import '../ model/category_model.dart';
import '../ model/product_model.dart';

class ApiService {
  Future<List<CategoryModel>> getCategories() async {
    final response = await http.get(
      Uri.parse("https://fakestoreapi.com/products/categories"),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data.map((e) => CategoryModel.fromJson(e)).toList();
    } else {
      return [];
    }
  }

  // Future<List<ProductModel>> getProductsByCategory(String category) async {
  //   final response = await http.get(
  //     Uri.parse("https://fakestoreapi.com/products/category/$category"),
  //   );
  //
  //   if (response.statusCode == 200) {
  //     List data = jsonDecode(response.body);
  //
  //     return data.map((e) => ProductModel.fromJson(e)).toList();
  //   } else {
  //     return [];
  //   }
  // }
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    print(category);

    final response = await http.get(
      Uri.parse("https://fakestoreapi.com/products/category/$category"),
    );

    print(response.statusCode);

    print(response.body);

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      return [];
    }
  }

  Future<ProductModel> getProductDetail(int id) async {
    final response = await http.get(
      Uri.parse("https://fakestoreapi.com/products/$id"),
    );

    if (response.statusCode == 200) {
      return ProductModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Product Not Found");
    }
  }

  Future<List<ProductModel>> getAllProducts() async {
    final response = await http.get(
      Uri.parse("https://fakestoreapi.com/products"),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data.map((e) => ProductModel.fromJson(e)).toList();
    }

    return [];
  }
}
