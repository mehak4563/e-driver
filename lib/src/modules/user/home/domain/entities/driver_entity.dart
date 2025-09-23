class Driver {
  final String? profilePictureUrl;
  final String? name;
  final double? rating;
  final String? bio;
  final bool isAvailable;
  final double price;
  final double maximumRides;

  Driver({
   required this.price,
     this.profilePictureUrl,
     this.name,
     this.rating,
     this.bio,
     required this.isAvailable,
    required this.maximumRides,
  });
}
