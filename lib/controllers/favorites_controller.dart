import 'package:get/get.dart';
import '../models/product.dart';

class FavoritesController extends GetxController {
  final RxList<Product> _favorites = <Product>[].obs;
  
  List<Product> get favorites => _favorites;
  
  bool isFavorite(String productId) {
    return _favorites.any((product) => product.id == productId);
  }
  
  void toggleFavorite(Product product) {
    if (isFavorite(product.id)) {
      _favorites.removeWhere((p) => p.id == product.id);
      Get.snackbar(
        'Removed from Favorites',
        '${product.title} removed from favorites',
        duration: const Duration(seconds: 2),
      );
    } else {
      _favorites.add(product);
      Get.snackbar(
        'Added to Favorites',
        '${product.title} added to favorites',
        duration: const Duration(seconds: 2),
      );
    }
  }
}