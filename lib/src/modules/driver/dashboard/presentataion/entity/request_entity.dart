class JobRequest {
  final String price;
  final String pickupLocation;
  final String dropOffLocation;
  final String message;

  JobRequest({
    required this.price,
    required this.pickupLocation,
    required this.dropOffLocation,
    required this.message,
  });
}
