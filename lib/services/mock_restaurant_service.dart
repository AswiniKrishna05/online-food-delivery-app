import 'dart:async';
import '../models/restaurant_model.dart';
import '../models/food_item_model.dart';

class MockRestaurantService {
  static final List<RestaurantModel> _mockRestaurants = [
    RestaurantModel(
      id: 'restaurant_1',
      name: 'Pizza Palace',
      description: 'Delicious pizzas with fresh ingredients',
      imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400',
      rating: 4.5,
      deliveryTime: 30,
      deliveryFee: 2.99,
      cuisine: 'Italian',
      isOpen: true,
      categories: ['Pizza', 'Pasta', 'Salads'],
    ),
    RestaurantModel(
      id: 'restaurant_2',
      name: 'Burger House',
      description: 'Juicy burgers and crispy fries',
      imageUrl: 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=400',
      rating: 4.2,
      deliveryTime: 25,
      deliveryFee: 1.99,
      cuisine: 'American',
      isOpen: true,
      categories: ['Burgers', 'Fries', 'Drinks'],
    ),
    RestaurantModel(
      id: 'restaurant_3',
      name: 'Sushi Express',
      description: 'Fresh sushi and Japanese cuisine',
      imageUrl: 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=400',
      rating: 4.7,
      deliveryTime: 35,
      deliveryFee: 3.99,
      cuisine: 'Japanese',
      isOpen: true,
      categories: ['Sushi', 'Ramen', 'Bento'],
    ),
  ];

  static final Map<String, List<FoodItemModel>> _mockFoodItems = {
    'restaurant_1': [
      FoodItemModel(
        id: 'food_1_1',
        name: 'Margherita Pizza',
        description: 'Classic tomato sauce with mozzarella cheese',
        imageUrl: 'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?w=300',
        price: 12.99,
        category: 'Pizza',
        restaurantId: 'restaurant_1',
        isAvailable: true,
        ingredients: ['Tomato sauce', 'Mozzarella', 'Basil'],
        rating: 4.5,
        preparationTime: 15,
      ),
      FoodItemModel(
        id: 'food_1_2',
        name: 'Pepperoni Pizza',
        description: 'Spicy pepperoni with melted cheese',
        imageUrl: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=300',
        price: 14.99,
        category: 'Pizza',
        restaurantId: 'restaurant_1',
        isAvailable: true,
        ingredients: ['Tomato sauce', 'Mozzarella', 'Pepperoni'],
        rating: 4.3,
        preparationTime: 18,
      ),
      FoodItemModel(
        id: 'food_1_3',
        name: 'Caesar Salad',
        description: 'Fresh romaine lettuce with Caesar dressing',
        imageUrl: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=300',
        price: 8.99,
        category: 'Salads',
        restaurantId: 'restaurant_1',
        isAvailable: true,
        ingredients: ['Romaine lettuce', 'Parmesan', 'Croutons'],
        rating: 4.1,
        preparationTime: 8,
      ),
    ],
    'restaurant_2': [
      FoodItemModel(
        id: 'food_2_1',
        name: 'Classic Burger',
        description: 'Beef patty with lettuce, tomato, and cheese',
        imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=300',
        price: 9.99,
        category: 'Burgers',
        restaurantId: 'restaurant_2',
        isAvailable: true,
        ingredients: ['Beef patty', 'Lettuce', 'Tomato', 'Cheese'],
        rating: 4.4,
        preparationTime: 12,
      ),
      FoodItemModel(
        id: 'food_2_2',
        name: 'Chicken Burger',
        description: 'Grilled chicken breast with special sauce',
        imageUrl: 'https://images.unsplash.com/photo-1606755962773-d324e0a13086?w=300',
        price: 10.99,
        category: 'Burgers',
        restaurantId: 'restaurant_2',
        isAvailable: true,
        ingredients: ['Chicken breast', 'Lettuce', 'Special sauce'],
        rating: 4.2,
        preparationTime: 10,
      ),
      FoodItemModel(
        id: 'food_2_3',
        name: 'French Fries',
        description: 'Crispy golden fries with sea salt',
        imageUrl: 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=300',
        price: 4.99,
        category: 'Fries',
        restaurantId: 'restaurant_2',
        isAvailable: true,
        ingredients: ['Potatoes', 'Sea salt', 'Vegetable oil'],
        rating: 4.0,
        preparationTime: 5,
      ),
    ],
    'restaurant_3': [
      FoodItemModel(
        id: 'food_3_1',
        name: 'California Roll',
        description: 'Crab, avocado, and cucumber roll',
        imageUrl: 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=300',
        price: 11.99,
        category: 'Sushi',
        restaurantId: 'restaurant_3',
        isAvailable: true,
        ingredients: ['Crab', 'Avocado', 'Cucumber', 'Rice'],
        rating: 4.6,
        preparationTime: 8,
      ),
      FoodItemModel(
        id: 'food_3_2',
        name: 'Salmon Nigiri',
        description: 'Fresh salmon over seasoned rice',
        imageUrl: 'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=300',
        price: 13.99,
        category: 'Sushi',
        restaurantId: 'restaurant_3',
        isAvailable: true,
        ingredients: ['Salmon', 'Rice', 'Wasabi'],
        rating: 4.8,
        preparationTime: 6,
      ),
      FoodItemModel(
        id: 'food_3_3',
        name: 'Tonkotsu Ramen',
        description: 'Rich pork broth with noodles and toppings',
        imageUrl: 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=300',
        price: 15.99,
        category: 'Ramen',
        restaurantId: 'restaurant_3',
        isAvailable: true,
        ingredients: ['Pork broth', 'Noodles', 'Pork belly', 'Egg'],
        rating: 4.7,
        preparationTime: 12,
      ),
    ],
  };

  static Stream<List<RestaurantModel>> getRestaurants() {
    return Stream.value(_mockRestaurants);
  }

  static Stream<RestaurantModel?> getRestaurantById(String id) {
    final restaurant = _mockRestaurants.firstWhere(
      (r) => r.id == id,
      orElse: () => throw Exception('Restaurant not found'),
    );
    return Stream.value(restaurant);
  }

  static Stream<List<FoodItemModel>> getFoodItemsByRestaurant(String restaurantId) {
    final foodItems = _mockFoodItems[restaurantId] ?? [];
    return Stream.value(foodItems);
  }

  static Stream<FoodItemModel?> getFoodItemById(String id) {
    FoodItemModel? foodItem;
    for (final items in _mockFoodItems.values) {
      try {
        foodItem = items.firstWhere((item) => item.id == id);
        break;
      } catch (e) {
        continue;
      }
    }
    return Stream.value(foodItem);
  }

  static Stream<List<RestaurantModel>> searchRestaurants(String query) {
    final results = _mockRestaurants.where((restaurant) {
      return restaurant.name.toLowerCase().contains(query.toLowerCase()) ||
             restaurant.cuisine.toLowerCase().contains(query.toLowerCase()) ||
             restaurant.categories.any((category) => 
               category.toLowerCase().contains(query.toLowerCase()));
    }).toList();
    return Stream.value(results);
  }

  static Stream<List<RestaurantModel>> getRestaurantsByCategory(String category) {
    final results = _mockRestaurants.where((restaurant) {
      return restaurant.categories.contains(category);
    }).toList();
    return Stream.value(results);
  }
}
