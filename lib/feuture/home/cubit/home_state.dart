import 'package:t_cars/core/models/maintenance_model.dart';

abstract class MaintenanceState {}

class MaintenanceInitial extends MaintenanceState {}
class MaintenanceLoading extends MaintenanceState {}
class MaintenanceLoaded extends MaintenanceState {
  final List<MaintenanceCenter> centers;
  MaintenanceLoaded(this.centers);
}
class MaintenanceError extends MaintenanceState {
  final String message;
  MaintenanceError(this.message);
}
