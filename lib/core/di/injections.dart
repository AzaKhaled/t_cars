import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:t_cars/core/network/service/maintenance_repo.dart';
import 'package:t_cars/core/utils/cubits/theme/theme_cubit.dart';
import 'package:t_cars/feuture/home/cubit/home_cubit.dart';

final sl = GetIt.instance;

Future<void> initInjections() async {
  final sharedPref = await SharedPreferences.getInstance();

  // Core
  sl.registerLazySingleton<SharedPreferences>(() => sharedPref);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  // Repositories
  sl.registerLazySingleton<MaintenanceRepo>(
    () => MaintenanceRepo(sl<FirebaseFirestore>()),
  );

  // Cubits
  sl.registerFactory<MaintenanceCubit>(
    () => MaintenanceCubit(sl<MaintenanceRepo>()),
  );
  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit());
}
