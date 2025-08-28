import 'dart:async';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';
import 'mock_order_service.dart';

class OrderService {
  static Stream<List<OrderModel>> getUserOrders(String userId) {
    return MockOrderService.getUserOrders(userId);
  }

  static Future<OrderModel?> getOrderById(String orderId) async {
    return await MockOrderService.getOrderById(orderId);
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
    return await MockOrderService.createOrder(
      userId: userId,
      restaurantId: restaurantId,
      restaurantName: restaurantName,
      items: items,
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      total: total,
      deliveryAddress: deliveryAddress,
      specialInstructions: specialInstructions,
    );
  }

  static Future<void> updateOrderStatus(String orderId, OrderStatus status) async {
    await MockOrderService.updateOrderStatus(orderId, status);
  }

  static Stream<List<OrderModel>> getRestaurantOrders(String restaurantId) {
    return MockOrderService.getRestaurantOrders(restaurantId);
  }

  static void clearAllOrders() {
    MockOrderService.clearAllOrders();
  }

  static void clearUserOrders(String userId) {
    MockOrderService.clearUserOrders(userId);
  }

  static List<OrderModel> getAllOrders() {
    return MockOrderService.getAllOrders();
  }

  static List<OrderModel> getUserOrdersList(String userId) {
    return MockOrderService.getUserOrdersList(userId);
  }
}
