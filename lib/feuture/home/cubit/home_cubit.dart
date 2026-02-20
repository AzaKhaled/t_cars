import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:t_cars/core/models/maintenance_model.dart';
import 'package:t_cars/feuture/home/cubit/home_state.dart';
import 'package:t_cars/core/network/service/maintenance_repo.dart';

enum MaintenanceFilter { bestRated, nearest }

class MaintenanceCubit extends Cubit<MaintenanceState> {
  final MaintenanceRepo repo;
  MaintenanceCubit(this.repo) : super(MaintenanceInitial());

  MaintenanceFilter currentFilter = MaintenanceFilter.bestRated;
  String selectedCarType = 'All Cars';
  Position? userPosition;

  StreamSubscription? _subscription;
  List<MaintenanceCenter> _allCenters = [];

  /// Fetch centers
  Future<void> fetchCenters() async {
    emit(MaintenanceLoading());

    await _subscription?.cancel();

    if (currentFilter == MaintenanceFilter.nearest) {
      await _ensureUserLocation();
    }

    _subscription = repo
        .getCenters(
          carType: selectedCarType == 'All Cars' ? null : selectedCarType,
        )
        .listen(
          (centers) {
            _allCenters = centers;
            emit(MaintenanceLoaded(_applyFilter()));
          },
          onError: (e) {
            emit(MaintenanceError(e.toString()));
          },
        );
  }

  void selectCarType(String type) {
    selectedCarType = type;
    fetchCenters();
  }

  Future<void> selectFilter(MaintenanceFilter filter) async {
    currentFilter = filter;
    if (filter == MaintenanceFilter.nearest) {
      await _ensureUserLocation();
    }
    emit(MaintenanceLoaded(_applyFilter()));
  }

  List<MaintenanceCenter> _applyFilter() {
    final centers = List<MaintenanceCenter>.from(_allCenters);

    if (currentFilter == MaintenanceFilter.bestRated) {
      centers.sort((a, b) => b.rating.compareTo(a.rating));
      return centers;
    }

    if (currentFilter == MaintenanceFilter.nearest && userPosition != null) {
      for (var center in centers) {
        center.distanceFromUser =
            Geolocator.distanceBetween(
              userPosition!.latitude,
              userPosition!.longitude,
              center.lat,
              center.lng,
            ) /
            1000;
      }
      centers.sort(
        (a, b) => a.distanceFromUser!.compareTo(b.distanceFromUser!),
      );
    }

    return centers;
  }

  Future<void> _ensureUserLocation() async {
    if (userPosition != null) return;

    if (!await Geolocator.isLocationServiceEnabled()) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever)
      return;

    userPosition = await Geolocator.getCurrentPosition();
    debugPrint(
      'User location: ${userPosition!.latitude}, ${userPosition!.longitude}',
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
