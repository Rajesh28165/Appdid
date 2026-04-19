import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/meal/meal_cubit.dart';
import '../logic/meal/meal_state.dart';
import '../routing/route_name.dart';
import '../util/extension.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {

  @override
  void initState() {
    super.initState();
    context.read<MealCubit>().fetchMeals(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: context.customAppBar(
        title: widget.category,
      ),

      body: BlocListener<MealCubit, MealState>(
        listenWhen: (previous, current) => current is MealsError,
        listener: (context, state) {
          if (state is MealsError) {
            context.showCustomDialog(title: 'Error', message: state.error);
          }
        },
        child: BlocBuilder<MealCubit, MealState>(
          builder: (context, state) {

            if (state is MealsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is MealsLoaded) {
              final meals = state.meals;

              if (meals.isEmpty) {
                return const Center(child: Text("No meals found"));
              }

              return ListView.builder(
                itemCount: meals.length,
                itemBuilder: (context, index) {
                  final item = meals[index];

                  return GestureDetector(
                    onTap: () {
                      context.pushNamed(
                        RouteName.detail,
                        arguments: item['idMeal'],
                      );
                    },
                    child: Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      elevation: 3,
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              item['strMealThumb'],
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),

                          SizedBox(height: context.getPercentHeight(2)),

                          Expanded(
                            child: Text(
                              item['strMeal'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}