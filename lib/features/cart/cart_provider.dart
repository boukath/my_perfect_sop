import 'package:flutter/material.dart';
import '../../data/models/product.dart';
import '../../data/models/cart_item.dart';
import '../../core/config/config.dart';

class CartProvider extends ChangeNotifier {
  // 1. THE FILING CABINET: Stores multiple carts, labeled by their Ticket Name (e.g., "Table 1")
  final Map<String, List<CartItem>> _tickets = {
    'Retail': [] // We start with one default empty folder for Retail mode
  };

  // 2. THE ACTIVE FOLDER: Which table are we looking at right now?
  String _activeTicketId = 'Retail';

  String get activeTicketId => _activeTicketId;

  // 3. THE SWITCHER: When the waiter clicks a table, we switch folders!
  void setActiveTicket(String ticketId) {
    _activeTicketId = ticketId;

    // If this table doesn't have a folder yet, make a fresh empty one!
    if (!_tickets.containsKey(ticketId)) {
      _tickets[ticketId] = [];
    }
    notifyListeners(); // Shouts "UPDATE THE SCREEN!"
  }

  // 4. THE MAGIC: Now, whenever the app asks for "items", we only give them the ACTIVE folder!
  List<CartItem> get items => _tickets[_activeTicketId]!;

  // Add item to the active folder
  void addToCart(Product product) {
    final activeItems = _tickets[_activeTicketId]!;

    for (var item in activeItems) {
      if (item.product.id == product.id) {
        item.quantity++;
        notifyListeners();
        return;
      }
    }
    activeItems.add(CartItem(product: product, quantity: 1));
    notifyListeners();
  }

  // Remove item from the active folder
  void removeItem(Product product) {
    final activeItems = _tickets[_activeTicketId]!;
    final index = activeItems.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      if (activeItems[index].quantity > 1) {
        activeItems[index].quantity--;
      } else {
        activeItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  // All the math automatically uses the active folder now!
  double get subtotal {
    double total = 0;
    for (var item in items) {
      total += item.totalPrice;
    }
    return total;
  }

  double get taxAmount => subtotal * AppConfig.taxRate;
  double get grandTotal => subtotal + taxAmount;

  // Wipes only the active table's cart
  void clearCart() {
    _tickets[_activeTicketId]?.clear();
    notifyListeners();
  }
}