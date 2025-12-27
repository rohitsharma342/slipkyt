import '../models/product.dart';
import '../models/user.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class StaticData {
  static List<Product> get products => [
    Product(
      id: '1',
      title: 'Handmade Origami Flowers',
      description: 'Beautiful handcrafted origami flowers perfect for decoration. Made with high-quality paper in various colors.',
      price: 25.99,
      images: [
        'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=500',
        'https://images.unsplash.com/photo-1544551763-46a013bb70d5?w=500',
      ],
      category: 'Origami',
      stock: 15,
      isTrending: true,
      rating: 4.8,
    ),
    Product(
      id: '2',
      title: 'Vintage Scrapbook Kit',
      description: 'Complete scrapbook kit with vintage-themed papers, stickers, and embellishments.',
      price: 42.50,
      images: [
        'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?w=500',
        'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=500',
      ],
      category: 'Scrapbook',
      stock: 8,
      isTrending: true,
      rating: 4.6,
    ),
    Product(
      id: '3',
      title: 'Birthday Card Collection',
      description: 'Set of 10 handmade birthday cards with unique designs and premium paper quality.',
      price: 18.99,
      images: [
        'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?w=500',
      ],
      category: 'Cards',
      stock: 20,
      rating: 4.7,
    ),
    Product(
      id: '4',
      title: 'Paper Craft Decorations',
      description: 'Colorful paper decorations for parties and special occasions. Easy to assemble.',
      price: 32.00,
      images: [
        'https://images.unsplash.com/photo-1544551763-46a013bb70d5?w=500',
      ],
      category: 'Decorations',
      stock: 12,
      rating: 4.5,
    ),
    Product(
      id: '5',
      title: 'Premium Craft Paper Set',
      description: 'High-quality craft paper in various colors and textures. Perfect for all paper craft projects.',
      price: 15.75,
      images: [
        'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=500',
      ],
      category: 'Supplies',
      stock: 30,
      isTrending: true,
      rating: 4.9,
    ),
    Product(
      id: '6',
      title: 'Origami Animal Set',
      description: 'Cute origami animals including cranes, butterflies, and elephants. Perfect for gifts.',
      price: 28.99,
      images: [
        'https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=500',
      ],
      category: 'Origami',
      stock: 18,
      rating: 4.7,
    ),
  ];

  static User get currentUser => User(
    id: 'user1',
    name: 'Jane Smith',
    email: 'jane.smith@example.com',
  );

  static List<Order> get orderHistory => [
    Order(
      id: 'order1',
      items: [
        CartItem(product: products[0], quantity: 2),
        CartItem(product: products[1], quantity: 1),
      ],
      total: 94.48,
      orderDate: DateTime.now().subtract(const Duration(days: 5)),
      status: 'Delivered',
    ),
    Order(
      id: 'order2',
      items: [
        CartItem(product: products[2], quantity: 1),
      ],
      total: 18.99,
      orderDate: DateTime.now().subtract(const Duration(days: 12)),
      status: 'Delivered',
    ),
  ];
}