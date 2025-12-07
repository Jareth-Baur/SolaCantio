import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String key = "favorite_hymns";

  Future<List<int>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key)?.map(int.parse).toList() ?? [];
  }

  Future<void> toggleFavorite(int hymnId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favs = prefs.getStringList(key) ?? [];

    if (favs.contains(hymnId.toString())) {
      favs.remove(hymnId.toString());
    } else {
      favs.add(hymnId.toString());
    }

    await prefs.setStringList(key, favs);
  }

  Future<bool> isFavorite(int hymnId) async {
    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList(key) ?? [];
    return favs.contains(hymnId.toString());
  }
}
