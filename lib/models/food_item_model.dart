class FoodItemModel {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double price;
  final String category;
  final String restaurantId;
  final bool isAvailable;
  final List<String> ingredients;
  final double? rating;
  final int? preparationTime; // in minutes

  FoodItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.category,
    required this.restaurantId,
    required this.isAvailable,
    required this.ingredients,
    this.rating,
    this.preparationTime,
  });

  factory FoodItemModel.fromMap(Map<String, dynamic> map) {
    return FoodItemModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      category: map['category'] ?? '',
      restaurantId: map['restaurantId'] ?? '',
      isAvailable: map['isAvailable'] ?? true,
      ingredients: List<String>.from(map['ingredients'] ?? []),
      rating: map['rating'] != null ? (map['rating'] as num).toDouble() : null,
      preparationTime: map['preparationTime'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'price': price,
      'category': category,
      'restaurantId': restaurantId,
      'isAvailable': isAvailable,
      'ingredients': ingredients,
      'rating': rating,
      'preparationTime': preparationTime,
    };
  }
}
