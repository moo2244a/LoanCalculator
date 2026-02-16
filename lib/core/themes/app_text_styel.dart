import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';

abstract class AppTextStyle {
  static const TextStyle textPrimary = TextStyle(
    color: AppColors.textPrimary,
    fontWeight: FontWeight.w600,
    fontSize: 23,
  );

  static const TextStyle subTitle = TextStyle(
    color: AppColors.textSecondary,
    fontWeight: FontWeight.w400,
    fontSize: 20,
  );
}
