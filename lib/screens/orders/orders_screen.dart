import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/order_model.dart';
import '../../models/cart_item_model.dart';
import '../../models/food_item_model.dart';
import '../../providers/auth_provider.dart';
import '../../services/order_service.dart';
import '../../utils/constants.dart';
import '../../widgets/order_card.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    
    if (!authProvider.isAuthenticated) {
      return const Scaffold(
        body: Center(
          child: Text('Please sign in to view your orders'),
        ),
      );
    }

    print('OrdersScreen: Building with user ID: ${authProvider.user?.id}');

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        elevation: 0,
        actions: [
          // Debug button to add test order
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _addTestOrder(authProvider.user!.id),
          ),
          // Debug button to clear user orders
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () => _clearUserOrders(authProvider.user!.id),
          ),
          // Debug button to clear all orders
          IconButton(
            icon: const Icon(Icons.clear_all),
            onPressed: () => _clearAllOrders(),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                // Force rebuild
              });
            },
          ),
        ],
      ),
      body: StreamBuilder<List<OrderModel>>(
        stream: OrderService.getUserOrders(authProvider.user!.id),
        builder: (context, snapshot) {
          print('OrdersScreen: StreamBuilder state: ${snapshot.connectionState}');
          print('OrdersScreen: Has data: ${snapshot.hasData}');
          print('OrdersScreen: Data length: ${snapshot.data?.length ?? 0}');
          
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (snapshot.hasError) {
            print('OrdersScreen: Error: ${snapshot.error}');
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
                  Text('Error loading orders', style: AppConstants.subheadingStyle),
                  const SizedBox(height: AppConstants.paddingSmall),
                  Text(
                    'Please try again later',
                    style: AppConstants.captionStyle,
                  ),
                ],
              ),
            );
          }
          
          final orders = snapshot.data ?? [];
          print('OrdersScreen: Orders count: ${orders.length}');
          
          if (orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.receipt_long_outlined,
                    size: 64,
                    color: AppConstants.lightTextColor,
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),
                  Text('No orders yet', style: AppConstants.subheadingStyle),
                  const SizedBox(height: AppConstants.paddingSmall),
                  Text(
                    'Start ordering delicious food!',
                    style: AppConstants.captionStyle,
                  ),
                  const SizedBox(height: AppConstants.paddingLarge),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Navigate to restaurants
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.restaurant),
                    label: const Text('Browse Restaurants'),
                  ),
                ],
              ),
            );
          }
          
          return RefreshIndicator(
            onRefresh: () async {
              setState(() {
                // Force rebuild
              });
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                print('OrdersScreen: Building order card for order: ${order.id}');
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
                  child: OrderCard(
                    order: order,
                    onTap: () {
                      // Navigate to order details
                      // Navigator.of(context).push(
                      //   MaterialPageRoute(
                      //         builder: (_) => OrderDetailScreen(order: order),
                      //   ),
                      // );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  void _addTestOrder(String userId) async {
    // Create a test order
    final testFoodItem = FoodItemModel(
      id: 'test_food_1',
      name: 'Test Pizza',
      description: 'A test pizza for debugging',
      imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=300',
      price: 15.99,
      category: 'Pizza',
      restaurantId: 'test_restaurant',
      isAvailable: true,
      ingredients: ['Dough', 'Cheese', 'Tomato'],
      rating: 4.5,
      preparationTime: 20,
    );

    final testCartItem = CartItemModel(
      foodItem: testFoodItem,
      quantity: 2,
      specialInstructions: 'Extra cheese please',
    );

    try {
      final orderId = await OrderService.createOrder(
        userId: userId,
        restaurantId: 'test_restaurant',
        restaurantName: 'Test Restaurant',
        items: [testCartItem],
        subtotal: 31.98,
        deliveryFee: 2.99,
        total: 34.97,
        deliveryAddress: '123 Test Street, Test City',
        specialInstructions: 'Test order for debugging',
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Test order created: $orderId'),
          backgroundColor: AppConstants.successColor,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error creating test order: $e'),
          backgroundColor: AppConstants.errorColor,
        ),
      );
    }
  }

  void _clearAllOrders() {
    print('OrdersScreen: Clearing all orders');
    OrderService.clearAllOrders();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All orders cleared'),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }

  void _clearUserOrders(String userId) {
    print('OrdersScreen: Clearing orders for user: $userId');
    OrderService.clearUserOrders(userId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Orders cleared for user: $userId'),
        backgroundColor: AppConstants.successColor,
      ),
    );
  }
}
