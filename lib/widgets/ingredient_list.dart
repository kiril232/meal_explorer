import 'package:material_ui/material_ui.dart';

import '../models/ingredient.dart';

class IngredientList extends StatelessWidget {
  final List<Ingredient> ingredients;
  const IngredientList({super.key, required this.ingredients});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          for (final ingredient in ingredients)
            ListTile(
              dense: true,
              leading: const Icon(Icons.check_circle_outline),
              title: Text(ingredient.name),
              trailing: Text(
                ingredient.measure,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
    );
  }
}
