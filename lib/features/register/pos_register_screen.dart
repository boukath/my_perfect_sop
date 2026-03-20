import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart/cart_provider.dart';
import '../catalog/catalog_screen.dart';
import '../cart/cart_screen.dart';

class PosRegisterScreen extends StatelessWidget {
  const PosRegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Check the brain to see which table we are ringing up!
    final activeTicket = Provider.of<CartProvider>(context).activeTicketId;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[800],
        foregroundColor: Colors.white,
        title: Text('Ticket: $activeTicket'), // e.g., "Ticket: Table 3"
      ),
      // This is the exact same split-screen code from before!
      body: Row(
        children: [
          Expanded(flex: 7, child: CatalogScreen()),
          const VerticalDivider(width: 1, thickness: 1, color: Colors.grey),
          const Expanded(flex: 3, child: CartScreen()),
        ],
      ),
    );
  }
}