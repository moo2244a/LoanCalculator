import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';
import 'package:loancalculator/core/themes/app_text_styel.dart';

class VehicleInfoColumn extends StatelessWidget {
  const VehicleInfoColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text("Vehicle Details", style: AppTextStyle.subTitle),
        Text(
          "Nissan Sunny 2026",
          style: AppTextStyle.textPrimary.copyWith(
            color: AppColors.whiteAppBar,
            fontSize: 20,
          ),
        ),
      ],
    );
  }
}
