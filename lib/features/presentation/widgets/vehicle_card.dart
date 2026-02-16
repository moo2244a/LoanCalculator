import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';
import 'package:loancalculator/core/themes/app_text_styel.dart';
import 'package:loancalculator/features/presentation/widgets/header_section.dart';

class VehicleCard extends StatelessWidget {
  const VehicleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15.0),

      decoration: BoxDecoration(
        color: AppColors.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border, width: 3),
      ),

      child: Column(
        children: [
          HeaderSection(),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Divider(height: 2, color: AppColors.textSecondary),
          ),
          FundingSection(),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class FundingSection extends StatelessWidget {
  const FundingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Maximun Funding", style: AppTextStyle.subTitle),
        Text(
          "EGP 17,484.50",
          style: AppTextStyle.textPrimary.copyWith(fontSize: 40),
        ),
      ],
    );
  }
}
