// lib/models/ride.dart

class Ride {
  final String id;
  final String pickupLocation;
  final String dropLocation;
  final DateTime dateTime;
  final double fare;
  final String vehicleType; // e.g. "Bike", "Auto", "Cab"
  final String status; // e.g. "Completed", "Cancelled"

  Ride({
    required this.id,
    required this.pickupLocation,
    required this.dropLocation,
    required this.dateTime,
    required this.fare,
    required this.vehicleType,
    this.status = 'Completed',
  });

  // Handy if you later wire this up to a local DB (sqflite) or an API
  Map<String, dynamic> toJson() => {
        'id': id,
        'pickupLocation': pickupLocation,
        'dropLocation': dropLocation,
        'dateTime': dateTime.toIso8601String(),
        'fare': fare,
        'vehicleType': vehicleType,
        'status': status,
      };

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        id: json['id'],
        pickupLocation: json['pickupLocation'],
        dropLocation: json['dropLocation'],
        dateTime: DateTime.parse(json['dateTime']),
        fare: (json['fare'] as num).toDouble(),
        vehicleType: json['vehicleType'],
        status: json['status'] ?? 'Completed',
      );
}
