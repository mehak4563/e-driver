import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/core/utils/buffers.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/entity/request_entity.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/screens/dashboard.dart';
import 'package:edriver_updated/src/modules/driver/job_post/presentation/screens/previous_rides.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/screens/profile.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

final bottomNavBarProvider =
    ChangeNotifierProvider.autoDispose((ref) => BottomNavBarProvider());

final locationAcceptanceProvider =
    ChangeNotifierProvider.autoDispose((ref) => LocationAcceptanceProvider());

class LocationAcceptanceProvider extends ChangeNotifier {
  GoogleMapController? mapController;
  Set<Marker> markers = {};
  Set<Polyline> polylines = {};
  bool isCheckedIn = false;
  Timer? timer;
  Duration duration = Duration.zero;
  DateTime? checkInTime;
  bool isLoadingRoute = false;
  bool isCheckInLoading = false;

  final LatLng pickup = const LatLng(24.939214, 67.102063);
  final LatLng dropoff = const LatLng(24.919770950813344, 67.1432615128038);

  void setupMapMarkers(String pickupLocation, String dropOffLocation) {
    markers = {
      Marker(
        markerId: const MarkerId('pickup'),
        position: pickup,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: InfoWindow(title: pickupLocation),
      ),
      Marker(
        markerId: const MarkerId('dropoff'),
        position: dropoff,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: InfoWindow(title: dropOffLocation),
      ),
    };

    // Create a more realistic route with waypoints
    _createRoutePolyline();
    notifyListeners();
  }

  void _createRoutePolyline() {
    // Create waypoints for a more realistic route
    final List<LatLng> routePoints = _generateRoutePoints();

    polylines = {
      Polyline(
        polylineId: const PolylineId('route'),
        points: routePoints,
        color: Colors.blue,
        width: 5,
        geodesic: true,
        startCap: Cap.roundCap,
        endCap: Cap.roundCap,
        jointType: JointType.round,
      ),
    };
  }

  List<LatLng> _generateRoutePoints() {
    // Generate intermediate points for a more realistic route
    final List<LatLng> points = [pickup];

    // Add some intermediate waypoints to make the route more realistic
    final double latDiff = dropoff.latitude - pickup.latitude;
    final double lngDiff = dropoff.longitude - pickup.longitude;

    // Create 5 intermediate points
    for (int i = 1; i <= 5; i++) {
      final double fraction = i / 6.0;
      final LatLng waypoint = LatLng(
        pickup.latitude + (latDiff * fraction),
        pickup.longitude + (lngDiff * fraction),
      );
      points.add(waypoint);
    }

    points.add(dropoff);
    return points;
  }

  Future<void> getRouteFromDirectionsAPI() async {
    try {
      isLoadingRoute = true;
      notifyListeners();

      const String apiKey =
          'YOUR_GOOGLE_MAPS_API_KEY'; // Replace with your API key
      final String origin = '${pickup.latitude},${pickup.longitude}';
      final String destination = '${dropoff.latitude},${dropoff.longitude}';

      final String url =
          'https://maps.googleapis.com/maps/api/directions/json?origin=$origin&destination=$destination&key=$apiKey';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'OK') {
          final List<dynamic> routes = data['routes'];
          if (routes.isNotEmpty) {
            final String polylinePoints =
                routes[0]['overview_polyline']['points'];
            final List<LatLng> routePoints = _decodePolyline(polylinePoints);

            polylines = {
              Polyline(
                polylineId: const PolylineId('route'),
                points: routePoints,
                color: Colors.blue,
                width: 5,
                geodesic: true,
                startCap: Cap.roundCap,
                endCap: Cap.roundCap,
                jointType: JointType.round,
              ),
            };
            notifyListeners();
          }
        }
      }
    } catch (e) {
      appPrint('Error getting route from Directions API: $e');
      // Fallback to generated route
      _createRoutePolyline();
    } finally {
      isLoadingRoute = false;
      notifyListeners();
    }
  }

  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> poly = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      final p = LatLng((lat / 1E5).toDouble(), (lng / 1E5).toDouble());
      poly.add(p);
    }
    return poly;
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    fitBounds();
  }

  void fitBounds() {
    if (mapController == null) return;

    final bounds = LatLngBounds(
      southwest: LatLng(
        pickup.latitude < dropoff.latitude ? pickup.latitude : dropoff.latitude,
        pickup.longitude < dropoff.longitude
            ? pickup.longitude
            : dropoff.longitude,
      ),
      northeast: LatLng(
        pickup.latitude > dropoff.latitude ? pickup.latitude : dropoff.latitude,
        pickup.longitude > dropoff.longitude
            ? pickup.longitude
            : dropoff.longitude,
      ),
    );

    mapController!.animateCamera(CameraUpdate.newLatLngBounds(bounds, 50));
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String hours = twoDigits(duration.inHours);
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }

  void toggleCheckIn() async {
    if (isCheckInLoading) return; // Prevent multiple clicks

    if (!isCheckedIn) {
      // Starting check-in process
      isCheckInLoading = true;
      notifyListeners();

      // Simulate loading time (2 seconds)
      await Future.delayed(const Duration(seconds: 2));

      // Start check-in
      isCheckedIn = true;
      checkInTime = DateTime.now();
      timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        duration = DateTime.now().difference(checkInTime!);
        notifyListeners();
      });

      isCheckInLoading = false;
      notifyListeners();
    } else {
      // Check-out process (immediate)
      timer?.cancel();
      duration = Duration.zero;
      checkInTime = null;
      isCheckedIn = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }
}

class BottomNavBarProvider extends ChangeNotifier with Buffers {
  int selectedIndex = 0;
  int myOrderIndex = 0;

  List<Widget> get dashboardScreens => <Widget>[
        const Dashboard(),
        const PreviousRides(),

        const DriverProfileScreen(),
        //   const DriverPostJobScreen(),

        //  OrderScreen(tabIndex: myOrderIndex),
        //const ProfileScreen(),
      ];

  void onItemTapped(int index) {
    selectedIndex = index;
    if (index == 1) {
      myOrderIndex = 1;
    }

    notifyListeners();
  }

  bool isSelected(int index) {
    return selectedIndex == index;
  }

  final List<JobRequest> _jobRequests = [
    JobRequest(
      price: 'Rs. 1500',
      pickupLocation: 'Gulshan Town,',
      dropOffLocation: 'Johar Town,',
      message: 'Please deliver safely!',
    ),
  ];

  List<JobRequest> get jobRequests => _jobRequests;

  void addJob(JobRequest job) {
    _jobRequests.insert(0, job);
    notifyListeners();
  }
}
