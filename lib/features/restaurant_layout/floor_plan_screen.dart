import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/config/config.dart';
import '../../core/localization/app_translations.dart';
import '../../core/localization/language_provider.dart';
import '../../data/models/restaurant_table.dart';
import '../cart/cart_provider.dart';
import '../register/pos_register_screen.dart';

class FloorPlanScreen extends StatefulWidget {
  const FloorPlanScreen({super.key});

  @override
  State<FloorPlanScreen> createState() => _FloorPlanScreenState();
}

class _FloorPlanScreenState extends State<FloorPlanScreen> {
  // Let's create 12 dummy tables for our restaurant
  final List<RestaurantTable> tables = List.generate(
    12,
        (index) => RestaurantTable(id: 't${index + 1}', name: '${index + 1}'),
  );

  @override
  Widget build(BuildContext context) {
    final currentLang = Provider.of<LanguageProvider>(context).currentLanguage;
    final dictionary = AppTranslations.getTranslations(currentLang);

    return Scaffold(
      appBar: AppBar(
        title: Text(dictionary['floor_plan'] ?? 'Floor Plan'),
        backgroundColor: Colors.brown[600], // A different color for restaurant mode!
      ),
      body: Container(
        color: Colors.grey[200],
        padding: const EdgeInsets.all(24.0),
        child: GridView.builder(
          itemCount: tables.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, // 4 tables per row
            crossAxisSpacing: 24.0,
            mainAxisSpacing: 24.0,
            childAspectRatio: 1.0, // Square tables
          ),
          itemBuilder: (context, index) {
            final table = tables[index];
            return GestureDetector(
              onTap: () {
                // 1. Visually mark the table as occupied
                setState(() {
                  table.isOccupied = true;
                });

                // 2. Tell the brain to open the folder for this specific table!
                Provider.of<CartProvider>(context, listen: false)
                    .setActiveTicket('Table ${table.name}');

                // 3. Navigate (push) to the POS Register screen!
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PosRegisterScreen()),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: table.isOccupied ? Colors.red[400] : Colors.green[400],
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2))],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${dictionary['table'] ?? 'Table'}\n${table.name}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      table.isOccupied
                          ? (dictionary['occupied'] ?? 'Occupied')
                          : (dictionary['available'] ?? 'Available'),
                      style: const TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}