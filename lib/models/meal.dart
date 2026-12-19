typedef Json = Map<String, dynamic>;

class Category {
  final String name, image, description;
  Category.fromJson(Json j)
    : name = j['strCategory'],
      image = j['strCategoryThumb'],
      description = j['strCategoryDescription'];
}

class Meal {
  final String id, name, image, instructions, video, category;
  final List<String> ingredients;
  Meal.fromJson(Json j)
    : id = j['idMeal'],
      name = j['strMeal'],
      image = j['strMealThumb'],
      instructions = j['strInstructions'] ?? '',
      video = (j['strYoutube'] ?? '').trim(),
      category = j['strCategory'] ?? '',
      ingredients = [
        for (int i = 1; i <= 20; i++)
          if ((j['strIngredient$i'] ?? '').trim().isNotEmpty)
            "${j['strMeasure$i'] ?? ''} ${j['strIngredient$i']}".trim(),
      ];
}
