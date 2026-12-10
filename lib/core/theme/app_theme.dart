
import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.charcoal,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.fire,
          secondary: AppColors.brown,
          surface: AppColors.charcoal,
        ),
      );
}