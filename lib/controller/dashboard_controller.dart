//
// import '../ model/category_model.dart';
// import '../service/api_service.dart';
//
// class DashboardController {
//
//   ApiService apiService = ApiService();
//
//   Future<List<CategoryModel>> getCategories() {
//
//     return apiService.getCategories();
//
//   }
//
// }



// import '../ model/product_model.dart';
// import '../service/api_service.dart';
//
// Future<List<ProductModel>> getAllProducts() {
//   return ApiService().getAllProducts();
// }
//
// Future<List<ProductModel>> getProductsByCategory(
//     String category) {
//   return ApiService().getProductsByCategory(category);
// }






import '../ model/category_model.dart';
import '../ model/product_model.dart';
import '../service/api_service.dart';

class DashboardController {

  ApiService apiService = ApiService();

  Future<List<CategoryModel>> getCategories() {
    return apiService.getCategories();
  }

  Future<List<ProductModel>> getAllProducts() {
    return apiService.getAllProducts();
  }

  Future<List<ProductModel>> getProductsByCategory(
      String category) {
    return apiService.getProductsByCategory(category);
  }

  // Future<List<ProductModel>> searchProducts(String keyword) async {
  //   final products = await getAllProducts();
  //
  //   if (keyword.trim().isEmpty) {
  //     return products;
  //   }
  //
  //   return products.where((product) {
  //     return product.title.toLowerCase().contains(
  //       keyword.toLowerCase(),
  //     );
  //   }).toList();
  // }


  Future<List<ProductModel>> searchProducts(String query) async {
    final products = await getAllProducts();

    if (query.trim().isEmpty) {
      return products;
    }

    return products.where((product) {
      return product.title.toLowerCase().contains(
        query.toLowerCase(),
      );
    }).toList();
  }

}