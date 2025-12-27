import 'package:get/get.dart';
import '../models/user.dart';
import '../models/order.dart';
import '../services/supabase_service.dart';

class UserService extends GetxController {
  var currentUser = Rxn<User>();
  var orderHistory = <Order>[].obs;
  var isLoading = false.obs;
  var error = ''.obs;
  
  @override
  void onInit() {
    super.onInit();
    fetchCurrentUser();
    fetchOrderHistory();
  }
  
  Future<void> fetchCurrentUser() async {
    try {
      final userId = await SupabaseService.getUserId();
      if (userId == null) return;
      
      isLoading.value = true;
      error.value = '';
      
      final response = await SupabaseService.fetchById('user_profiles', userId);
      
      if (response != null) {
        currentUser.value = User.fromJson(response);
      }
    } catch (e) {
      error.value = 'Failed to fetch user: $e';
      print('Error fetching user: $e');
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> fetchOrderHistory() async {
    try {
      final userId = await SupabaseService.getUserId();
      if (userId == null) return;
      
      final response = await SupabaseService.fetchUserData('orders', userId);
      
      orderHistory.value = response
          .map((item) => Order.fromJson(item))
          .toList();
    } catch (e) {
      error.value = 'Failed to fetch order history: $e';
      print('Error fetching order history: $e');
    }
  }
  
  Future<void> updateUserProfile(User user) async {
    try {
      isLoading.value = true;
      
      await SupabaseService.updateData('user_profiles', user.id, user.toJson());
      
      currentUser.value = user;
      
      Get.snackbar(
        'Success',
        'Profile updated successfully!',
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      error.value = 'Failed to update profile: $e';
      Get.snackbar(
        'Error',
        'Failed to update profile: $e',
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> createOrder(List<Map<String, dynamic>> items, double total) async {
    try {
      final userId = await SupabaseService.getUserId();
      if (userId == null) {
        Get.snackbar('Error', 'Please login to create order');
        return;
      }
      
      final orderData = {
        'user_id': userId,
        'items': items,
        'total': total,
        'status': 'Processing',
        'order_date': DateTime.now().toIso8601String(),
      };
      
      await SupabaseService.insertData('orders', orderData);
      await fetchOrderHistory();
      
      Get.snackbar(
        'Success',
        'Order created successfully!',
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      error.value = 'Failed to create order: $e';
      Get.snackbar(
        'Error',
        'Failed to create order: $e',
        duration: const Duration(seconds: 3),
      );
    }
  }
  
  Future<void> addToFavorites(String productId) async {
    try {
      final userId = await SupabaseService.getUserId();
      if (userId == null) {
        Get.snackbar('Error', 'Please login to add favorites');
        return;
      }
      
      final favoriteData = {
        'user_id': userId,
        'product_id': productId,
      };
      
      await SupabaseService.insertData('favorites', favoriteData);
    } catch (e) {
      error.value = 'Failed to add to favorites: $e';
      print('Error adding to favorites: $e');
    }
  }
  
  Future<void> removeFromFavorites(String productId) async {
    try {
      final userId = await SupabaseService.getUserId();
      if (userId == null) return;
      
      // Find and delete the favorite record
      final response = await SupabaseService.client
          .from('favorites')
          .select('id')
          .eq('user_id', userId)
          .eq('product_id', productId)
          .single();
      
      if (response != null) {
        await SupabaseService.deleteData('favorites', response['id']);
      }
    } catch (e) {
      error.value = 'Failed to remove from favorites: $e';
      print('Error removing from favorites: $e');
    }
  }
  
  Future<List<String>> fetchUserFavorites() async {
    try {
      final userId = await SupabaseService.getUserId();
      if (userId == null) return [];
      
      final response = await SupabaseService.fetchUserData('favorites', userId);
      
      return response
          .map((item) => item['product_id'] as String)
          .toList();
    } catch (e) {
      error.value = 'Failed to fetch favorites: $e';
      print('Error fetching favorites: $e');
      return [];
    }
  }
}