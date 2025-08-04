// lib/utils/toaster.dart
import 'package:flutter/material.dart';

class Toaster {
  // Private constructor to prevent instantiation
  Toaster._();

  /// Shows a general SnackBar message.
  static void show(
      BuildContext context,
      String message, {
        Duration duration = const Duration(seconds: 4),
        SnackBarAction? action,
        Color? backgroundColor,
        Color? textColor,
      }) {
    // Ensure there's a ScaffoldMessenger available
    if (ScaffoldMessenger.of(context).mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: TextStyle(color: textColor ?? Colors.white),
          ),
          duration: duration,
          action: action,
          backgroundColor: backgroundColor,
          behavior: SnackBarBehavior.floating, // Optional: makes it float
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0)), // Optional: rounded corners
          margin: const EdgeInsets.all(16.0), // Optional: margin from edges
        ),
      );
    }
  }

  /// Shows a success SnackBar message.
  static void success(
      BuildContext context,
      String message, {
        Duration duration = const Duration(seconds: 4),
        SnackBarAction? action,
      }) {
    show(
      context,
      message,
      duration: duration,
      action: action,
      backgroundColor: Colors.green, // Green for success
      textColor: Colors.white,
    );
  }

  /// Shows an error SnackBar message.
  static void error(
      BuildContext context,
      String message, {
        Duration duration = const Duration(seconds: 6), // Longer duration for errors
        SnackBarAction? action,
      }) {
    show(
      context,
      message,
      duration: duration,
      action: action,
      backgroundColor: Colors.red, // Red for error
      textColor: Colors.white,
    );
  }

  /// Shows an info SnackBar message.
  static void info(
      BuildContext context,
      String message, {
        Duration duration = const Duration(seconds: 4),
        SnackBarAction? action,
      }) {
    show(
      context,
      message,
      duration: duration,
      action: action,
      backgroundColor: Colors.blueAccent, // Blue for info
      textColor: Colors.white,
    );
  }

  /// Dismisses any currently visible SnackBar.
  static void hide(BuildContext context) {
    if (ScaffoldMessenger.of(context).mounted) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
    }
  }
}