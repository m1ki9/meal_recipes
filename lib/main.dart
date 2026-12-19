import 'package:material_ui/material_ui.dart';

import 'screens/browse.dart';
import 'screens/recipe.dart';
import 'services/favorites.dart';
import 'services/reminders.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await favorites.load();
  final navigator = GlobalKey<NavigatorState>();
  runApp(
    MaterialApp(
      navigatorKey: navigator,
      debugShowCheckedModeBanner: false,
      title: 'Recipes',
      theme: ThemeData(colorSchemeSeed: Colors.green),
      home: const Browse(),
    ),
  );
  WidgetsBinding.instance.addPostFrameCallback((_) {
    startReminders(
      () => navigator.currentState?.push(
        MaterialPageRoute(builder: (_) => const Recipe()),
      ),
    );
  });
}
