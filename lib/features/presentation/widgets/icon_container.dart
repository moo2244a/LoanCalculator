import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';

class IconContainer extends StatelessWidget {
  const IconContainer({super.key, required this.iconData});
  final IconData iconData;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: AppColors.containerIcon,
        shape: BoxShape.circle,
      ),
      child: Icon(iconData, size: 30, color: AppColors.textPrimary),
    );
  }
}
