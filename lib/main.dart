import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'screens/splash_screen.dart';
import 'utils/theme.dart';
import 'controllers/cart_controller.dart';
import 'controllers/favorites_controller.dart';
import 'controllers/user_controller.dart';

void main() {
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