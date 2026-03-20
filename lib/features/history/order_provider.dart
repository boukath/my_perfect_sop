import 'package:flutter/material.dart';
import '../../data/models/order.dart';

// This brain just remembers every order that gets paid for!
class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [];

  // We reverse it so the newest orders show up at the top of the list
  List<Order> get orders => _orders.reversed.toList();

  void saveOrder(Order newOrder) {
    _orders.add(newOrder);
    notifyListeners();
  }
}