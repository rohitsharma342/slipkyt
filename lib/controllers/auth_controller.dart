import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/supabase_service.dart';
import '../screens/dashboard_screen.dart';
import '../screens/login_screen.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var error = ''.obs;
  var isLoggedIn = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    _checkAuthState();
    _listenToAuthChanges();
  }
  
  void _checkAuthState() {
    final user = SupabaseService.getCurrentUser();
    isLoggedIn.value = user != null;
  }
  
  void _listenToAuthChanges() {
    SupabaseService.authStateChanges().listen((data) {
      final AuthChangeEvent event = data.event;
      if (event == AuthChangeEvent.signedIn) {
        isLoggedIn.value = true;
        Get.offAll(() => const DashboardScreen());
      } else if (event == AuthChangeEvent.signedOut) {
        isLoggedIn.value = false;
        Get.offAll(() => const LoginScreen());
      }
    });
  }
  
  Future<void> signUp(String email, String password, String name) async {
    try {
      isLoading.value = true;
      error.value = '';
      
      final response = await SupabaseService.signUp(email, password, name);
      
      if (response?.user != null) {
        Get.snackbar(
          'Success',
          'Account created successfully! Please check your email for verification.',
          duration: const Duration(seconds: 3),
        );
        Get.offAll(() => const DashboardScreen());
      }
    } catch (e) {
      error.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to create account: ${e.toString()}',
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> signIn(String email, String password) async {
    try {
      isLoading.value = true;
      error.value = '';
      
      final response = await SupabaseService.signIn(email, password);
      
      if (response?.user != null) {
        Get.snackbar(
          'Success',
          'Logged in successfully!',
          duration: const Duration(seconds: 2),
        );
        Get.offAll(() => const DashboardScreen());
      }
    } catch (e) {
      error.value = e.toString();
      Get.snackbar(
        'Error',
        'Failed to login: ${e.toString()}',
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }
  
  Future<void> signOut() async {
    try {
      isLoading.value = true;
      await SupabaseService.signOut();
      Get.snackbar(
        'Success',
        'Logged out successfully!',
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to logout: ${e.toString()}',
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }
}