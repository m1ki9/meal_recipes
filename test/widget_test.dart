import 'package:flutter_test/flutter_test.dart';
import 'package:meal_recipes/models/meal.dart';

void main() {
  test('Pairs quantities with ingredients and skips empty slots', () {
    final meal = Meal.fromJson({
      'idMeal': '1',
      'strMeal': 'Soup',
      'strMealThumb': 'image',
      'strIngredient1': 'Salt',
      'strMeasure1': '1 tsp',
      'strIngredient2': ' ',
      'strIngredient20': 'Water',
    });
    expect(meal.ingredients, ['1 tsp Salt', 'Water']);
    expect(meal.video, isEmpty);
  });
}
