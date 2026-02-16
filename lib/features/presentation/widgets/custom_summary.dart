import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';
import 'package:loancalculator/features/presentation/logic/loan_model.dart';
import 'package:loancalculator/features/presentation/widgets/row_summary.dart';

class CustomSummary extends StatelessWidget {
  const CustomSummary({super.key, required this.loanSummaryModel});

  final LoanSummaryModel loanSummaryModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15.0),

      decoration: BoxDecoration(
        color: AppColors.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        spacing: 10,
        children: [
          RowSummary(
            textLoanSummary:
                "${loanSummaryModel.unitAmount} ${loanSummaryModel.loanAmount}",
            textLoan: "Loan Amount",
          ),
          RowSummary(
            textLoanSummary:
                "${loanSummaryModel.loanPeriodMonths} ${loanSummaryModel.unitPeriod}",

            textLoan: "Loan Period",
          ),
          RowSummary(
            textLoanSummary: "${loanSummaryModel.interestRate}%",

            textLoan: "Interest Rate",
          ),
          RowSummary(
            textLoanSummary:
                "${loanSummaryModel.unitAmount} ${loanSummaryModel.adminFee}",
            textLoan: "Admin Fee",
          ),
        ],
      ),
    );
  }
}
