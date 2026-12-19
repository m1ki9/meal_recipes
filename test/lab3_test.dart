import 'package:flutter_test/flutter_test.dart';
import 'package:meal_recipes/models/meal.dart';
import 'package:meal_recipes/services/favorites.dart';
import 'package:meal_recipes/services/reminders.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

void main() {
  test('Favorites survive reopening and can be removed', () async {
    SharedPreferences.setMockInitialValues({});
    final meal = Meal.fromJson({
      'idMeal': '42',
      'strMeal': 'Rice',
      'strMealThumb': 'rice.jpg',
    });
    final first = Favorites();
    await first.load();
    await first.toggle(meal);
    final second = Favorites();
    await second.load();
    expect(second.value.single.name, 'Rice');
    await second.toggle(meal);
    await first.load();
    expect(first.value, isEmpty);
  });
  test('Schedule the next noon even across New Year', () {
    expect(
      nextNoon(tz.TZDateTime(tz.UTC, 2026, 12, 31, 11)),
      tz.TZDateTime(tz.UTC, 2026, 12, 31, 12),
    );
    expect(
      nextNoon(tz.TZDateTime(tz.UTC, 2026, 12, 31, 12)),
      tz.TZDateTime(tz.UTC, 2027, 1, 1, 12),
    );
  });
}
