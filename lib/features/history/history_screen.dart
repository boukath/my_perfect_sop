import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'order_provider.dart';
import '../../core/config/config.dart';
import '../../core/localization/app_translations.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dictionary = AppTranslations.getTranslations(AppConfig.defaultLanguage);

    return Consumer<OrderProvider>(
      builder: (context, history, child) {
        if (history.orders.isEmpty) {
          return Center(
            child: Text(
              dictionary['no_orders'] ?? 'No orders yet.',
              style: const TextStyle(fontSize: 24, color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: history.orders.length,
          itemBuilder: (context, index) {
            final order = history.orders[index];

            // Format the time nicely
            final timeString = '${order.timestamp.hour}:${order.timestamp.minute.toString().padLeft(2, '0')}';

            return Card(
              margin: const EdgeInsets.only(bottom: 16.0),
              child: ExpansionTile(
                title: Text('${dictionary['receipt'] ?? 'Receipt'} #${order.orderId}', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Time: $timeString'),
                trailing: Text(
                  '${AppConfig.currencySymbol}${order.grandTotal.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
                ),
                children: [
                  const Divider(),
                  // List all the items they bought
                  ...order.items.map((item) => ListTile(
                    dense: true,
                    title: Text('${item.quantity}x ${item.product.name}'),
                    trailing: Text('${AppConfig.currencySymbol}${item.totalPrice.toStringAsFixed(2)}'),
                  )),
                  const SizedBox(height: 8),
                ],
              ), // FIXED: We removed the semicolon from right here!
            );
          },
        );
      },
    );
  }
}