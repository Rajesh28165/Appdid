import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import '../logic/meal/meal_cubit.dart';
import '../logic/meal/meal_state.dart';
import '../util/extension.dart';

class DetailScreen extends StatefulWidget {
  final String mealId;

  const DetailScreen({super.key, required this.mealId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {

  @override
  void initState() {
    super.initState();

    final cubit = context.read<MealCubit>();

    if (widget.mealId == "random") {
      cubit.fetchRandomMeal();
    } else {
      cubit.fetchMealDetail(widget.mealId);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: context.customAppBar(
        title: "Meal Detail",
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              final state = context.read<MealCubit>().state;

              if (state is MealDetailLoaded) {
                final meal = state.meal;

                Share.share(
                  "${meal['strMeal']}\n\n${meal['strInstructions']}",
                );
              }
            },
          ),
        ],
      ),

      body: BlocListener<MealCubit, MealState>(
        listener: (context, state) {
          if (state is MealDetailError) {
            context.showCustomDialog(title: 'Error', message: state.error);
          }
        },
        child: BlocBuilder<MealCubit, MealState>(
          builder: (context, state) {

            if (state is MealDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is MealDetailLoaded) {
              final meal = state.meal;

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(
                      meal['strMealThumb'],
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(height: context.getPercentHeight(2)),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            meal['strMeal'],
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: context.getPercentHeight(2)),
                          Text("Category: ${meal['strCategory']}"),
                          Text("Area: ${meal['strArea']}"),
                          SizedBox(height: context.getPercentHeight(2)),
                          const Text(
                            "Instructions",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: context.getPercentHeight(1)),
                          Text(meal['strInstructions']),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}