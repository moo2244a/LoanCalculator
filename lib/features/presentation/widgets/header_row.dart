import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_text_styel.dart';

class HeaderRow extends StatelessWidget {
  const HeaderRow({
    super.key,
    required this.title,
    required this.isLoanAmount,
    required this.unit,
    required this.value,
  });

  final String title;
  final bool isLoanAmount;
  final String unit;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(title, style: AppTextStyle.subTitle),
        (isLoanAmount)
            ? Text(
                "$unit ${value.toStringAsFixed(2)}",
                style: AppTextStyle.textPrimary,
              )
            : Text(
                "${value.toStringAsFixed(0)} $unit",
                style: AppTextStyle.textPrimary,
              ),
      ],
    );
  }
}
