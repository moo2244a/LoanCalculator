import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';
import 'package:loancalculator/core/themes/app_text_styel.dart';

class CustomTextAppBar extends StatelessWidget {
  const CustomTextAppBar({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyle.textPrimary.copyWith(color: AppColors.whiteAppBar),
    );
  }
}
