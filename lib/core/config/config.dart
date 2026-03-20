// This enum lists all the possible modes our POS can run in.
enum BusinessType { retail, restaurant, cafe, fastFood }

class AppConfig {
  // The system type
  static const BusinessType currentSystem = BusinessType.restaurant;

  // Store details
  static const String storeName = "My Perfect Store";
  static const double taxRate = 0.05;
  static const String currencySymbol = "\$";

  // NEW: The master language switch!
  // Change this to 'en', 'fr', or 'ar' to translate the whole app.
  static const String defaultLanguage = 'ar';
}