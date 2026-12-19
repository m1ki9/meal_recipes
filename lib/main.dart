import 'package:material_ui/material_ui.dart';

import 'screens/browse.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipes',
      theme: ThemeData(colorSchemeSeed: Colors.green),
      home: const Browse(),
    ),
  );
}
