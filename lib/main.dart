import 'package:appdid/services/auth_services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'logic/auth/auth_cubit.dart';
import 'routing/route_name.dart';
import 'routing/route_path.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(AuthService())),
      ],
      child: const MaterialApp(
        title: 'Meal App',
        debugShowCheckedModeBanner: false,
        initialRoute: RouteName.login,
        onGenerateRoute: AppRoutes.generateRoute,
      ),
    );
  }
}
