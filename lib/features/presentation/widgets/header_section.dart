import 'package:flutter/material.dart';
import 'package:loancalculator/features/presentation/widgets/icon_container.dart';
import 'package:loancalculator/features/presentation/widgets/vehicle_info_column.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconContainer(iconData: Icons.directions_bike),
        SizedBox(width: 20),
        VehicleInfoColumn(),
      ],
    );
  }
}
