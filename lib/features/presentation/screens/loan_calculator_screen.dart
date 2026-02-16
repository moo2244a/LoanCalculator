import 'package:flutter/material.dart';
import 'package:loancalculator/core/constants/consants.dart';
import 'package:loancalculator/core/themes/app_colors.dart';
import 'package:loancalculator/features/presentation/logic/loan_model.dart';
import 'package:loancalculator/features/presentation/screens/loan_summary_screen.dart';
import 'package:loancalculator/features/presentation/widgets/custom_elevated_button.dart';
import 'package:loancalculator/features/presentation/widgets/custom_slider.dart';
import 'package:loancalculator/features/presentation/widgets/custom_text_app_bar.dart';
import 'package:loancalculator/features/presentation/widgets/snak_bar_message.dart';

import 'package:loancalculator/features/presentation/widgets/vehicle_card.dart';

class LoanCalculatorScreen extends StatefulWidget {
  const LoanCalculatorScreen({super.key});

  @override
  State<LoanCalculatorScreen> createState() => _LoanCalculatorScreenState();
}

class _LoanCalculatorScreenState extends State<LoanCalculatorScreen> {
  double valueSliderAmount = minLoanAmount;
  double valueSliderPeriod = minLoanPeriod;
  final unitAmount = "EGP";
  final unitPeriod = "Months";

  SnackBarMessage bar = SnackBarMessage();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomElevatedButton(
        onPressed: () async {
          final bool? result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return LoanSummaryScreen(
                  loanSummaryModel: LoanSummaryModel(
                    loanAmount: valueSliderAmount,
                    loanPeriodMonths: valueSliderPeriod.toInt(),
                    unitAmount: unitAmount,
                    unitPeriod: unitPeriod,
                    interestRate: 10,
                    adminFee: 50,
                  ),
                );
              },
            ),
          );
          if (result == true) {
            bar(context, "Operation completed successfully", true);
          } else {
            bar(context, "Operation was cancelled", false);
          }
        },
        text: 'APPLY LOAN',
      ),
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        centerTitle: true,
        title: CustomTextAppBar(text: "Loan Calculator"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 25),
        child: ListView(
          children: [
            VehicleCard(),

            CustomSlider(
              title: "Loan Amount",
              unit: unitAmount,
              isLoanAmount: true,
              min: minLoanAmount,
              max: maxLoanAmount,
              value: valueSliderAmount,
              onChanged: (value) {
                valueSliderAmount = value;
                setState(() {});
              },
            ),
            CustomSlider(
              title: "Loan Period",
              unit: unitPeriod,
              isLoanAmount: false,
              min: minLoanPeriod,
              max: maxLoanPeriod,
              value: valueSliderPeriod,
              onChanged: (value) {
                valueSliderPeriod = value;
                setState(() {});
              },
            ),
          ],
        ),
      ),
    );
  }
}
