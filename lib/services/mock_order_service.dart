import 'dart:async';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';
import '../models/food_item_model.dart';
import 'mock_restaurant_service.dart';

class MockOrderService {
  static final List<OrderModel> _mockOrders = [];
  static final StreamController<List<OrderModel>> _ordersController = 
      StreamController<List<OrderModel>>.broadcast();

  static Stream<List<OrderModel>> getUserOrders(String userId) {
    final userOrders = _mockOrders.where((order) => order.userId == userId).toList();
    print('MockOrderService: Getting orders for user $userId, found ${userOrders.length} orders');
    print('MockOrderService: Total orders in memory: ${_mockOrders.length}');
    
    // Emit current orders immediately
    _ordersController.add(_mockOrders);
    
    // Return a stream that filters for the specific user
    return _ordersController.stream.map((orders) {
      return orders.where((order) => order.userId == userId).toList();
    });
  }

  static Future<OrderModel?> getOrderById(String orderId) async {
    try {
      final order = _mockOrders.firstWhere((order) => order.id == orderId);
      return order;
    } catch (e) {
      return null;
    }
  }

  static Future<String> createOrder({
    required String userId,
    required String restaurantId,
    required String restaurantName,
    required List<CartItemModel> items,
    required double subtotal,
    required double deliveryFee,
    required double total,
    required String deliveryAddress,
    String? specialInstructions,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    final orderId = 'order_${DateTime.now().millisecondsSinceEpoch}';
    
    final order = OrderModel(
      id: orderId,
      userId: userId,
      restaurantId: restaurantId,
      restaurantName: restaurantName,
      items: items,
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      total: total,
      status: OrderStatus.pending,
      orderTime: DateTime.now(),
      deliveryTime: null,
      deliveryAddress: deliveryAddress,
      specialInstructions: specialInstructions,
    );

    _mockOrders.add(order);
    print('MockOrderService: Created order $orderId for user $userId');
    print('MockOrderService: Total orders in memory: ${_mockOrders.length}');
    
    // Emit updated orders list
    _ordersController.add(_mockOrders);
    
    return orderId;
  }

  static Future<void> updateOrderStatus(String orderId, OrderStatus status) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    final orderIndex = _mockOrders.indexWhere((order) => order.id == orderId);
    if (orderIndex != -1) {
      _mockOrders[orderIndex] = _mockOrders[orderIndex].copyWith(status: status);
      // Emit updated orders list
      _ordersController.add(_mockOrders);
    }
  }

  static Stream<List<OrderModel>> getRestaurantOrders(String restaurantId) {
    final restaurantOrders = _mockOrders.where((order) => order.restaurantId == restaurantId).toList();
    return Stream.value(restaurantOrders);
  }

  // Helper method to get restaurant name from restaurant ID
  static Future<String> getRestaurantName(String restaurantId) async {
    try {
      final restaurant = await MockRestaurantService.getRestaurantById(restaurantId).first;
      return restaurant?.name ?? 'Unknown Restaurant';
    } catch (e) {
      return 'Unknown Restaurant';
    }
  }

  // Helper method to get all orders for debugging
  static List<OrderModel> getAllOrders() {
    return List.from(_mockOrders);
  }

  // Helper method to get orders for a specific user (for debugging)
  static List<OrderModel> getUserOrdersList(String userId) {
    return _mockOrders.where((order) => order.userId == userId).toList();
  }

  // Helper method to clear all orders for testing
  static void clearAllOrders() {
    print('MockOrderService: Clearing all orders');
    _mockOrders.clear();
    _ordersController.add(_mockOrders);
    print('MockOrderService: All orders cleared');
  }

  // Helper method to clear orders for a specific user
  static void clearUserOrders(String userId) {
    print('MockOrderService: Clearing orders for user: $userId');
    _mockOrders.removeWhere((order) => order.userId == userId);
    _ordersController.add(_mockOrders);
    print('MockOrderService: Orders cleared for user: $userId');
  }

  static void dispose() {
    _ordersController.close();
  }
}
