class UserRide {
  final String pickupLocation;
  final String dropLocation;
  final String price;
  final double rating;
  final String driverName;
  final String vehicleInfo;
  final String rideDuration;
  final DateTime rideDate;
  final String status; // added field: picked, accepted, delivered

  UserRide({
    required this.pickupLocation,
    required this.dropLocation,
    required this.price,
    required this.rating,
    required this.driverName,
    required this.vehicleInfo,
    required this.rideDuration,
    required this.rideDate,
    required this.status,
  });
}