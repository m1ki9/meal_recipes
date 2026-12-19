import 'favorites_screen.dart';
import '../widgets/meal_grid.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/shared.dart';
import 'recipe.dart';

class Browse extends StatefulWidget {
  final String? category;
  const Browse({super.key, this.category});
  @override
  State<Browse> createState() => _BrowseState();
}

class _BrowseState extends State<Browse> {
  late Future<List<Category>> categories;
  late Future<List<Meal>> meals;
  String query = '';
  Timer? timer;
  @override
  void initState() {
    super.initState();
    load();
  }

  void load() {
    if (widget.category == null) {
      categories = MealApi.categories();
    } else {
      meals = MealApi.meals(widget.category!, query);
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void open(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  void search(String value) {
    timer?.cancel();
    if (widget.category == null) {
      setState(() => query = value.trim());
      return;
    }
    timer = Timer(
      const Duration(milliseconds: 350),
      () => setState(() {
        query = value.trim();
        load();
      }),
    );
  }

  static const empty = Center(child: Text('No results found'));
  @override
  Widget build(BuildContext context) {
    final home = widget.category == null;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category ?? 'Categories'),
        actions: [
          IconButton(
            tooltip: 'Favorites',
            onPressed: () => open(const FavoritesScreen()),
            icon: const Icon(Icons.favorite),
          ),
          IconButton(
            tooltip: 'Recipe of the day',
            onPressed: () => open(const Recipe()),
            icon: const Icon(Icons.shuffle),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              onChanged: search,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: home ? 'Search categories' : 'Search meals',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: home
                  ? Result(
                      future: categories,
                      retry: () => setState(load),
                      show: categoryList,
                    )
                  : Result(
                      future: meals,
                      retry: () => setState(load),
                      show: (items) => MealGrid(items),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget categoryList(List<Category> data) {
    final list = data
        .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    if (list.isEmpty) {
      return empty;
    }
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (_, i) {
        final c = list[i];
        return Card(
          child: ListTile(
            leading: SizedBox(
              width: 80,
              child: Photo(c.image, fit: BoxFit.contain),
            ),
            title: Text(c.name),
            subtitle: Text(
              c.description.trim(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            onTap: () => open(Browse(category: c.name)),
          ),
        );
      },
    );
  }
}
