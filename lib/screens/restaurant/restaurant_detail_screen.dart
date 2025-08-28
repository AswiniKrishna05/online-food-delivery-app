import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../models/restaurant_model.dart';
import '../../models/food_item_model.dart';
import '../../providers/cart_provider.dart';
import '../../services/restaurant_service.dart';
import '../../utils/constants.dart';
import '../../widgets/food_item_card.dart';

class RestaurantDetailScreen extends StatefulWidget {
  final RestaurantModel restaurant;

  const RestaurantDetailScreen({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantDetailScreen> createState() => _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends State<RestaurantDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Restaurant Image
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: widget.restaurant.imageUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[300],
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[300],
                  child: const Icon(Icons.restaurant, size: 50, color: Colors.grey),
                ),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          
          // Restaurant Info
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Restaurant Name
                  Text(
                    widget.restaurant.name,
                    style: AppConstants.headingStyle.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingSmall),
                  
                  // Cuisine and Rating
                  Row(
                    children: [
                      Text(
                        widget.restaurant.cuisine,
                        style: AppConstants.captionStyle,
                      ),
                      const SizedBox(width: AppConstants.paddingMedium),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 16, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(
                            widget.restaurant.rating.toString(),
                            style: AppConstants.captionStyle.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),
                  
                  // Description
                  Text(
                    widget.restaurant.description,
                    style: AppConstants.bodyStyle,
                  ),
                  const SizedBox(height: AppConstants.paddingLarge),
                  
                  // Delivery Info
                  Row(
                    children: [
                      const Icon(Icons.access_time, color: AppConstants.lightTextColor),
                      const SizedBox(width: 8),
                      Text(
                        '${widget.restaurant.deliveryTime} min delivery',
                        style: AppConstants.captionStyle,
                      ),
                      const SizedBox(width: AppConstants.paddingLarge),
                      const Icon(Icons.delivery_dining, color: AppConstants.lightTextColor),
                      const SizedBox(width: 8),
                      Text(
                        '\$${widget.restaurant.deliveryFee.toStringAsFixed(2)} delivery fee',
                        style: AppConstants.captionStyle,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.paddingLarge),
                ],
              ),
            ),
          ),
          
          // Tab Bar
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverAppBarDelegate(
              TabBar(
                controller: _tabController,
                labelColor: AppConstants.primaryColor,
                unselectedLabelColor: AppConstants.lightTextColor,
                indicatorColor: AppConstants.primaryColor,
                tabs: const [
                  Tab(text: 'Menu'),
                  Tab(text: 'Reviews'),
                ],
              ),
            ),
          ),
          
          // Tab Views
          SliverFillRemaining(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildMenuTab(),
                _buildReviewsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTab() {
    return StreamBuilder<List<FoodItemModel>>(
      stream: RestaurantService.getFoodItemsByRestaurant(widget.restaurant.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: AppConstants.errorColor),
                const SizedBox(height: AppConstants.paddingMedium),
                Text('Error loading menu', style: AppConstants.subheadingStyle),
              ],
            ),
          );
        }
        
        final foodItems = snapshot.data ?? [];
        
        if (foodItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.restaurant_menu, size: 64, color: AppConstants.lightTextColor),
                const SizedBox(height: AppConstants.paddingMedium),
                Text('No menu items available', style: AppConstants.subheadingStyle),
              ],
            ),
          );
        }
        
        // Group items by category
        final categories = <String, List<FoodItemModel>>{};
        for (final item in foodItems) {
          categories.putIfAbsent(item.category, () => []).add(item);
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories.keys.elementAt(index);
            final items = categories[category]!;
            
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category Header
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: AppConstants.paddingMedium,
                  ),
                  child: Text(
                    category,
                    style: AppConstants.subheadingStyle.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                
                // Food Items in Category
                ...items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
                  child: FoodItemCard(
                    foodItem: item,
                    onAddToCart: () => _addToCart(item),
                  ),
                )),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildReviewsTab() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.rate_review, size: 64, color: AppConstants.lightTextColor),
          SizedBox(height: AppConstants.paddingMedium),
          Text('Reviews coming soon!', style: AppConstants.subheadingStyle),
        ],
      ),
    );
  }

  void _addToCart(FoodItemModel foodItem) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    cartProvider.addToCart(foodItem);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${foodItem.name} added to cart'),
        backgroundColor: AppConstants.successColor,
        action: SnackBarAction(
          label: 'View Cart',
          textColor: Colors.white,
          onPressed: () {
            // Navigate to cart
          },
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;

  _SliverAppBarDelegate(this._tabBar);

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}
