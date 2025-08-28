import 'dart:async';
import '../models/restaurant_model.dart';
import '../models/food_item_model.dart';
import 'mock_restaurant_service.dart';

class RestaurantService {
  static Stream<List<RestaurantModel>> getRestaurants() {
    return MockRestaurantService.getRestaurants();
  }

  static Stream<RestaurantModel?> getRestaurantById(String id) {
    return MockRestaurantService.getRestaurantById(id);
  }

  static Stream<List<FoodItemModel>> getFoodItemsByRestaurant(String restaurantId) {
    return MockRestaurantService.getFoodItemsByRestaurant(restaurantId);
  }

  static Stream<FoodItemModel?> getFoodItemById(String id) {
    return MockRestaurantService.getFoodItemById(id);
  }

  static Stream<List<RestaurantModel>> searchRestaurants(String query) {
    return MockRestaurantService.searchRestaurants(query);
  }

  static Stream<List<RestaurantModel>> getRestaurantsByCategory(String category) {
    return MockRestaurantService.getRestaurantsByCategory(category);
  }
}
