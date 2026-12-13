import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meal.dart';
import '../models/meal_category.dart';
import '../models/meal_summary.dart';

class ApiService {
  static const String _host = 'www.themealdb.com';
  static const String _basePath = '/api/json/v1/1';

  Future<Map<String, dynamic>> _getJson(
    String endpoint, [
    Map<String, String>? queryParameters,
  ]) async {
    final uri = Uri.https(_host, '$_basePath/$endpoint', queryParameters);
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<MealCategory>> loadCategories() async {
    final data = await _getJson('categories.php');
    final list = data['categories'] as List<dynamic>? ?? [];
    return list
        .map((item) => MealCategory.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<MealSummary>> loadMealsByCategory(String category) async {
    final data = await _getJson('filter.php', {'c': category});
    final list = data['meals'] as List<dynamic>? ?? [];
    return list
        .map((item) => MealSummary.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Meal>> searchMeals(String query) async {
    final data = await _getJson('search.php', {'s': query});
    final list = data['meals'] as List<dynamic>? ?? [];
    return list
        .map((item) => Meal.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<Meal> loadMealById(String id) async {
    final data = await _getJson('lookup.php', {'i': id});
    return _firstMeal(data);
  }

  Future<Meal> loadRandomMeal() async {
    final data = await _getJson('random.php');
    return _firstMeal(data);
  }

  Meal _firstMeal(Map<String, dynamic> data) {
    final list = data['meals'] as List<dynamic>? ?? [];
    if (list.isEmpty) {
      throw Exception('Recipe not found');
    }
    return Meal.fromJson(list.first as Map<String, dynamic>);
  }
}
