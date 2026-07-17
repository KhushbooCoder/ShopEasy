

import '../ model/product_model.dart';
import '../service/api_service.dart';

class ProductController {

  ApiService apiService = ApiService();

  Future<List<ProductModel>> getProducts(String category) {
    return apiService.getProductsByCategory(category);
  }

  Future<ProductModel> getProductDetail(int id) {
    return apiService.getProductDetail(id);
  }

  Future<List<ProductModel>> getAllProducts() {

    return apiService.getAllProducts();

  }

}