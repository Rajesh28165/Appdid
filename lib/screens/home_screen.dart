import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/auth/auth_cubit.dart';
import '../logic/meal/meal_cubit.dart';
import '../logic/meal/meal_state.dart';
import '../routing/route_name.dart';
import '../util/extension.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
    context.read<MealCubit>().fetchCategories();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        appBar: context.customAppBar(
          title: "Categories",
          showBack: false,
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () => context.pushNamed(RouteName.search),
            ),
    
            IconButton(
              icon: const Icon(Icons.casino),
              onPressed: () => context.pushNamed(RouteName.detail, arguments: "random")
            ),
    
            IconButton(
              icon: const Icon(Icons.location_on),
              onPressed: () => context.pushNamed(RouteName.locationMap),
            ),
    
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () async {
                await context.read<AuthCubit>().signOut();
                // ignore: use_build_context_synchronously
                context.pushNamedAndRemoveUntil(RouteName.login);
              },
            ),
          ],
        ),
    
        body: BlocListener<MealCubit, MealState>(
          listenWhen: (previous, current) => current is CategoriesError || current is MealDetailError,
          listener: (context, state) {
            if (state is CategoriesError ) {
              context.showCustomDialog(title: 'Error', message: state.error);
            }

            if (state is MealDetailError) {
              context.showCustomDialog(title: 'Error', message: state.error);
            }
          },
          child: BlocBuilder<MealCubit, MealState>(
            builder: (context, state) {

              if (state is CategoriesLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is CategoriesLoaded) {
                final categories = state.categories;

                return GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: categories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, index) {
                    final item = categories[index];

                    return GestureDetector(
                      onTap: () {
                        context.pushNamed(
                          RouteName.meals,
                          arguments: item['strCategory'],
                        );
                      },
                      child: Card(
                        elevation: 4,
                        child: Column(
                          children: [
                            Expanded(
                              child: Image.network(
                                item['strCategoryThumb'],
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                item['strCategory'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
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

              if (state is CategoriesError) {
                return const SizedBox();
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
