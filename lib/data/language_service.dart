import 'package:shared_preferences/shared_preferences.dart';

class LanguageService {
  static const String key = "preferred_language";

  Future<String> getSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key) ?? "en"; // default EN
  }

  Future<void> saveLanguage(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, langCode);
  }
}
