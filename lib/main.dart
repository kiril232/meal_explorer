import 'package:material_ui/material_ui.dart';

import 'models/meal_category.dart';
import 'screens/categories_screen.dart';
import 'screens/meal_detail_screen.dart';
import 'screens/meals_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CategoriesScreen(),
        '/meals': (context) => MealsScreen(
          category: ModalRoute.of(context)!.settings.arguments as MealCategory,
        ),
        '/meal': (context) => MealDetailScreen(
          mealId: ModalRoute.of(context)!.settings.arguments as String,
        ),
        '/random': (context) => const MealDetailScreen(),
      },
    );
  }
}
