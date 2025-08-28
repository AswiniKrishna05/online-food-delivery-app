import 'package:flutter/foundation.dart';
import '../models/cart_item_model.dart';
import '../models/food_item_model.dart';
import '../models/order_model.dart';
import '../services/order_service.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItemModel> _items = {};
  final OrderService _orderService = OrderService();

  Map<String, CartItemModel> get items => Map.unmodifiable(_items);
  
  int get itemCount => _items.length;
  
  double get subtotal {
    return _items.values.fold(0.0, (sum, item) => sum + (item.foodItem.price * item.quantity));
  }
  
  double get deliveryFee {
    // Simple delivery fee calculation
    return subtotal > 0 ? 2.99 : 0.0;
  }
  
  double get total => subtotal + deliveryFee;
  
  bool get isEmpty => _items.isEmpty;

  void addToCart(FoodItemModel foodItem, {int quantity = 1, String? specialInstructions}) {
    final key = foodItem.id;
    
    if (_items.containsKey(key)) {
      // Update existing item
      final existingItem = _items[key]!;
      _items[key] = existingItem.copyWith(
        quantity: existingItem.quantity + quantity,
        specialInstructions: specialInstructions ?? existingItem.specialInstructions,
      );
    } else {
      // Add new item
      _items[key] = CartItemModel(
        foodItem: foodItem,
        quantity: quantity,
        specialInstructions: specialInstructions,
      );
    }
    
    notifyListeners();
  }

  void removeFromCart(String foodItemId) {
    _items.remove(foodItemId);
    notifyListeners();
  }

  void updateQuantity(String foodItemId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(foodItemId);
      return;
    }
    
    if (_items.containsKey(foodItemId)) {
      final existingItem = _items[foodItemId]!;
      _items[foodItemId] = existingItem.copyWith(quantity: quantity);
      notifyListeners();
    }
  }

  void updateSpecialInstructions(String foodItemId, String? specialInstructions) {
    if (_items.containsKey(foodItemId)) {
      final existingItem = _items[foodItemId]!;
      _items[foodItemId] = existingItem.copyWith(specialInstructions: specialInstructions);
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  CartItemModel? getItem(String foodItemId) {
    return _items[foodItemId];
  }

  bool hasItem(String foodItemId) {
    return _items.containsKey(foodItemId);
  }

  int getItemQuantity(String foodItemId) {
    return _items[foodItemId]?.quantity ?? 0;
  }

  // Get restaurant ID from cart items (assuming all items are from the same restaurant)
  String? get restaurantId {
    if (_items.isEmpty) return null;
    return _items.values.first.foodItem.restaurantId;
  }

  // Get restaurant name from cart items
  String? get restaurantName {
    if (_items.isEmpty) return null;
    return _items.values.first.foodItem.restaurantId; // This should be restaurant name, but we'll use ID for now
  }

  Future<String?> placeOrder({
    required String userId,
    required String deliveryAddress,
    String? specialInstructions,
  }) async {
    if (_items.isEmpty) {
      return null;
    }

    try {
      // Get restaurant info from first item
      final firstItem = _items.values.first;
      final restaurantId = firstItem.foodItem.restaurantId;
      
      // For now, we'll use a placeholder restaurant name
      // In a real app, you'd fetch this from the restaurant service
      final restaurantName = 'Restaurant'; // This should be fetched from restaurant service
      
      final orderId = await OrderService.createOrder(
        userId: userId,
        restaurantId: restaurantId,
        restaurantName: restaurantName,
        items: _items.values.toList(),
        subtotal: subtotal,
        deliveryFee: deliveryFee,
        total: total,
        deliveryAddress: deliveryAddress,
        specialInstructions: specialInstructions,
      );

      // Clear cart after successful order
      clearCart();
      
      return orderId;
    } catch (e) {
      debugPrint('Error placing order: $e');
      return null;
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}
