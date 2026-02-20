import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_cars/core/theme/colors.dart';
import 'package:t_cars/core/theme/text_styles.dart';
import 'package:t_cars/core/utils/constants/spacing.dart';
import 'package:t_cars/feuture/home/cubit/home_cubit.dart';

class CarTypeButton extends StatelessWidget {
  const CarTypeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MaintenanceCubit>();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: ColorsManager.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorsManager.grayNormalHover.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.directions_car_rounded, size: 16, color: ColorsManager.primaryBlue),
          horizontalSpace4,
          Text(cubit.selectedCarType, style: TextStylesManager.medium13.copyWith(color: ColorsManager.textColor)),
          horizontalSpace4,
          Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: ColorsManager.textSecondaryColor),
        ],
      ),
    );
  }
}
