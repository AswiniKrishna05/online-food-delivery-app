import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/cart_item_model.dart';
import '../../providers/cart_provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/cart_item_widget.dart';
import '../checkout/checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        elevation: 0,
        actions: [
          if (!cartProvider.isEmpty)
            IconButton(
              icon: const Icon(Icons.clear_all),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Clear Cart'),
                    content: const Text('Are you sure you want to clear your cart?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          cartProvider.clearCart();
                          Navigator.of(context).pop();
                        },
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: cartProvider.isEmpty
          ? _buildEmptyCart(context)
          : _buildCartContent(context, cartProvider, authProvider),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.shopping_cart_outlined,
            size: 100,
            color: AppConstants.lightTextColor,
          ),
          const SizedBox(height: AppConstants.paddingLarge),
          Text(
            'Your cart is empty',
            style: AppConstants.headingStyle,
          ),
          const SizedBox(height: AppConstants.paddingMedium),
          Text(
            'Add some delicious food to get started!',
            style: AppConstants.captionStyle,
            textAlign: TextAlign.center,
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

  Widget _buildCartContent(BuildContext context, CartProvider cartProvider, AuthProvider authProvider) {
    final cartItems = cartProvider.items.values.toList();
    
    return Column(
      children: [
        // Cart Items List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              final cartItem = cartItems[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
                child: CartItemWidget(
                  cartItem: cartItem,
                  onQuantityChanged: (quantity) {
                    cartProvider.updateQuantity(cartItem.foodItem.id, quantity);
                  },
                  onRemove: () {
                    cartProvider.removeFromCart(cartItem.foodItem.id);
                  },
                ),
              );
            },
          ),
        ),
        
        // Cart Summary
        Container(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Column(
            children: [
              // Price Breakdown
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Subtotal', style: AppConstants.bodyStyle),
                  Text('\$${cartProvider.subtotal.toStringAsFixed(2)}', style: AppConstants.bodyStyle),
                ],
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Delivery Fee', style: AppConstants.bodyStyle),
                  Text('\$${cartProvider.deliveryFee.toStringAsFixed(2)}', style: AppConstants.bodyStyle),
                ],
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total',
                    style: AppConstants.headingStyle.copyWith(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '\$${cartProvider.total.toStringAsFixed(2)}',
                    style: AppConstants.headingStyle.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppConstants.primaryColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingLarge),
              
              // Checkout Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: authProvider.isAuthenticated
                      ? () => _navigateToCheckout(context, cartProvider)
                      : () => _showLoginDialog(context),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: AppConstants.paddingMedium),
                  ),
                  child: Text(
                    authProvider.isAuthenticated ? 'Proceed to Checkout' : 'Sign In to Checkout',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _navigateToCheckout(BuildContext context, CartProvider cartProvider) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CheckoutScreen(cartProvider: cartProvider),
      ),
    );
  }

  void _showLoginDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign In Required'),
        content: const Text('Please sign in to proceed with checkout.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Navigate to login screen
              // Navigator.of(context).pushReplacement(
              //   MaterialPageRoute(builder: (_) => const LoginScreen()),
              // );
            },
            child: const Text('Sign In'),
          ),
        ],
      ),
    );
  }
}
