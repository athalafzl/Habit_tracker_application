import 'package:flutter/material.dart';
import 'package:habit_tracker_app/core/constants/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightScaffoldBackground,
      cardColor: AppColors.lightCardColor,
      colorScheme: const ColorScheme.light(
        surface: AppColors.lightCardColor,
        onSurface: Colors.black,
        primary: AppColors.lightPrimary,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkScaffoldBackground,
      cardColor: AppColors.darkCardColor,
      colorScheme: const ColorScheme.dark(
        surface: AppColors.darkCardColor,
        onSurface: Colors.white,
        primary: AppColors.darkPrimary,
      ),
    );
  }
}
