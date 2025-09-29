import 'package:flutter/material.dart';
import 'package:fridge_chef/app/theme/app_typography.dart';
import 'package:fridge_chef/app/theme/app_colors.dart';

class AppTheme {
  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.peach,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColors.background,
        textTheme: AppTypography.textTheme,
        useMaterial3: true,
      );

  static ThemeData get dark => ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.peach,
          brightness: Brightness.dark,
        ),
        textTheme: AppTypography.textTheme,
        useMaterial3: true,
      );
}


