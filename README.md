# 🍕 Food Delivery App

A comprehensive Flutter food delivery application similar to Zomato/Swiggy with Firebase backend and state management using Provider.

## ✨ Features

### 🔐 Authentication
- **Email/Password Sign Up & Login**: Secure user registration and authentication
- **Google Sign-In**: One-click authentication using Google accounts
- **User Profile Management**: Store and manage user details in Firestore

### 🏪 Restaurant & Menu Management
- **Restaurant Listing**: Display restaurants with images, ratings, delivery times
- **Menu Items**: Browse food items with prices, descriptions, and images
- **Search Functionality**: Search restaurants by name or cuisine type
- **Category Filtering**: Filter restaurants by food categories

### 🛒 Shopping Cart
- **Add/Remove Items**: Add food items to cart and remove them
- **Quantity Management**: Update item quantities dynamically
- **Real-time Total**: Calculate total price including delivery fees
- **Cart Persistence**: Save cart data in Firestore

### 📦 Order Management
- **Order Placement**: Place orders with delivery address and special instructions
- **Order History**: View all past orders with status tracking
- **Order Status**: Track order status (pending, confirmed, preparing, delivered, etc.)
- **Order Details**: View complete order information

### 👤 User Profile
- **Profile Information**: Display user details and account information
- **Edit Profile**: Update user information
- **Settings**: Access app settings and preferences
- **Logout**: Secure logout functionality

## 🛠️ Technical Stack

### Frontend
- **Flutter**: Cross-platform mobile app development
- **Provider**: State management solution
- **Material Design**: Modern UI components and design system

### Backend
- **Firebase Authentication**: User authentication and management
- **Cloud Firestore**: NoSQL database for data storage
- **Firebase Storage**: Image storage for restaurants and food items

### Dependencies
- `firebase_core`: Firebase initialization
- `firebase_auth`: Authentication services
- `cloud_firestore`: Database operations
- `google_sign_in`: Google authentication
- `provider`: State management
- `cached_network_image`: Image caching and loading
- `intl`: Internationalization and date formatting

## 📱 App Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── user_model.dart
│   ├── restaurant_model.dart
│   ├── food_item_model.dart
│   ├── cart_item_model.dart
│   └── order_model.dart
├── providers/                # State management
│   ├── auth_provider.dart
│   └── cart_provider.dart
├── services/                 # Firebase services
│   ├── firebase_service.dart
│   ├── auth_service.dart
│   ├── restaurant_service.dart
│   └── order_service.dart
├── screens/                  # UI screens
│   ├── splash_screen.dart
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── restaurant/
│   │   ├── restaurant_list_screen.dart
│   │   └── restaurant_detail_screen.dart
│   ├── cart/
│   │   └── cart_screen.dart
│   ├── checkout/
│   │   └── checkout_screen.dart
│   ├── orders/
│   │   └── orders_screen.dart
│   └── profile/
│       └── profile_screen.dart
├── widgets/                  # Reusable widgets
│   ├── restaurant_card.dart
│   ├── food_item_card.dart
│   ├── cart_item_widget.dart
│   └── order_card.dart
└── utils/                    # Utilities
    └── constants.dart
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Firebase project

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd online_food_delivery_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a new Firebase project
   - Enable Authentication (Email/Password and Google Sign-In)
   - Enable Cloud Firestore
   - Download and add `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Configure Firebase in your project

4. **Run the app**
   ```bash
   flutter run
   ```

## 📊 Database Schema

### Users Collection
```json
{
  "id": "user_id",
  "email": "user@example.com",
  "name": "User Name",
  "phone": "+1234567890",
  "address": "User Address",
  "profileImage": "image_url",
  "createdAt": "timestamp"
}
```

### Restaurants Collection
```json
{
  "id": "restaurant_id",
  "name": "Restaurant Name",
  "description": "Restaurant description",
  "imageUrl": "restaurant_image_url",
  "rating": 4.5,
  "deliveryTime": 30,
  "deliveryFee": 2.99,
  "cuisine": "Italian",
  "isOpen": true,
  "categories": ["Pizza", "Pasta"]
}
```

### Food Items Collection
```json
{
  "id": "food_item_id",
  "name": "Food Item Name",
  "description": "Food description",
  "imageUrl": "food_image_url",
  "price": 12.99,
  "category": "Pizza",
  "restaurantId": "restaurant_id",
  "isAvailable": true,
  "ingredients": ["ingredient1", "ingredient2"],
  "rating": 4.2,
  "preparationTime": 15
}
```

### Orders Collection
```json
{
  "id": "order_id",
  "userId": "user_id",
  "restaurantId": "restaurant_id",
  "restaurantName": "Restaurant Name",
  "items": [{"foodItemId": "item_id", "quantity": 2}],
  "subtotal": 25.98,
  "deliveryFee": 2.99,
  "total": 28.97,
  "status": "pending",
  "orderTime": "timestamp",
  "deliveryAddress": "Delivery address",
  "specialInstructions": "Special instructions"
}
```

## 🎨 UI/UX Features

- **Modern Design**: Clean and intuitive user interface
- **Responsive Layout**: Works on different screen sizes
- **Loading States**: Proper loading indicators and error handling
- **Image Caching**: Efficient image loading and caching
- **Smooth Animations**: Pleasant user experience with animations
- **Error Handling**: Comprehensive error handling and user feedback

## 🔧 Configuration

### Firebase Configuration
1. Enable Authentication methods in Firebase Console
2. Set up Firestore security rules
3. Configure Google Sign-In (for Google authentication)

### Environment Variables
- Add Firebase configuration files to respective platform folders
- Configure API keys and project settings

## 📱 Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web (basic support)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for the backend services
- Provider package for state management
- All contributors and maintainers

## 📞 Support

For support and questions, please open an issue in the repository or contact the development team.

---

**Happy Coding! 🚀**
