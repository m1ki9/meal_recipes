import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meal.dart';

class MealApi {
  static Future<List<Json>> _get(
    String path, [
    Map<String, String>? params,
  ]) async {
    final uri = Uri.https(
      'www.themealdb.com',
      '/api/json/v1/1/$path.php',
      params,
    );
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) throw Exception(response.statusCode);
    final data = jsonDecode(utf8.decode(response.bodyBytes));
    return ((data['categories'] ?? data['meals'] ?? []) as List).cast<Json>();
  }

  static Future<List<Category>> categories() async =>
      (await _get('categories')).map(Category.fromJson).toList();
  static Future<List<Meal>> meals(String category, String query) async {
    final rows = query.isEmpty
        ? await _get('filter', {'c': category})
        : await _get('search', {'s': query});
    return rows
        .map(Meal.fromJson)
        .where((m) => query.isEmpty || m.category == category)
        .toList();
  }

  static Future<Meal> recipe(String? id) async => Meal.fromJson(
    (id == null ? await _get('random') : await _get('lookup', {'i': id})).first,
  );
}
