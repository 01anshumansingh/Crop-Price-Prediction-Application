import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  // Default to English
  Locale _currentLocale = const Locale('en');

  Locale get currentLocale => _currentLocale;

  // 1. For the Home Screen (Simple Toggle)
  void toggleLanguage() {
    if (_currentLocale.languageCode == 'en') {
      _currentLocale = const Locale('hi');
    } else {
      _currentLocale = const Locale('en');
    }
    notifyListeners(); 
  }

  // 2. For the Prediction Screen (Specific Change)
  void changeLanguage(String langCode) {
    _currentLocale = Locale(langCode);
    notifyListeners();
  }
}