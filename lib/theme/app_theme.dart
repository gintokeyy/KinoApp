import 'package:flutter/material.dart';
import 'package:kino/theme/app_colors.dart';
import 'package:kino/theme/app_text_style.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(
          color: AppColors.textPrimary,
        ),
        titleTextStyle: AppTextStyle.headline,
      ),
      textTheme: const TextTheme(
        headlineLarge: AppTextStyle.appTitle,
        headlineMedium: AppTextStyle.headline,
        bodyLarge: AppTextStyle.bodyText,
        bodyMedium: AppTextStyle.bodySecondary,
        labelSmall: AppTextStyle.labels,
      ),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryBlue, 
        error: AppColors.error, 
        secondary: AppColors.surface,
        onError: AppColors.textPrimary, 
        surface: AppColors.background, 
        onSurface: AppColors.textPrimary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.textPrimary,
          textStyle: AppTextStyle.buttonText,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12),
          ),
        )
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled:true,
        fillColor: AppColors.surface,
        hintStyle: AppTextStyle.bodySecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
