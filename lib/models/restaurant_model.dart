class RestaurantModel {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final double rating;
  final int deliveryTime; // in minutes
  final double deliveryFee;
  final String cuisine;
  final bool isOpen;
  final List<String> categories;

  RestaurantModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.deliveryTime,
    required this.deliveryFee,
    required this.cuisine,
    required this.isOpen,
    required this.categories,
  });

  factory RestaurantModel.fromMap(Map<String, dynamic> map) {
    return RestaurantModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      rating: (map['rating'] ?? 0.0).toDouble(),
      deliveryTime: map['deliveryTime'] ?? 30,
      deliveryFee: (map['deliveryFee'] ?? 0.0).toDouble(),
      cuisine: map['cuisine'] ?? '',
      isOpen: map['isOpen'] ?? true,
      categories: List<String>.from(map['categories'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'rating': rating,
      'deliveryTime': deliveryTime,
      'deliveryFee': deliveryFee,
      'cuisine': cuisine,
      'isOpen': isOpen,
      'categories': categories,
    };
  }
}
