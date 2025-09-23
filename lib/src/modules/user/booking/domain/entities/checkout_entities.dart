import 'package:google_maps_flutter/google_maps_flutter.dart';

class Checkout {
  final String? locationName;
  final String? address;
  final LatLng? latLng;


  Checkout({
     this.locationName,
     this.address,
     this.latLng,
  });
}
