import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../screens/recipe.dart';
import 'favorite_button.dart';
import 'shared.dart';

class MealGrid extends StatelessWidget {
  final List<Meal> list;
  const MealGrid(this.list, {super.key});
  @override
  Widget build(BuildContext context) {
    if (list.isEmpty) {
      return const Center(child: Text('No results found'));
    }
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
      ),
      itemCount: list.length,
      itemBuilder: (_, i) {
        final m = list[i];
        return Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => Recipe(id: m.id)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Photo(m.image),
                      Positioned(top: 4, right: 4, child: FavoriteButton(m)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    m.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
