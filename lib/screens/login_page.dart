import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/auth/auth_cubit.dart';
import '../logic/auth/auth_state.dart';
import '../routing/route_name.dart';
import '../util/extension.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  void _showLoader({String? text}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              if (text != null) ...[
                SizedBox(height: context.getPercentHeight(2.5),),
                Text(text),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _hideLoader() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  Future<void> _showDialog({
    String? title,
    String? message,
  }) {
    return showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: title != null ? Center(child: Text(title)) : null,
        content: Text(message ?? ''),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  Widget _googleButton() {
    return GestureDetector(
      onTap: () => context.read<AuthCubit>().signInWithGoogle(),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          vertical: context.getPercentHeight(2),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: context.getPercentWidth(6),
              height: context.getPercentHeight(2.5),
              child: Image.asset(
                'lib/asset/images/google_icon.jpeg',
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: context.getPercentWidth(3)),
            const Text(
              "Sign in with Google",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: context.customAppBar(
        title: "Login",
        showBack: false
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthLoading) {
                _showLoader(text: "Signing you in...");
              }

              if (state is AuthSuccess) {
                _hideLoader();
                context.pushReplacementNamed(RouteName.home);
              }

              if (state is AuthFailure) {
                _hideLoader();
                _showDialog(
                  title: "Login Failed",
                  message: state.error,
                );
              }
            },

            builder: (context, state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Welcome to Meal App",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: context.getPercentHeight(5)),

                  _googleButton(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}