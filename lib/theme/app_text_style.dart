import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyle {
  static const TextStyle appTitle = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 32,
    letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle headline = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 22,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyText = TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 16,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  static const TextStyle bodySecondary = TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static const TextStyle labels = TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 12,
    color: AppColors.textMuted,
  );

  static const TextStyle buttonText = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 16,
    color: AppColors.textPrimary,
  );
}