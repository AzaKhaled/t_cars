import 'package:cloud_firestore/cloud_firestore.dart';

class MaintenanceCenter {
  final String id;
  final String name;
  final double rating;
  final double lat;
  final double lng;
  final List<String> carTypes;
  final String imageUrl;

  double? distanceFromUser;

  MaintenanceCenter({
    required this.id,
    required this.name,
    required this.rating,
    required this.lat,
    required this.lng,
    required this.carTypes,
    required this.imageUrl,
    this.distanceFromUser,
  });

  factory MaintenanceCenter.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return MaintenanceCenter(
      id: doc.id,
      name: data['name'] ?? '',
      rating: (data['rating'] ?? 0).toDouble(),
      lat: (data['lat'] ?? 0).toDouble(),
      lng: (data['lng'] ?? 0).toDouble(),
      carTypes: List<String>.from(data['carTypes'] ?? []),
      imageUrl: data['imageUrl'] ?? '',
    );
  }
}