import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';
import 'package:loancalculator/core/themes/app_text_styel.dart';

class RowSummary extends StatelessWidget {
  const RowSummary({
    super.key,
    required this.textLoanSummary,
    required this.textLoan,
  });
  final String textLoan;
  final String textLoanSummary;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(textLoan, style: AppTextStyle.subTitle),
        Text(
          textLoanSummary,
          style: AppTextStyle.subTitle.copyWith(color: AppColors.whiteAppBar),
        ),
      ],
    );
  }
}
