import 'en.dart';
import 'fr.dart';
import 'ar.dart';

class AppTranslations {
  // This function looks at the language code ('en', 'fr', 'ar')
  // and returns the correct dictionary.
  static Map<String, String> getTranslations(String languageCode) {
    switch (languageCode) {
      case 'fr':
        return frenchWords;
      case 'ar':
        return arabicWords;
      case 'en':
      default:
        return englishWords;
    }
  }
}