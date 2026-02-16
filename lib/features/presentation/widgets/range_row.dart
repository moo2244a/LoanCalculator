import 'package:flutter/material.dart';
import 'package:loancalculator/core/themes/app_text_styel.dart';

class RangeRow extends StatelessWidget {
  const RangeRow({super.key, required this.textMin, required this.textMax});

  final String textMin;
  final String textMax;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(textMin, style: AppTextStyle.subTitle),

        Text(textMax, style: AppTextStyle.subTitle),
      ],
    );
  }
}
