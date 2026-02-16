import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';
import 'package:loancalculator/features/presentation/widgets/header_row.dart';
import 'package:loancalculator/features/presentation/widgets/range_row.dart';

class CustomSlider extends StatelessWidget {
  final String title;
  final String unit;
  final double min;
  final double max;
  final double value;

  final ValueChanged<double>? onChanged;
  final bool isLoanAmount;
  const CustomSlider({
    super.key,
    required this.title,
    this.isLoanAmount = false,
    required this.unit,
    required this.min,
    required this.max,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final textMin = (isLoanAmount)
        ? "Min EGP ${min / 1000} K"
        : "${min.toStringAsFixed(0)} $unit";
    final textMax = (isLoanAmount)
        ? "Max EGP ${(max / 1000)} K"
        : "${max.toStringAsFixed(0)} $unit";

    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Container(
        padding: EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: AppColors.secondaryContainer,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            HeaderRow(
              title: title,
              isLoanAmount: isLoanAmount,
              unit: unit,
              value: value,
            ),
            SizedBox(height: 25),
            Slider(
              max: max,
              min: min,

              activeColor: AppColors.textPrimary,
              inactiveColor: AppColors.background,
              value: value,
              onChanged: onChanged,
            ),

            RangeRow(textMin: textMin, textMax: textMax),
          ],
        ),
      ),
    );
  }
}
