import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyle {
  static const TextStyle appTitle = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 36,
    letterSpacing: 6,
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
    fontWeight: FontWeight.w500,
    fontSize: 18,
    color: Colors.white70,
  );

  static const TextStyle startButton = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 4,
    color: Colors.white,
  );

    static const TextStyle tapToBegin = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    letterSpacing: 3,
    color: Colors.white60,
  );


  static const TextStyle labels = TextStyle(
    fontWeight: FontWeight.normal,
    fontSize: 14,
    color: AppColors.textMuted,
  );

  static const TextStyle buttonText = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 16,
    color: AppColors.textPrimary,
  );
}