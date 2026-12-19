import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites.dart';

class FavoriteButton extends StatelessWidget {
  final Meal meal;
  const FavoriteButton(this.meal, {super.key});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: favorites,
    builder: (_, items, child) {
      final saved = favorites.contains(meal);
      return IconButton.filledTonal(
        tooltip: saved ? 'Remove from favorites' : 'Add to favorites',
        onPressed: () => favorites.toggle(meal),
        icon: Icon(
          saved ? Icons.favorite : Icons.favorite_border,
          color: saved ? Colors.red : null,
        ),
      );
    },
  );
}
