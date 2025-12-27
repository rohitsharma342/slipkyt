import 'package:get/get.dart';
import '../models/product.dart';
import '../services/supabase_service.dart';

class ProductService extends GetxController {
  var products = <Product>[].obs;
  var trendingProducts = <Product>[].obs;
  var isLoading = false.obs;
  var error = ''.obs;
  
  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }
  
  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      error.value = '';
      
      final response = await SupabaseService.fetchData('products');
      
      products.value = response
          .map((item) => Product.fromJson(item))
          .toList();
      
      trendingProducts.value = products
          .where((product) => product.isTrending)
          .toList();
    } catch (e) {
      error.value = 'Failed to fetch products: $e';
      print('Error fetching products: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<Product?> fetchProductById(String id) async {
    try {
      final response = await SupabaseService.fetchById('products', id);
      if (response != null) {
        return Product.fromJson(response);
      }
      return null;
    } catch (e) {
      error.value = 'Failed to fetch product: $e';
      print('Error fetching product by id: $e');
      return null;
    }
  }
  
  Future<void> addProduct(Product product) async {
    try {
      await SupabaseService.insertData('products', product.toJson());
      await fetchProducts();
      Get.snackbar(
        'Success',
        'Product added successfully!',
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      error.value = 'Failed to add product: $e';
      Get.snackbar(
        'Error',
        'Failed to add product: $e',
        duration: const Duration(seconds: 3),
      );
    }
  }
  
  Future<void> updateProduct(String id, Product product) async {
    try {
      await SupabaseService.updateData('products', id, product.toJson());
      await fetchProducts();
      Get.snackbar(
        'Success',
        'Product updated successfully!',
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      error.value = 'Failed to update product: $e';
      Get.snackbar(
        'Error',
        'Failed to update product: $e',
        duration: const Duration(seconds: 3),
      );
    }
  }
  
  Future<void> deleteProduct(String id) async {
    try {
      await SupabaseService.deleteData('products', id);
      await fetchProducts();
      Get.snackbar(
        'Success',
        'Product deleted successfully!',
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      error.value = 'Failed to delete product: $e';
      Get.snackbar(
        'Error',
        'Failed to delete product: $e',
        duration: const Duration(seconds: 3),
      );
    }
  }
  
  List<Product> getProductsByCategory(String category) {
    if (category == 'All') {
      return products;
    }
    return products.where((product) => product.category == category).toList();
  }
  
  List<Product> searchProducts(String query) {
    if (query.isEmpty) {
      return products;
    }
    return products.where((product) => 
      product.title.toLowerCase().contains(query.toLowerCase()) ||
      product.description.toLowerCase().contains(query.toLowerCase())
    ).toList();
  }
}