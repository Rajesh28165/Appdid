import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/meal/meal_cubit.dart';
import '../screens/detail_screen.dart';
import '../screens/home_screen.dart';
import '../screens/location_screen.dart';
import '../screens/login_page.dart';
import '../screens/meals_screen.dart';
import '../screens/search_screen.dart';
import '../services/api_services.dart';
import 'route_name.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      case RouteName.login:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
        );

      case RouteName.home:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => MealCubit(ApiService()),
            child: const HomeScreen(),
          ),
        );

      case RouteName.meals:
        final category = settings.arguments as String;

        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => MealCubit(ApiService()),
            child: MealsScreen(category: category),
          ),
        );

      case RouteName.detail:
        final args = settings.arguments;

        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => MealCubit(ApiService()),
            child: DetailScreen(
              mealId: args is String ? args : "random",
            ),
          ),
        );

      case RouteName.search:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => MealCubit(ApiService()),
            child: const SearchScreen(),
          ),
        );

      case RouteName.locationMap:
        return MaterialPageRoute(
          builder: (_) => const LocationMapScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('No route found')),
          ),
        );
    }
  }
}