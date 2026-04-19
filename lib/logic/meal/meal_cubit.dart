import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/api_services.dart';
import 'meal_state.dart';

class MealCubit extends Cubit<MealState> {
  final ApiService apiService;

  MealCubit(this.apiService) : super(MealInitial());

  Future<void> fetchCategories() async {
    emit(CategoriesLoading());
    try {
      final data = await apiService.getCategories();
      emit(CategoriesLoaded(data));
    } catch (e) {
      emit(CategoriesError(e.toString()));
    }
  }

  Future<void> fetchMeals(String category) async {
    emit(MealsLoading());
    try {
      final data = await apiService.getMealsByCategory(category);
      emit(MealsLoaded(data));
    } catch (e) {
      emit(MealsError(e.toString()));
    }
  }

  Future<void> fetchMealDetail(String id) async {
    emit(MealDetailLoading());
    try {
      final data = await apiService.getMealDetail(id);
      emit(MealDetailLoaded(data));
    } catch (e) {
      emit(MealDetailError(e.toString()));
    }
  }

  Future<void> searchMeals(String query) async {
    emit(SearchLoading());
    try {
      final data = await apiService.searchMeal(query);
      emit(SearchLoaded(data));
    } catch (e) {
      emit(SearchError(e.toString()));
    }
  }

  Future<void> fetchRandomMeal() async {
    emit(MealDetailLoading());
    try {
      final data = await apiService.getRandomMeal();
      emit(MealDetailLoaded(data));
    } catch (e) {
      emit(MealDetailError(e.toString()));
    }
  }
}