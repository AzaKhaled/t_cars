import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_cars/core/theme/colors.dart';
import 'package:t_cars/core/theme/text_styles.dart';
import 'package:t_cars/core/utils/constants/spacing.dart';
import 'package:t_cars/feuture/home/cubit/home_cubit.dart';
import 'package:t_cars/feuture/home/cubit/home_state.dart';

class FilterTabs extends StatelessWidget {
  const FilterTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MaintenanceCubit, MaintenanceState>(
      builder: (context, state) {
        final cubit = context.read<MaintenanceCubit>();

        return Container(
          decoration: BoxDecoration(
            color: ColorsManager.cardColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: ColorsManager.grayNormalHover.withValues(alpha: 0.2)),
          ),
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              _FilterTab(
                icon: Icons.star_rounded,
                label: 'Best Rated',
                isSelected: cubit.currentFilter == MaintenanceFilter.bestRated,
                onTap: () => cubit.selectFilter(MaintenanceFilter.bestRated),
              ),
              _FilterTab(
                icon: Icons.location_on_rounded,
                label: 'Nearest Center',
                isSelected: cubit.currentFilter == MaintenanceFilter.nearest,
                onTap: () => cubit.selectFilter(MaintenanceFilter.nearest),
              ),
            ],
          ),
        );
      },
    );
  }
}
class _FilterTab extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterTab({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? ColorsManager.yellow : ColorsManager.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: isSelected ? Colors.white : ColorsManager.textSecondaryColor),
              horizontalSpace6,
              Text(label, style: TextStylesManager.medium13.copyWith(color: isSelected ? Colors.white : ColorsManager.textSecondaryColor)),
            ],
          ),
        ),
      ),
    );
  }
}
