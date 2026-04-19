import 'package:flutter/material.dart';

extension BuildContextExtension on BuildContext {
  //Screen size

  double get width => MediaQuery.of(this).size.width;

  double get height => MediaQuery.of(this).size.height;

  double getPercentWidth(double percent) => width * percent * 0.01;

  double getPercentHeight(double percent) => height * percent * 0.01;


  //Navigation
  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.pushNamed<T>(
      this,
      routeName,
      arguments: arguments,
    );
  }

  Future<T?> pushReplacementNamed<T>(
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushReplacementNamed<T, T>(
      this,
      routeName,
      arguments: arguments,
    );
  }

  Future<T?> pushNamedAndRemoveUntil<T>(
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushNamedAndRemoveUntil<T>(
      this,
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  void pop<T>({T? result}) {
    Navigator.pop(this, result);
  }

  //AppBar
  PreferredSizeWidget customAppBar({
    required String title,
    bool showBack = true,
    List<Widget>? actions,
  }) {
    return AppBar(
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
      backgroundColor:const Color(0xFF2A7DBB),
      automaticallyImplyLeading: showBack,
      leading: showBack
        ? IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => pop(),
          )
        : null,
      actions: actions,
    );
  }

  //Dialog
  Future<void> showCustomDialog({
    String? title,
    String? message,
    VoidCallback? onPressed,
  }) {
    return showDialog(
      context: this,
      builder: (_) => AlertDialog(
        title: title != null ? Center(child: Text(title)) : null,
        content: Text(message ?? ''),
        actions: [
          TextButton(
            onPressed: () {
              pop();
              onPressed?.call();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}