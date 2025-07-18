import 'package:flutter/material.dart';

class AppColors {
  static Color primary(BuildContext context) => Theme.of(context).colorScheme.primary;

  static Color drawerHeaderText(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black;

  static Color iconColor(BuildContext context) => Theme.of(context).iconTheme.color ?? Colors.black;

  static Color selectedTileColor(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
          ? Colors.grey[800]!
          : Colors.blue[50]!;
}
