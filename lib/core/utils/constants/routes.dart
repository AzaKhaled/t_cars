import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_cars/core/di/injections.dart';
import 'package:t_cars/feuture/home/cubit/home_cubit.dart';
import 'package:t_cars/feuture/home/presentation/screen/home_screen.dart';

class Routes {
  static const String home = '/home';

  static Map<String, WidgetBuilder> get routes => {
    home: (context) => BlocProvider<MaintenanceCubit>(
      create: (context) => sl<MaintenanceCubit>()..fetchCenters(),
      child: const HomeScreen(),
    ),
  };
}
