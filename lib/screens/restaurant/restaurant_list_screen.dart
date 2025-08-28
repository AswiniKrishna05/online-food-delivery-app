import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/restaurant_model.dart';
import '../../services/restaurant_service.dart';
import '../../utils/constants.dart';
import '../../widgets/restaurant_card.dart';
import 'restaurant_detail_screen.dart';

class RestaurantListScreen extends StatefulWidget {
  const RestaurantListScreen({super.key});

  @override
  State<RestaurantListScreen> createState() => _RestaurantListScreenState();
}

class _RestaurantListScreenState extends State<RestaurantListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Restaurants'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Show search functionality
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search restaurants or cuisines...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          
          // Restaurant List
          Expanded(
            child: _searchQuery.isEmpty
                ? _buildRestaurantList()
                : _buildSearchResults(),
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantList() {
    return StreamBuilder<List<RestaurantModel>>(
      stream: RestaurantService.getRestaurants(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: AppConstants.errorColor,
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'Error loading restaurants',
                  style: AppConstants.subheadingStyle,
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Text(
                  'Please try again later',
                  style: AppConstants.captionStyle,
                ),
              ],
            ),
          );
        }
        
        final restaurants = snapshot.data ?? [];
        
        if (restaurants.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.restaurant_outlined,
                  size: 64,
                  color: AppConstants.lightTextColor,
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'No restaurants available',
                  style: AppConstants.subheadingStyle,
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Text(
                  'Check back later for new restaurants',
                  style: AppConstants.captionStyle,
                ),
              ],
            ),
          );
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          itemCount: restaurants.length,
          itemBuilder: (context, index) {
            final restaurant = restaurants[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
              child: RestaurantCard(
                restaurant: restaurant,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => RestaurantDetailScreen(restaurant: restaurant),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSearchResults() {
    return StreamBuilder<List<RestaurantModel>>(
      stream: RestaurantService.searchRestaurants(_searchQuery),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: AppConstants.errorColor,
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'Error searching restaurants',
                  style: AppConstants.subheadingStyle,
                ),
              ],
            ),
          );
        }
        
        final restaurants = snapshot.data ?? [];
        
        if (restaurants.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.search_off,
                  size: 64,
                  color: AppConstants.lightTextColor,
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                Text(
                  'No restaurants found',
                  style: AppConstants.subheadingStyle,
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Text(
                  'Try searching with different keywords',
                  style: AppConstants.captionStyle,
                ),
              ],
            ),
          );
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          itemCount: restaurants.length,
          itemBuilder: (context, index) {
            final restaurant = restaurants[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
              child: RestaurantCard(
                restaurant: restaurant,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => RestaurantDetailScreen(restaurant: restaurant),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
