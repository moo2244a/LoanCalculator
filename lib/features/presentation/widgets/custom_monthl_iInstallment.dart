import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';
import 'package:loancalculator/core/themes/app_text_styel.dart';
import 'package:loancalculator/features/presentation/logic/loan_model.dart';

class CustomMonthlyInstallment extends StatelessWidget {
  const CustomMonthlyInstallment({super.key, required this.loanSummaryModel});

  final LoanSummaryModel loanSummaryModel;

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
        spacing: 10,
        children: [
          Text("Estimated monthly installments", style: AppTextStyle.subTitle),
          Text(
            "${loanSummaryModel.unitAmount} ${loanSummaryModel.monthlyInstallment.toStringAsFixed(2)}",
            style: AppTextStyle.textPrimary.copyWith(fontSize: 40),
          ),
          Text("/${loanSummaryModel.unitPeriod}", style: AppTextStyle.subTitle),
        ],
      ),
    );
  }
}
