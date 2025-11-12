import 'package:flutter/material.dart';


void showSnackBar(
  BuildContext context,
  String message, {
  Color backgroundColor = Colors.black87,
  int durationSeconds = 2,
  SnackBarAction? action,
}) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: const TextStyle(color: Colors.white, fontSize: 15),
      ),
      backgroundColor: backgroundColor,
      duration: Duration(seconds: durationSeconds),
      action: action,
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
  );
}

void showSuccessSnackBar(BuildContext context, String message) =>
    showSnackBar(context, message, backgroundColor: Colors.green);

void showErrorSnackBar(BuildContext context, String message) =>
    showSnackBar(context, message, backgroundColor: Colors.red);
