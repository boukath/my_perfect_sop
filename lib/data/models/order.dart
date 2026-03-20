import 'cart_item.dart';

class Order {
  final String orderId;
  final DateTime timestamp;
  final List<CartItem> items; // A copy of what was in the cart
  final double grandTotal;
  final double taxAmount;

  Order({
    required this.orderId,
    required this.timestamp,
    required this.items,
    required this.grandTotal,
    required this.taxAmount,
  });
}