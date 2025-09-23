import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

final locationProvider = ChangeNotifierProvider<LocationNotifier>((ref) {
  return LocationNotifier();
});

class LocationNotifier extends ChangeNotifier {
  LatLng? _currentLatLng;
  String _addressLocation = '';
  final Set<Marker> _markers = {};

  LocationNotifier() {
    loadData();
  }

  String get address => _addressLocation;
  Set<Marker> get markers => _markers;
  LatLng? get currentLatLng => _currentLatLng;

  Future<void> loadData() async {
    try {
      Position position = await _getUserCurrentPosition();
      _currentLatLng = LatLng(position.latitude, position.longitude);

      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      Placemark place = placemarks.first;

      _addressLocation =
          '${place.street},${place.postalCode}, ${place.subLocality}, '
          '${place.locality}, ${place.administrativeArea}, ${place.country}';

      // marker
      _markers.add(Marker(
        markerId: const MarkerId('currentLocation'),
        position: _currentLatLng!,
        infoWindow: const InfoWindow(title: 'My current location'),
      ));

      notifyListeners();
    } catch (e) {
      _currentLatLng = null;
      notifyListeners();
      rethrow;
    }
  }

  Future<Position> _getUserCurrentPosition() async {
    await Geolocator.requestPermission();
    return await Geolocator.getCurrentPosition();
  }

}
