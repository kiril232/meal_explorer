# Meal Explorer – Лабораториска вежба 2

Мобилни информациски системи 2026/2027 – Кирил Стојановски, 231091

Flutter апликација за рецепти со [TheMealDB API]
(https://www.themealdb.com/api.php): категории на јадења, јадења по
категорија (grid), детален рецепт со состојки, инструкции и YouTube линк, и
рандом рецепт на денот.

## Screenshots
| Категории | Јадења во категорија | 
| --- | --- |
| ![Categories](screenshots/categories.png) | ![Meals](screenshots/meals.png)


| Рецепт | Рандом рецепт |
| --- | --- |
| ![Recipe](screenshots/recipe.png) | ![Random](screenshots/random.png) |

## Структура
- `lib/models/` – `MealCategory`, `MealSummary`, `Meal`, `Ingredient`
- `lib/services/api_service.dart` – сите повици кон TheMealDB
- `lib/screens/` – категории, јадења по категорија, детален рецепт
- `lib/widgets/` – картички, grid, пребарување, листа на состојки, YouTube копче
