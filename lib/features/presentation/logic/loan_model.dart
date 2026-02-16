class LoanSummaryModel {
  final double loanAmount;
  final int loanPeriodMonths;
  final double interestRate; // %
  final double adminFee;
  final String unitAmount;
  final String unitPeriod;
  const LoanSummaryModel({
    required this.loanAmount,
    required this.loanPeriodMonths,
    required this.interestRate,
    required this.adminFee,
    required this.unitAmount,
    required this.unitPeriod,
  });

  double get totalInterest => (loanAmount * interestRate / 100);

  double get totalPayment => loanAmount + totalInterest + adminFee;

  double get monthlyInstallment => totalPayment / loanPeriodMonths;
}
