import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../domain/article.dart';

class PrefsFavorites implements FavoritesRepository {
  final SharedPreferences prefs;
  final String key;
  PrefsFavorites(this.prefs, this.key);

  @override
  List<Article> load() => (prefs.getStringList(key) ?? [])
      .map((s) => Article.fromJson(jsonDecode(s) as Map<String, dynamic>))
      .toList();

  @override
  Future<void> save(List<Article> items) async {
    await prefs.setStringList(
        key, items.map((a) => jsonEncode(a.toJson())).toList());
  }
}
