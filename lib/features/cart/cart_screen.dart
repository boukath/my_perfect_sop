import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_provider.dart';
import '../checkout/checkout_dialog.dart';
import '../../core/config/config.dart';
import '../../core/localization/app_translations.dart';
import '../../core/localization/language_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLang = Provider.of<LanguageProvider>(context).currentLanguage;
    final dictionary = AppTranslations.getTranslations(currentLang);

    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return Container(
          color: Colors.white,
          child: Column(
            children: [
              // --- TOP SECTION: Header with Clear Cart Button ---
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                color: Colors.grey[200],
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      dictionary['cart_title'] ?? 'Current Order',
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    // NEW: The Global Clear Cart Button!
                    if (cart.items.isNotEmpty) // Only show the trash can if there are items
                      IconButton(
                        icon: const Icon(Icons.delete_sweep, color: Colors.red),
                        tooltip: dictionary['clear_cart'] ?? 'Clear Cart',
                        onPressed: () {
                          cart.clearCart(); // Wipes everything!
                        },
                      ),
                  ],
                ),
              ),

              // --- MIDDLE SECTION: Item List with Minus Buttons ---
              Expanded(
                child: ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final item = cart.items[index];
                    return ListTile(
                      title: Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${AppConfig.currencySymbol}${item.product.price.toStringAsFixed(2)} x ${item.quantity}'),

                      // NEW: We wrap the price and the minus button in a Row
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min, // Keep them close together
                        children: [
                          Text(
                            '${AppConfig.currencySymbol}${item.totalPrice.toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(width: 8),
                          // NEW: The Minus Button for this specific item!
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline, color: Colors.redAccent),
                            onPressed: () {
                              cart.removeItem(item.product); // Tells the brain to subtract!
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // --- BOTTOM SECTION: Totals & Pay ---
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5))],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Tax', style: TextStyle(fontSize: 16, color: Colors.grey)),
                        Text('${AppConfig.currencySymbol}${cart.taxAmount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(dictionary['total'] ?? 'Total', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        Text('${AppConfig.currencySymbol}${cart.grandTotal.toStringAsFixed(2)}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: cart.items.isEmpty
                            ? null
                            : () {
                          showDialog(
                            context: context,
                            builder: (context) => CheckoutDialog(
                              grandTotal: cart.grandTotal,
                            ),
                          );
                        },
                        child: Text(
                          dictionary['pay_button'] ?? 'Charge',
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}