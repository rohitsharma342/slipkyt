import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:badges/badges.dart' as badges;
import '../models/product.dart';
import '../services/static_data.dart';
import '../utils/constants.dart';
import '../widgets/product_card.dart';
import '../widgets/trending_carousel.dart';
import '../widgets/bottom_nav_bar.dart';
import '../controllers/cart_controller.dart';
import '../controllers/favorites_controller.dart';
import 'product_details_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _searchController = TextEditingController();
  final CartController cartController = Get.find<CartController>();
  final FavoritesController favoritesController = Get.find<FavoritesController>();
  
  String selectedCategory = 'All';
  String searchQuery = '';
  int currentIndex = 0;
  
  List<Product> get filteredProducts {
    List<Product> products = StaticData.products;
    
    if (selectedCategory != 'All') {
      products = products.where((p) => p.category == selectedCategory).toList();
    }
    
    if (searchQuery.isNotEmpty) {
      products = products.where((p) => 
        p.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
        p.description.toLowerCase().contains(searchQuery.toLowerCase())
      ).toList();
    }
    
    return products;
  }
  
  List<Product> get trendingProducts {
    return StaticData.products.where((p) => p.isTrending).toList();
  }
  
  Widget _buildHomeContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppConstants.lightGreyColor,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: TextField(
                          controller: _searchController,
                          decoration: const InputDecoration(
                            hintText: 'Search paper crafts...',
                            prefixIcon: Icon(Icons.search),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          ),
                          onChanged: (value) {
                            setState(() {
                              searchQuery = value;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Obx(() => badges.Badge(
                      badgeContent: Text(
                        cartController.itemCount.toString(),
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                      showBadge: cartController.itemCount > 0,
                      child: IconButton(
                        icon: const Icon(Icons.shopping_cart),
                        onPressed: () {
                          Get.to(() => const CartScreen());
                        },
                      ),
                    )),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 40,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: AppConstants.categories.length,
                    itemBuilder: (context, index) {
                      final category = AppConstants.categories[index];
                      final isSelected = selectedCategory == category;
                      return Container(
                        margin: const EdgeInsets.only(right: 12),
                        child: FilterChip(
                          label: Text(category),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              selectedCategory = category;
                            });
                          },
                          backgroundColor: AppConstants.lightGreyColor,
                          selectedColor: AppConstants.primaryColor.withOpacity(0.2),
                          labelStyle: TextStyle(
                            color: isSelected ? AppConstants.primaryColor : AppConstants.textColor,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          ...[
            if (trendingProducts.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Trending Now',
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
            if (trendingProducts.isNotEmpty) const SizedBox(height: 12),
            if (trendingProducts.isNotEmpty)
              TrendingCarousel(
                products: trendingProducts,
                onProductTap: (product) {
                  Get.to(() => ProductDetailsScreen(product: product));
                },
              ),
            if (trendingProducts.isNotEmpty) const SizedBox(height: 20),
          ],
          Obx(() {
            if (favoritesController.favorites.isNotEmpty) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Your Favorites',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              currentIndex = 1;
                            });
                          },
                          child: const Text('View All'),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 220,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: favoritesController.favorites.take(3).length,
                      itemBuilder: (context, index) {
                        final product = favoritesController.favorites[index];
                        return Container(
                          width: 160,
                          margin: const EdgeInsets.only(right: 12),
                          child: ProductCard(
                            product: product,
                            onTap: () {
                              Get.to(() => ProductDetailsScreen(product: product));
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            }
            return const SizedBox.shrink();
          }),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'All Products',
              style: Theme.of(context).textTheme.displayMedium,
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    Get.to(() => ProductDetailsScreen(product: product));
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
  
  Widget _buildFavoritesContent() {
    return Obx(() {
      if (favoritesController.favorites.isEmpty) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.favorite_border,
                size: 64,
                color: AppConstants.greyColor,
              ),
              SizedBox(height: 16),
              Text(
                'No favorites yet',
                style: TextStyle(
                  fontSize: 18,
                  color: AppConstants.greyColor,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Start adding products to your favorites',
                style: TextStyle(
                  color: AppConstants.greyColor,
                ),
              ),
            ],
          ),
        );
      }
      
      return Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: favoritesController.favorites.length,
          itemBuilder: (context, index) {
            final product = favoritesController.favorites[index];
            return ProductCard(
              product: product,
              onTap: () {
                Get.to(() => ProductDetailsScreen(product: product));
              },
            );
          },
        ),
      );
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          currentIndex == 0 ? 'Discover' : currentIndex == 1 ? 'Favorites' : 'Profile',
          style: Theme.of(context).textTheme.displayMedium,
        ),
        centerTitle: false,
      ),
      body: IndexedStack(
        index: currentIndex,
        children: [
          _buildHomeContent(),
          _buildFavoritesContent(),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}