import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_cars/core/theme/colors.dart';
import 'package:t_cars/core/theme/text_styles.dart';
import 'package:t_cars/core/utils/constants/primary/conditional_builder.dart';
import 'package:t_cars/feuture/home/cubit/home_cubit.dart';
import 'package:t_cars/feuture/home/cubit/home_state.dart';
import 'package:t_cars/feuture/home/presentation/widget/car_button.dart';
import 'package:t_cars/feuture/home/presentation/widget/car_type.dart';
import 'package:t_cars/feuture/home/presentation/widget/filter_tabs.dart';
import 'package:t_cars/feuture/home/presentation/widget/maintenance_cad.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final carTypes = ['All Cars', 'Sedan', 'SUV', 'Truck'];
    final cubit = context.read<MaintenanceCubit>();

    return Scaffold(
      backgroundColor: ColorsManager.backgroundColor,
      appBar: AppBar(
        backgroundColor: ColorsManager.primaryBlue,
        elevation: 0,
        title: Text(
          'Maintenance Centers',
          style: TextStylesManager.bold18.copyWith(
            color: ColorsManager.darkTextPrimary,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => showModalBottomSheet(
                      context: context,
                      backgroundColor: ColorsManager.cardColor,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (_) => CarTypePicker(
                        carTypes: carTypes,
                        cubit: cubit, 
                      ),
                    ),
                    child: CarTypeButton(),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: FilterTabs(),
          ),
          Expanded(
            child: BlocBuilder<MaintenanceCubit, MaintenanceState>(
              builder: (context, state) {
                return ConditionalBuilder(
                  loadingState: state is MaintenanceLoading,
                  successBuilder: (context) {
                    if (state is MaintenanceLoaded) {
                      if (state.centers.isEmpty) {
                        return Center(
                          child: Text(
                            'No centers found.',
                            style: TextStylesManager.regular14.copyWith(
                              color: ColorsManager.textSecondaryColor,
                            ),
                          ),
                        );
                      }


                     return ListView.builder(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
  itemCount: state.centers.length,
  itemBuilder: (context, index) {
    final center = state.centers[index];
    final distance = center.distanceFromUser ?? 0.0;

    return MaintenanceCard(
      center: center,
      distance: distance,
    );
  },
);}
                    return const SizedBox.shrink();
                  },
                  loadingBuilder: (context) => const Center(
                    child: CircularProgressIndicator(
                      color: ColorsManager.primaryBlue,
                    ),
                  ),
                  errorState: state is MaintenanceError,
                  errorBuilder: (context) => Center(
                    child: Text(
                      state is MaintenanceError
                          ? state.message
                          : 'Unknown Error',
                      style: TextStylesManager.regular14.copyWith(
                        color: ColorsManager.error,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
