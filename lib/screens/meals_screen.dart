import 'package:material_ui/material_ui.dart';

import '../models/meal_category.dart';
import '../models/meal_summary.dart';
import '../services/api_service.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_grid.dart';
import '../widgets/random_meal_button.dart';
import '../widgets/search_field.dart';

class MealsScreen extends StatefulWidget {
  final MealCategory category;
  const MealsScreen({super.key, required this.category});
  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();
  List<MealSummary> _meals = [];
  List<MealSummary> _displayedMeals = [];
  bool _isLoading = true;
  bool _isSearching = false;
  String _searchQuery = '';
  String? _errorMessage;
  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadMeals() async {
    try {
      final meals = await _apiService.loadMealsByCategory(widget.category.name);
      if (!mounted) return;
      setState(() {
        _meals = meals;
        _displayedMeals = meals;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage =
            'Јадењата не можат да се вчитаат. Проверете ја интернет врската.';
        _isLoading = false;
      });
    }
  }

  void _retry() {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    _loadMeals();
  }

  Future<void> _searchMeals(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      _clearSearch();
      return;
    }
    setState(() {
      _isSearching = true;
      _searchQuery = trimmed;
    });
    try {
      final results = await _apiService.searchMeals(trimmed);
      if (!mounted) return;
      final inThisCategory = results
          .where((meal) => meal.category == widget.category.name)
          .map(
            (meal) => MealSummary(
              id: meal.id,
              name: meal.name,
              thumbnail: meal.thumbnail,
            ),
          )
          .toList();
      setState(() {
        _displayedMeals = inThisCategory;
        _isSearching = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSearching = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Пребарувањето не успеа. Обидете се повторно.'),
        ),
      );
    }
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _displayedMeals = _meals;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.category.name),
        actions: const [RandomMealButton()],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _retry);
    }
    return Column(
      children: [
        SearchField(
          controller: _searchController,
          hintText: 'Пребарај во ${widget.category.name}...',
          onSubmitted: _searchMeals,
          onClear: _clearSearch,
        ),
        if (_isSearching) const LinearProgressIndicator(),
        if (_searchQuery.isNotEmpty && !_isSearching)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              'Резултати за „$_searchQuery“: ${_displayedMeals.length}',
            ),
          ),
        Expanded(
          child: _displayedMeals.isEmpty
              ? const Center(child: Text('Нема јадења за прикажување'))
              : MealGrid(meals: _displayedMeals),
        ),
      ],
    );
  }
}
