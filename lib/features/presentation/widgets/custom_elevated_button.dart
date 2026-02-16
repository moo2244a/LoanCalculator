import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
  });
  final Function() onPressed;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(20),
          backgroundColor: AppColors.textPrimary,
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(color: AppColors.black, fontSize: 20),
        ),
      ),
    );
  }
}
