import 'package:material_ui/material_ui.dart';

import '../models/meal_summary.dart';
import 'meal_card.dart';

class MealGrid extends StatelessWidget {
  final List<MealSummary> meals;
  const MealGrid({super.key, required this.meals});
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.8,
      ),
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];
        return MealCard(
          meal: meal,
          onTap: () {
            Navigator.pushNamed(context, '/meal', arguments: meal.id);
          },
        );
      },
    );
  }
}
