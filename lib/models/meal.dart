import 'ingredient.dart';

class Meal {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumbnail;
  final String? youtubeUrl;
  final List<Ingredient> ingredients;
  const Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    required this.youtubeUrl,
    required this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    final List<Ingredient> ingredients = [];
    for (var i = 1; i <= 20; i++) {
      final name = json['strIngredient$i'] as String?;
      final measure = json['strMeasure$i'] as String?;
      if (name != null && name.trim().isNotEmpty) {
        ingredients.add(
          Ingredient(name: name.trim(), measure: (measure ?? '').trim()),
        );
      }
    }
    final youtube = json['strYoutube'] as String?;
    return Meal(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? json['strCountry'] as String? ?? '',
      instructions: json['strInstructions'] as String? ?? '',
      thumbnail: json['strMealThumb'] as String? ?? '',
      youtubeUrl: (youtube == null || youtube.trim().isEmpty)
          ? null
          : youtube.trim(),
      ingredients: ingredients,
    );
  }
}
