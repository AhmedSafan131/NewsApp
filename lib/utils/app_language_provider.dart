import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguageProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  bool get isEnglish => _locale.languageCode == 'en';
  bool get isArabic => _locale.languageCode == 'ar';

  AppLanguageProvider() {
    _loadLanguageFromPrefs();
  }

  void setLanguage(String languageCode) {
    _locale = Locale(languageCode);
    _saveLanguageToPrefs();
    notifyListeners();
  }

  void setEnglish() {
    setLanguage('en');
  }

  void setArabic() {
    setLanguage('ar');
  }

  Future<void> _loadLanguageFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString('language_code') ?? 'en';
    _locale = Locale(languageCode);
    notifyListeners();
  }

  Future<void> _saveLanguageToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', _locale.languageCode);
  }
}
