import 'product.dart';

// This is the blueprint for an item sitting in the cart.
class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1, // It always starts with at least 1!
  });

  // A handy math tool to calculate the total price of this specific line
  double get totalPrice => product.price * quantity;
}