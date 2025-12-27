import 'product.dart';

class CartItem {
  final String? id;
  final Product product;
  int quantity;

  CartItem({
    this.id,
    required this.product,
    this.quantity = 1,
  });

  double get totalPrice => product.price * quantity;
  
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] as String?,
      product: Product.fromJson(json['product_data'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'product_data': product.toJson(),
      'quantity': quantity,
    };
  }
}