import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/splash_screen.dart';
import 'utils/theme.dart';
import 'controllers/cart_controller.dart';
import 'controllers/favorites_controller.dart';
import 'controllers/user_controller.dart';
import 'controllers/auth_controller.dart';
import 'services/product_service.dart';
import 'services/cart_service.dart';
import 'services/user_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://guivlmeaduybsmapgrvu.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imd1aXZsbWVhZHV5YnNtYXBncnZ1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY4MTkwNjYsImV4cCI6MjA4MjM5NTA2Nn0.oc60Sltu7S4E5oM_UZxF4u2ZtLKGtqA02Rxmx75ROoE',
  );
  
  Get.put(AuthController());
  Get.put(ProductService());
  Get.put(CartService());
  Get.put(UserService());
  Get.put(CartController());
  Get.put(FavoritesController());
  Get.put(UserController());
  
  runApp(const SlipkytApp());
}

class SlipkytApp extends StatelessWidget {
  const SlipkytApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Slipkyt',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}