import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/meal/meal_cubit.dart';
import '../logic/meal/meal_state.dart';
import '../routing/route_name.dart';
import '../util/extension.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();

  void _onSearch(String query) {
    if (query.isNotEmpty) {
      context.read<MealCubit>().searchMeals(query);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: context.customAppBar(title: "Search"),

      body: BlocListener<MealCubit, MealState>(
        listener: (context, state) {
          if (state is SearchError) {
            context.showCustomDialog(title: 'Error', message: state.error);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: "Search meals...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () => _onSearch(_controller.text),
                  ),
                ),
                onSubmitted: _onSearch,
              ),

              SizedBox(height: context.getPercentHeight(2)),

              Expanded(
                child: BlocBuilder<MealCubit, MealState>(
                  builder: (context, state) {
                    if (state is SearchLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is SearchLoaded) {
                      final meals = state.meals;

                      if (meals.isEmpty) {
                        return const Center(child: Text("No results found"));
                      }

                      return ListView.builder(
                        itemCount: meals.length,
                        itemBuilder: (context, index) {
                          final item = meals[index];

                          return ListTile(
                            leading: Image.network(
                              item['strMealThumb'],
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                            title: Text(item['strMeal']),
                            onTap: () {
                              context.pushNamed(
                                RouteName.detail,
                                arguments: item['idMeal'],
                              );
                            },
                          );
                        },
                      );
                    }
                    return const Center(
                      child: Text("Search for meals"),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}