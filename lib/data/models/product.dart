// This is the blueprint for every item we sell.
class Product {
  final String id;
  final String name;
  final double price;
  final int colorCode;
  final String categoryId; // NEW: We added this so the app knows where to sort it!

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.colorCode,
    required this.categoryId, // NEW!
  });
}