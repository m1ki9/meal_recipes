import '../widgets/favorite_button.dart';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/meal_api.dart';
import '../widgets/shared.dart';

class Recipe extends StatefulWidget {
  final String? id;
  const Recipe({super.key, this.id});
  @override
  State<Recipe> createState() => _RecipeState();
}

class _RecipeState extends State<Recipe> {
  late var future = MealApi.recipe(widget.id);
  @override
  Widget build(BuildContext context) {
    final heading = Theme.of(context).textTheme.titleLarge;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.id == null ? 'Recipe of the day' : 'Recipe'),
      ),
      body: Result(
        future: future,
        retry: () => setState(() => future = MealApi.recipe(widget.id)),
        show: (m) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SizedBox(height: 250, child: Photo(m.image)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: Text(m.name, style: heading)),
                FavoriteButton(m),
              ],
            ),
            if (m.video.isNotEmpty)
              TextButton.icon(
                onPressed: () async {
                  try {
                    if (await launchUrl(Uri.parse(m.video))) {
                      return;
                    }
                  } catch (_) {}
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Could not open the video.'),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.play_circle_outline),
                label: const Text('Watch on YouTube'),
              ),
            const SizedBox(height: 12),
            Text('Ingredients', style: heading),
            for (final item in m.ingredients)
              Text('• $item', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            Text('Instructions', style: heading),
            Text(m.instructions.trim(), style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
