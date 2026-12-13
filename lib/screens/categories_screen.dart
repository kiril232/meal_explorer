import 'package:material_ui/material_ui.dart';

import '../models/meal_category.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/error_view.dart';
import '../widgets/random_meal_button.dart';
import '../widgets/search_field.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});
  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();
  List<MealCategory> _categories = [];
  List<MealCategory> _filteredCategories = [];
  bool _isLoading = true;
  String? _errorMessage;
  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadCategories() async {
    try {
      final categories = await _apiService.loadCategories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
        _filteredCategories = categories;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Категориите не можат да се вчитаат. Проверете ја интернет врската.';
        _isLoading = false;
      });
    }
  }

  void _retry() {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    _loadCategories();
  }

  void _filterCategories(String query) {
    setState(() {
      _filteredCategories = _categories
          .where(
            (category) =>
                category.name.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  void _clearSearch() {
    _searchController.clear();
    _filterCategories('');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Категории на јадења'),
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
          hintText: 'Пребарај категорија...',
          onChanged: _filterCategories,
          onClear: _clearSearch,
        ),
        Expanded(
          child: _filteredCategories.isEmpty
              ? const Center(child: Text('Нема категорија со тоа име'))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: _filteredCategories.length,
                  itemBuilder: (context, index) {
                    final category = _filteredCategories[index];
                    return CategoryCard(
                      category: category,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/meals',
                          arguments: category,
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}
