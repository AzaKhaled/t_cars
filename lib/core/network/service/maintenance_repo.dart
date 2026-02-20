import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:t_cars/core/models/maintenance_model.dart';

class MaintenanceRepo {
  final FirebaseFirestore firestore;

  MaintenanceRepo(this.firestore);

  Stream<List<MaintenanceCenter>> getCenters({String? carType}) {
    Query query = firestore.collection('maintenance_centers');

    if (carType != null && carType.isNotEmpty) {
      query = query.where('carTypes', arrayContains: carType);
    }

    return query.snapshots().map(
      (snapshot) =>
          snapshot.docs.map((doc) => MaintenanceCenter.fromFirestore(doc)).toList(),
    );
  }
}