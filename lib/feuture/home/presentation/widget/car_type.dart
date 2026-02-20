import 'package:flutter/material.dart';
import 'package:t_cars/core/theme/colors.dart';
import 'package:t_cars/core/theme/text_styles.dart';
import 'package:t_cars/core/utils/constants/spacing.dart';
import 'package:t_cars/feuture/home/cubit/home_cubit.dart';

class CarTypePicker extends StatelessWidget {
  final List<String> carTypes;
  final MaintenanceCubit cubit; 

  const CarTypePicker({required this.carTypes, required this.cubit, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        verticalSpace12,
        Container(
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: ColorsManager.grayNormalHover.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        verticalSpace16,
        Text(
          'Select Car Type',
          style: TextStylesManager.bold16.copyWith(
            color: ColorsManager.textColor,
          ),
        ),
        verticalSpace8,
        ...carTypes.map(
          (type) => ListTile(
            leading: Icon(
              Icons.directions_car_rounded,
              color: cubit.selectedCarType == type
                  ? ColorsManager.primaryBlue
                  : ColorsManager.textSecondaryColor,
            ),
            title: Text(
              type,
              style: TextStylesManager.medium14.copyWith(
                color: cubit.selectedCarType == type
                    ? ColorsManager.primaryBlue
                    : ColorsManager.textColor,
              ),
            ),
            trailing: cubit.selectedCarType == type
                ? Icon(Icons.check_rounded, color: ColorsManager.primaryBlue)
                : null,
            onTap: () {
              cubit.selectCarType(type);
              Navigator.pop(context);
            },
          ),
        ),
        verticalSpace16,
      ],
    );
  }
}
