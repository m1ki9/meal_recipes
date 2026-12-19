import 'package:material_ui/material_ui.dart';

import '../services/favorites.dart';
import '../widgets/meal_grid.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Favorites')),
    body: Padding(
      padding: const EdgeInsets.all(12),
      child: ValueListenableBuilder(
        valueListenable: favorites,
        builder: (_, items, child) => items.isEmpty
            ? const Center(child: Text('No favorites yet'))
            : MealGrid(items),
      ),
    ),
  );
}
