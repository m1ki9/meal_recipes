import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class Favorites extends ValueNotifier<List<Meal>> {
  Favorites() : super([]);
  late SharedPreferences storage;
  Future<void> load() async {
    storage = await SharedPreferences.getInstance();
    value = (storage.getStringList('favorites') ?? [])
        .map((row) => Meal.fromJson(jsonDecode(row)))
        .toList();
  }

  bool contains(Meal meal) => value.any((item) => item.id == meal.id);
  Future<void> toggle(Meal meal) async {
    value = contains(meal)
        ? value.where((item) => item.id != meal.id).toList()
        : [...value, meal];
    await storage.setStringList(
      'favorites',
      value
          .map(
            (m) => jsonEncode({
              'idMeal': m.id,
              'strMeal': m.name,
              'strMealThumb': m.image,
            }),
          )
          .toList(),
    );
  }
}

final favorites = Favorites();
