abstract class MealState {}

class MealInitial extends MealState {}

class CategoriesLoading extends MealState {}
class CategoriesLoaded extends MealState {
  final List categories;
  CategoriesLoaded(this.categories);
}
class CategoriesError extends MealState {
  final String error;
  CategoriesError(this.error);
}

class MealsLoading extends MealState {}
class MealsLoaded extends MealState {
  final List meals;
  MealsLoaded(this.meals);
}
class MealsError extends MealState {
  final String error;
  MealsError(this.error);
}

class MealDetailLoading extends MealState {}
class MealDetailLoaded extends MealState {
  final Map<String, dynamic> meal;
  MealDetailLoaded(this.meal);
}
class MealDetailError extends MealState {
  final String error;
  MealDetailError(this.error);
}

class SearchLoading extends MealState {}
class SearchLoaded extends MealState {
  final List meals;
  SearchLoaded(this.meals);
}
class SearchError extends MealState {
  final String error;
  SearchError(this.error);
}