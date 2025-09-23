class JobModel {
  final String pickupLocation;
  final String dropLocation;
  final String price;
  final String message;

  JobModel({
    required this.pickupLocation,
    required this.dropLocation,
    required this.price,
    required this.message,
  });

  Map<String, dynamic> toJson() => {
        'pickupLocation': pickupLocation,
        'dropLocation': dropLocation,
        'price': price,
        'message': message,
      };

  factory JobModel.fromJson(Map<String, dynamic> json) => JobModel(
        pickupLocation: json['pickupLocation'],
        dropLocation: json['dropLocation'],
        price: json['price'],
        message: json['message'],
      );
}
