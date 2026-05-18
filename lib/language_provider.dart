import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider with ChangeNotifier {
  static const String _langKey = "language_code";
  Locale _appLocale = const Locale('ar'); // Default to Arabic as requested/implied

  Locale get appLocale => _appLocale;

  LanguageProvider() {
    _loadLanguage();
  }

  void changeLanguage(String languageCode) async {
    if (_appLocale.languageCode == languageCode) return;
    
    _appLocale = Locale(languageCode);
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langKey, languageCode);
  }

  void _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    String langCode = prefs.getString(_langKey) ?? 'ar';
    _appLocale = Locale(langCode);
    notifyListeners();
  }
}
