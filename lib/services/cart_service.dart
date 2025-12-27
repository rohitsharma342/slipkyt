import 'package:get/get.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/supabase_service.dart';

class CartService extends GetxController {
  var cartItems = <CartItem>[].obs;
  var isLoading = false.obs;
  var error = ''.obs;
  
  @override
  void onInit() {
    super.onInit();
    fetchCartItems();
  }
  
  Future<void> fetchCartItems() async {
    try {
      final userId = await SupabaseService.getUserId();
      if (userId == null) return;
      
      isLoading.value = true;
      error.value = '';
      
      final response = await SupabaseService.fetchUserData('cart_items', userId);
      
      cartItems.value = response
          .map((item) => CartItem.fromJson(item))
          .toList();
    } catch (e) {
      error.value = 'Failed to fetch cart items: $e';
      print('Error fetching cart items: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> addToCart(Product product, int quantity) async {
    try {
      final userId = await SupabaseService.getUserId();
      if (userId == null) {
        Get.snackbar('Error', 'Please login to add items to cart');
        return;
      }
      
      // Check if item already exists in cart
      final existingItemIndex = cartItems.indexWhere(
        (item) => item.product.id == product.id,
      );
      
      if (existingItemIndex >= 0) {
        // Update existing item
        final existingItem = cartItems[existingItemIndex];
        final newQuantity = existingItem.quantity + quantity;
        
        await SupabaseService.updateData('cart_items', existingItem.id!, {
          'quantity': newQuantity,
        });
      } else {
        // Add new item
        final cartItemData = {
          'user_id': userId,
          'product_id': product.id,
          'quantity': quantity,
          'product_data': product.toJson(),
        };
        
        await SupabaseService.insertData('cart_items', cartItemData);
      }
      
      await fetchCartItems();
      
      Get.snackbar(
        'Added to Cart',
        '${product.title} added to cart',
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      error.value = 'Failed to add to cart: $e';
      Get.snackbar(
        'Error',
        'Failed to add to cart: $e',
        duration: const Duration(seconds: 3),
      );
    }
  }
  
  Future<void> updateCartItemQuantity(String cartItemId, int quantity) async {
    try {
      if (quantity <= 0) {
        await removeFromCart(cartItemId);
        return;
      }
      
      await SupabaseService.updateData('cart_items', cartItemId, {
        'quantity': quantity,
      });
      
      await fetchCartItems();
    } catch (e) {
      error.value = 'Failed to update cart item: $e';
      Get.snackbar(
        'Error',
        'Failed to update cart item: $e',
        duration: const Duration(seconds: 3),
      );
    }
  }
  
  Future<void> removeFromCart(String cartItemId) async {
    try {
      await SupabaseService.deleteData('cart_items', cartItemId);
      await fetchCartItems();
      
      Get.snackbar(
        'Removed',
        'Item removed from cart',
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      error.value = 'Failed to remove from cart: $e';
      Get.snackbar(
        'Error',
        'Failed to remove from cart: $e',
        duration: const Duration(seconds: 3),
      );
    }
  }
  
  Future<void> clearCart() async {
    try {
      final userId = await SupabaseService.getUserId();
      if (userId == null) return;
      
      // Delete all cart items for the user
      for (final item in cartItems) {
        if (item.id != null) {
          await SupabaseService.deleteData('cart_items', item.id!);
        }
      }
      
      cartItems.clear();
    } catch (e) {
      error.value = 'Failed to clear cart: $e';
      print('Error clearing cart: $e');
    }
  }
  
  double get totalPrice {
    return cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  }
  
  int get itemCount => cartItems.length;
}