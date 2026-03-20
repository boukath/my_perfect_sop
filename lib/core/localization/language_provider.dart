import 'package:flutter/material.dart';
import '../config/config.dart';

class LanguageProvider extends ChangeNotifier {
  // We start with whatever you set in your master config.dart file!
  String _currentLanguage = AppConfig.defaultLanguage;

  String get currentLanguage => _currentLanguage;

  // The function our button will call to switch languages
  void changeLanguage(String languageCode) {
    _currentLanguage = languageCode;
    notifyListeners(); // Shouts "TRANSLATE EVERYTHING!"
  }
}