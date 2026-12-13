import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/api_service.dart';
import '../widgets/error_view.dart';
import '../widgets/ingredient_list.dart';
import '../widgets/section_title.dart';
import '../widgets/youtube_button.dart';

class MealDetailScreen extends StatefulWidget {
  final String? mealId;
  const MealDetailScreen({super.key, this.mealId});
  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final ApiService _apiService = ApiService();
  Meal? _meal;
  bool _isLoading = true;
  String? _errorMessage;
  bool get _isRandom => widget.mealId == null;
  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  Future<void> _loadMeal() async {
    try {
      final Meal meal;
      if (_isRandom) {
        meal = await _apiService.loadRandomMeal();
      } else {
        meal = await _apiService.loadMealById(widget.mealId!);
      }
      if (!mounted) return;
      setState(() {
        _meal = meal;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage =
            'Рецептот не може да се вчита. Проверете ја интернет врската.';
        _isLoading = false;
      });
    }
  }

  void _reload() {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    _loadMeal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(_isRandom ? 'Рецепт на денот' : 'Рецепт'),
        actions: [
          if (_isRandom)
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Друг рандом рецепт',
              onPressed: _reload,
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _reload);
    }
    final meal = _meal!;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            meal.thumbnail,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const SizedBox(
              height: 250,
              child: Center(child: Icon(Icons.broken_image, size: 80)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    if (meal.category.isNotEmpty)
                      Chip(
                        avatar: const Icon(Icons.category, size: 18),
                        label: Text(meal.category),
                      ),
                    if (meal.area.isNotEmpty)
                      Chip(
                        avatar: const Icon(Icons.public, size: 18),
                        label: Text(meal.area),
                      ),
                  ],
                ),
                if (meal.youtubeUrl != null) ...[
                  const SizedBox(height: 12),
                  YoutubeButton(url: meal.youtubeUrl!),
                ],
                SectionTitle(text: 'Состојки (${meal.ingredients.length})'),
                IngredientList(ingredients: meal.ingredients),
                const SectionTitle(text: 'Инструкции'),
                Text(
                  meal.instructions,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
