import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart/cart_provider.dart';
import '../../data/models/product.dart';
import '../../core/config/config.dart';
import '../../core/localization/app_translations.dart';
import '../../core/localization/language_provider.dart';
// We changed this to a StatefulWidget so it can "remember" what category you clicked!
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  // 1. THE MEMORY: This remembers which tab is clicked. It starts on 'All Items'.
  String selectedCategory = 'cat_all';

  // 2. THE CATEGORIES: A list of the tabs we want to show at the top.
  final List<String> categories = ['cat_all', 'cat_drinks', 'cat_food', 'cat_desserts'];

  // 3. THE DATA: Notice how we added the categoryId to every single product!
  final List<Product> dummyProducts = [
    Product(id: '1', name: 'Coffee', price: 3.50, colorCode: 0xFF8D6E63, categoryId: 'cat_drinks'),
    Product(id: '2', name: 'Sandwich', price: 6.00, colorCode: 0xFFFFB74D, categoryId: 'cat_food'),
    Product(id: '3', name: 'Cake', price: 4.50, colorCode: 0xFFF06292, categoryId: 'cat_desserts'),
    Product(id: '4', name: 'Tea', price: 2.50, colorCode: 0xFFAED581, categoryId: 'cat_drinks'),
    Product(id: '5', name: 'Salad', price: 7.00, colorCode: 0xFF81C784, categoryId: 'cat_food'),
    Product(id: '6', name: 'Juice', price: 4.00, colorCode: 0xFFFFD54F, categoryId: 'cat_drinks'),
    Product(id: '7', name: 'Muffin', price: 3.00, colorCode: 0xFFBCAAA4, categoryId: 'cat_desserts'),
    Product(id: '8', name: 'Water', price: 1.50, colorCode: 0xFF4FC3F7, categoryId: 'cat_drinks'),
  ];

  @override
  Widget build(BuildContext context) {
    final currentLang = Provider.of<LanguageProvider>(context).currentLanguage;
    final dictionary = AppTranslations.getTranslations(currentLang);

    // 4. THE FILTER ENGINE:
    // If 'All' is selected, show everything.
    // Otherwise, only show products that match the selected category!
    final filteredProducts = selectedCategory == 'cat_all'
        ? dummyProducts
        : dummyProducts.where((product) => product.categoryId == selectedCategory).toList();

    return Container(
      color: Colors.grey[100],
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- TOP SECTION: Category Filter Tabs ---
          SizedBox(
            height: 50, // Height of the horizontal scroll bar
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = cat == selectedCategory;

                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    // We use our dictionary so the tabs translate automatically!
                    label: Text(
                      dictionary[cat] ?? cat,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    selected: isSelected,
                    selectedColor: Colors.blue,
                    backgroundColor: Colors.white,
                    // When a cashier clicks a tab...
                    onSelected: (selected) {
                      setState(() {
                        // ...we update the memory, and the screen instantly redraws!
                        selectedCategory = cat;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // --- BOTTOM SECTION: The Filtered Product Grid ---
          Expanded(
            child: GridView.builder(
              // Notice we use filteredProducts.length now, not dummyProducts!
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 1.0,
              ),
              itemBuilder: (context, index) {
                return ProductCard(product: filteredProducts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// The exact same Product Button design as before
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(product.colorCode),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(8.0),
      ),
      onPressed: () {
        Provider.of<CartProvider>(context, listen: false).addToCart(product);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            product.name,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            '${AppConfig.currencySymbol}${product.price.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}