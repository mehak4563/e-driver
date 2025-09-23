// import 'package:edriver/src/core/utils/app_exports.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../../../../components/bottom_rounded_header.dart';
// import '../../../../../components/primary_button.dart';
// import '../../../../../core/theme/app_colors.dart';
// import '../../../../../core/utils/app_routers.dart';
// import '../../../../user/booking/presentation/screens/map.dart';
// import 'currentlocation_screen.dart';

// class SavedAddressesScreen extends StatefulWidget {
//   final String? savedAddresses;
//   final double? latitude;
//   final double? longitude;

//   const SavedAddressesScreen({
//     super.key,
//     this.savedAddresses,
//     this.latitude,
//     this.longitude,
//   });

//   @override
//   State<SavedAddressesScreen> createState() => _SavedAddressesScreenState();
// }

// class _SavedAddressesScreenState extends State<SavedAddressesScreen> {
//   List<String> savedAddresses = [];
//   double? savedLatitude;
//   double? savedLongitude;

//   @override
//   void initState() {
//     super.initState();
//     _loadSavedAddresses();
//   }

//   Future<void> _loadSavedAddresses() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       savedAddresses = prefs.getStringList('savedAddresses') ?? [];

//       if (savedAddresses.isNotEmpty) {
//         String lastAddress = savedAddresses.last;
//         List<String> addressParts = lastAddress.split(':');
//         if (addressParts.length > 1) {
//           String coords = addressParts[1];
//           List<String> latLng = coords.split(',');
//           savedLatitude = double.tryParse(latLng[0]);
//           savedLongitude = double.tryParse(latLng[1]);
//         }
//       }
//     });
//   }

//   Future<void> _addNewAddress(String newAddress) async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       savedAddresses.add(newAddress);
//     });
//     await prefs.setStringList('savedAddresses', savedAddresses);
//   }

//   Future<void> _deleteAddress(int index) async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       savedAddresses.removeAt(index);
//     });
//     await prefs.setStringList('savedAddresses', savedAddresses);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           const ScreenHeaderWithButton(
//             value: 'Saved Addresses',
//           ),
//           Expanded(
//             child: savedAddresses.isEmpty
//                 ? const Center(child: Text('No addresses saved yet.'))
//                 : ListView.builder(
//                     itemCount: savedAddresses.length,
//                     itemBuilder: (context, index) {
//                       return Container(
//                         padding: const EdgeInsets.all(8),
//                         margin: const EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 8),
//                         decoration: BoxDecoration(
//                           color: AppColors.primaryWhite,
//                           borderRadius: BorderRadius.circular(8.r),
//                           boxShadow: const [
//                             BoxShadow(
//                               blurRadius: 4,
//                               spreadRadius: 2,
//                               color: AppColors.borderGrey,
//                               offset: Offset(2, 2),
//                             ),
//                           ],
//                         ),
//                         child: ListTile(
//                           leading: const Icon(Icons.location_on),
//                           title: Text(savedAddresses[index]),
//                           trailing: IconButton(
//                             icon: const Icon(Icons.delete, color: Colors.red),
//                             onPressed: () {
//                               _showDeleteConfirmationDialog(index);
//                             },
//                           ),
//                           onTap: () async {
//                             String selectedAddress = savedAddresses[index];
//                             List<String> addressParts =
//                                 selectedAddress.split(':');

//                             String coords = addressParts[1];
//                             List<String> latLng = coords.split(',');
//                             double? latitude = double.tryParse(latLng[0]);
//                             double? longitude = double.tryParse(latLng[1]);

//                             await Navigator.pushReplacement(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => BookingScreen(
//                                   address: addressParts[0],
//                                   //   latitude: latitude,
//                                   // longitude: longitude,
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       );
//                     },
//                   ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: PrimaryButton(
//               text: 'Add New Address',
//               textColor: AppColors.primaryWhite,
//               onTap: () async {
//                 final newAddress =
//                     await AppRouter.push(const UserCurrentLocation());
//                 if (newAddress != null) {
//                   _addNewAddress(newAddress);
//                 }
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showDeleteConfirmationDialog(int index) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: const Text('Delete Address'),
//           content: const Text('Are you sure you want to delete this address?'),
//           actions: [
//             TextButton(
//               child: const Text('Cancel'),
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//             TextButton(
//               child: const Text('Delete'),
//               onPressed: () {
//                 _deleteAddress(index);
//                 Navigator.of(context).pop();
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }
// }


