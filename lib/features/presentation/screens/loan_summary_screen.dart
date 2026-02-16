import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_colors.dart';
import 'package:loancalculator/features/presentation/logic/loan_model.dart';
import 'package:loancalculator/features/presentation/widgets/custom_elevated_button.dart';
import 'package:loancalculator/features/presentation/widgets/custom_monthl_iInstallment.dart';
import 'package:loancalculator/features/presentation/widgets/custom_summary.dart';
import 'package:loancalculator/features/presentation/widgets/custom_text_app_bar.dart';
import 'package:loancalculator/features/presentation/widgets/loan_disclaimer_card.dart';

class LoanSummaryScreen extends StatelessWidget {
  const LoanSummaryScreen({super.key, required this.loanSummaryModel});
  final LoanSummaryModel loanSummaryModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomElevatedButton(
        onPressed: () {
          Navigator.pop(context, true);
        },
        text: 'CONFIRM LOAN',
      ),
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColors.whiteAppBar),
        backgroundColor: AppColors.background,
        centerTitle: true,
        title: CustomTextAppBar(text: "Loan Summary"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 25),
        child: ListView(
          children: [
            CustomMonthlyInstallment(loanSummaryModel: loanSummaryModel),
            SizedBox(height: 30),
            CustomSummary(loanSummaryModel: loanSummaryModel),
            SizedBox(height: 20),
            LoanDisclaimerCard(),
          ],
        ),
      ),
    );
  }
}
