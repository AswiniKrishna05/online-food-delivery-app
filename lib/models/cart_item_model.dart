import 'food_item_model.dart';

class CartItemModel {
  final FoodItemModel foodItem;
  final int quantity;
  final String? specialInstructions;

  CartItemModel({
    required this.foodItem,
    required this.quantity,
    this.specialInstructions,
  });

  double get totalPrice => foodItem.price * quantity;

  factory CartItemModel.fromMap(Map<String, dynamic> map, FoodItemModel foodItem) {
    return CartItemModel(
      foodItem: foodItem,
      quantity: map['quantity'] ?? 1,
      specialInstructions: map['specialInstructions'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'foodItemId': foodItem.id,
      'quantity': quantity,
      'specialInstructions': specialInstructions,
    };
  }

  CartItemModel copyWith({
    FoodItemModel? foodItem,
    int? quantity,
    String? specialInstructions,
  }) {
    return CartItemModel(
      foodItem: foodItem ?? this.foodItem,
      quantity: quantity ?? this.quantity,
      specialInstructions: specialInstructions ?? this.specialInstructions,
    );
  }
}
