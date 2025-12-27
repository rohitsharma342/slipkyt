import 'package:get/get.dart';
import '../models/user.dart';
import '../models/order.dart';
import '../services/static_data.dart';

class UserController extends GetxController {
  final Rx<User?> _currentUser = Rx<User?>(null);
  final RxList<Order> _orderHistory = <Order>[].obs;
  
  User? get currentUser => _currentUser.value;
  List<Order> get orderHistory => _orderHistory;
  
  @override
  void onInit() {
    super.onInit();
    _currentUser.value = StaticData.currentUser;
    _orderHistory.addAll(StaticData.orderHistory);
  }
  
  void updateUser(User user) {
    _currentUser.value = user;
  }
  
  void logout() {
    _currentUser.value = null;
    _orderHistory.clear();
    Get.snackbar(
      'Logged Out',
      'You have been logged out successfully',
      duration: const Duration(seconds: 2),
    );
  }
}