// // import 'package:flutter/material.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:google_maps_flutter/google_maps_flutter.dart';
// // import 'package:geolocator/geolocator.dart'; // For getting the booking's current location
// //
// // class SavedAddressesScreen extends StatefulWidget {
// //   const SavedAddressesScreen({super.key});
// //
// //   @override
// //   _SavedAddressesScreenState createState() => _SavedAddressesScreenState();
// // }
// //
// // class _SavedAddressesScreenState extends State<SavedAddressesScreen> {
// //   List<String> savedAddresses = [];
// //   List<LatLng> savedLocations = [];
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadSavedAddresses();
// //   }
// //
// //   Future<void> _loadSavedAddresses() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     List<String> addresses = prefs.getStringList('savedAddresses') ?? [];
// //     List<String>? locationsList = prefs.getStringList('savedLocations');
// //     List<LatLng> locations = [];
// //
// //     if (locationsList != null) {
// //       for (String location in locationsList) {
// //         List<String> latLng = location.split(',');
// //         locations.add(LatLng(double.parse(latLng[0]), double.parse(latLng[1])));
// //       }
// //     }
// //
// //     setState(() {
// //       savedAddresses = addresses;
// //       savedLocations = locations;
// //     });
// //   }
// //
// //   Future<void> _saveCurrentLocation() async {
// //     Position position = await _determinePosition();
// //     LatLng currentLocation = LatLng(position.latitude, position.longitude);
// //
// //     final prefs = await SharedPreferences.getInstance();
// //     List<String> locations = prefs.getStringList('savedLocations') ?? [];
// //     locations.add('${currentLocation.latitude},${currentLocation.longitude}');
// //     await prefs.setStringList('savedLocations', locations);
// //
// //     setState(() {
// //       savedLocations.add(currentLocation);
// //     });
// //   }
// //
// //   Future<Position> _determinePosition() async {
// //     bool serviceEnabled;
// //     LocationPermission permission;
// //
// //     serviceEnabled = await Geolocator.isLocationServiceEnabled();
// //     if (!serviceEnabled) {
// //       return Future.error('Location services are disabled.');
// //     }
// //
// //     permission = await Geolocator.checkPermission();
// //     if (permission == LocationPermission.denied) {
// //       permission = await Geolocator.requestPermission();
// //       if (permission == LocationPermission.denied) {
// //         return Future.error('Location permissions are denied');
// //       }
// //     }
// //
// //     if (permission == LocationPermission.deniedForever) {
// //       return Future.error('Location permissions are permanently denied.');
// //     }
// //
// //     return await Geolocator.getCurrentPosition();
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Saved Addresses'),
// //       ),
// //       body: Column(
// //         children: [
// //           Expanded(
// //             child: savedLocations.isEmpty
// //                 ? const Center(child: Text('No saved locations yet.'))
// //                 : ListView.builder(
// //               itemCount: savedLocations.length,
// //               itemBuilder: (context, index) {
// //                 return Column(
// //                   children: [
// //                     ListTile(
// //                       leading: const Icon(Icons.location_on),
// //                       title: Text(
// //                           'Lat: ${savedLocations[index].latitude}, Lng: ${savedLocations[index].longitude}'
// //                       ),
// //                       trailing: IconButton(
// //                         icon: const Icon(Icons.delete, color: Colors.red),
// //                         onPressed: () {
// //                           _showDeleteConfirmationDialog(index);
// //                         },
// //                       ),
// //                     ),
// //                     SizedBox(
// //                       height: 200, // Map container height
// //                       child: GoogleMap(
// //                         initialCameraPosition: CameraPosition(
// //                           target: savedLocations[index],
// //                           zoom: 14,
// //                         ),
// //                         markers: {
// //                           Marker(
// //                             markerId: MarkerId(index.toString()),
// //                             position: savedLocations[index],
// //                           ),
// //                         },
// //                       ),
// //                     ),
// //                   ],
// //                 );
// //               },
// //             ),
// //           ),
// //           Padding(
// //             padding: const EdgeInsets.all(8.0),
// //             child: ElevatedButton(
// //               onPressed: _saveCurrentLocation,
// //               child: const Text('Save Current Location'),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Future<void> _deleteAddress(int index) async {
// //     final prefs = await SharedPreferences.getInstance();
// //     setState(() {
// //       savedLocations.removeAt(index);
// //     });
// //     List<String> locations = savedLocations
// //         .map((location) => '${location.latitude},${location.longitude}')
// //         .toList();
// //     await prefs.setStringList('savedLocations', locations);
// //   }
// //
// //   void _showDeleteConfirmationDialog(int index) {
// //     showDialog(
// //       context: context,
// //       builder: (BuildContext context) {
// //         return AlertDialog(
// //           title: const Text('Delete Location'),
// //           content: const Text('Are you sure you want to delete this location?'),
// //           actions: [
// //             TextButton(
// //               child: const Text('Cancel'),
// //               onPressed: () {
// //                 Navigator.of(context).pop();
// //               },
// //             ),
// //             TextButton(
// //               child: const Text('Delete'),
// //               onPressed: () {
// //                 _deleteAddress(index);
// //                 Navigator.of(context).pop();
// //               },
// //             ),
// //           ],
// //         );
// //       },
// //     );
// //   }
// // }

