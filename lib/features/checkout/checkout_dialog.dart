import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart/cart_provider.dart';
import '../../core/config/config.dart';
import '../../core/localization/app_translations.dart';
import '../history/order_provider.dart';
import '../../data/models/order.dart';

class CheckoutDialog extends StatefulWidget {
  final double grandTotal;

  const CheckoutDialog({super.key, required this.grandTotal});

  @override
  State<CheckoutDialog> createState() => _CheckoutDialogState();
}

class _CheckoutDialogState extends State<CheckoutDialog> {
  // This variable remembers what the cashier types into the box
  double amountReceived = 0.0;

  @override
  Widget build(BuildContext context) {
    final dictionary = AppTranslations.getTranslations(AppConfig.defaultLanguage);

    // Calculate the change. If they haven't typed enough money yet, show 0.00
    double changeDue = amountReceived - widget.grandTotal;
    if (changeDue < 0) changeDue = 0.0;

    return AlertDialog(
      title: Text(dictionary['checkout'] ?? 'Checkout', style: const TextStyle(fontWeight: FontWeight.bold)),
      content: SizedBox(
        width: 400, // Make the pop-up a nice, readable size
        child: Column(
          mainAxisSize: MainAxisSize.min, // Wrap tightly around the content
          children: [
            // Display the big total they need to pay
            Text(
              '${dictionary['total'] ?? 'Total'}: ${AppConfig.currencySymbol}${widget.grandTotal.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const SizedBox(height: 24),

            // The input box where the cashier types the cash handed to them
            TextField(
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: dictionary['amount_received'] ?? 'Cash Received',
                prefixText: AppConfig.currencySymbol,
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                // Every time they type a number, we update the state to recalculate the change!
                setState(() {
                  amountReceived = double.tryParse(value) ?? 0.0;
                });
              },
            ),
            const SizedBox(height: 24),

            // Display the calculated change
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(dictionary['change_due'] ?? 'Change Due', style: const TextStyle(fontSize: 20)),
                Text(
                  '${AppConfig.currencySymbol}${changeDue.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        // A simple cancel button to close the pop-up without paying
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
        ),

        // The final confirm button!
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          ),
          // Only enable the button IF they typed enough money!
          onPressed: amountReceived >= widget.grandTotal
              ? () {
            // Get access to both brains!
            final cart = Provider.of<CartProvider>(context, listen: false);
            final history = Provider.of<OrderProvider>(context, listen: false);

            // 1. Create a permanent record of the order
            final newOrder = Order(
              orderId: 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}', // Creates a random ID like ORD-45678
              timestamp: DateTime.now(),
              items: cart.items.toList(), // Make a strict copy of the items!
              grandTotal: cart.grandTotal,
              taxAmount: cart.taxAmount,
            );

            // 2. Save it to history
            history.saveOrder(newOrder);

            // 3. Clear the cart
            cart.clearCart();

            // 4. Close the pop-up
            Navigator.pop(context);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Payment Successful! Order Saved.')),
            );
          }
              : null,
          child: Text(dictionary['complete_payment'] ?? 'Complete Payment'),
        ),
      ],
    );
  }
}