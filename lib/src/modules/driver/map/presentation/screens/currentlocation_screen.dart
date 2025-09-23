// import 'package:edriver/src/core/utils/app_extensions.dart';
// import 'package:edriver/src/core/utils/app_routers.dart';
// import 'package:edriver/src/modules/driver/authentication/presentation/screens/Registration/basic_info.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import '../../../../../components/custom_text.dart';
// import '../../../../../components/primary_button.dart';
// import '../../../../../core/theme/app_colors.dart';
// import '../../../../../core/utils/app_size.dart';
// import '../controller/map_controller.dart';

// class UserCurrentLocation extends ConsumerWidget {
//   const UserCurrentLocation({super.key});

//   static const CameraPosition kGooglePlex = CameraPosition(
//     target: LatLng(24.8607, 67.0011),
//     zoom: 14,
//   );

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // final currentLocation = ref.watch(locationNotifier);
//     // final locationNotifier = ref.read(locationNotifier.notifier);
//     //
//     final locationNotifier = ref.watch(locationProvider);
//     //  final locationNotifierRead = ref.read(locationProvider);
//     final LatLng? currentLatLng = locationNotifier.currentLatLng;


//     return Scaffold(
//       body: Stack(
//         children: [
//           Column(
//             children: [
//               Expanded(
//                 flex: 2,
//                 child: currentLatLng != null
//                     ? GoogleMap(
//                   initialCameraPosition: CameraPosition(
//                     target: currentLatLng,
//                     zoom: 14,
//                   ),
//                   markers: locationNotifier.markers,
//                   onMapCreated: (GoogleMapController controller) {
//                   },
//                 )
//                     : const Center(child: CircularProgressIndicator()),
//               ),
//             ],
//           ),
//           Positioned(
//             top: 50,
//             left: 15,
//             right: 15,
//             child: _buildSearchBox(),
//           ),
//           DraggableScrollableSheet(
//             initialChildSize: 0.3,
//             minChildSize: 0.2,
//             maxChildSize: 0.6,
//             builder: (BuildContext context, ScrollController scrollController) {
//               return _buildBottomSheet(context, locationNotifier.address, currentLatLng);
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSearchBox() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 15),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 5,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           const Icon(Icons.search, color: Colors.grey),
//           const SizedBox(width: 10),
//           Expanded(
//             child: TextField(
//               decoration: const InputDecoration(
//                 hintText: "Search the place you want to go",
//                 border: InputBorder.none,
//               ),
//               onChanged: (value) {
//                 // Handle search logic
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildBottomSheet(BuildContext context, String address,LatLng? currentLatLng) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 10,
//             spreadRadius: 5,
//           ),
//         ],
//       ),
//       child: ListView(
//         controller: ScrollController(),
//         clipBehavior: Clip.none,
//         children: [
//           Center(
//             child: Container(
//               height: 5,
//               width: 50,
//               color: Colors.grey[300],
//             ),
//           ),
//           const SizedBox(height: 10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               CustomText(
//                 'Confirm Address',
//                 textStyle: TextStyle(
//                   fontSize: AppSize.appBarElevation,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.logoColor,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           CustomText(
//             'Address: $address',
//             textStyle: TextStyle(
//               fontSize: AppSize.middleSize,
//               fontWeight: FontWeight.normal,
//               color: AppColors.primaryBlack,
//             ),
//           ),
//           20.ph,
//           PrimaryButton(
//             text: 'Confirm Address',
//             onTap: () {
//               if (currentLatLng != null) {
//                 AppRouter.pushReplacement( BasicInfoScreen(
//                   address: address,
//                   latitude: currentLatLng.latitude,
//                   longitude: currentLatLng.longitude,
//                 ),);
//                 // Navigator.push(
//                 //   context,
//                 //   MaterialPageRoute(
//                 //     builder: (context) => HomePage(
//                 //       address: address,
//                 //       latitude: currentLatLng.latitude,
//                 //       longitude: currentLatLng.longitude,
//                 //     ),
//                 //   ),

//               } else {

//               }
//             },
//           ),
//           //     20.ph,
//           //     PrimaryButton(
//           //       text: 'Save Address',
//           //       onTap: () async {
//           // final prefs = await SharedPreferences.getInstance();
//           // List<String> savedAddresses =
//           //     prefs.getStringList('savedAddresses') ?? [];
//           // if (!savedAddresses.contains(address)) {
//           //   savedAddresses.add(address);
//           //   await prefs.setStringList('savedAddresses', savedAddresses);
//           // }
//           // AppRouter.push(const SavedAddressesScreen(
//           //
//           // ));
//           //
//           //       },
//           //
//           //     ),
//           // 20.ph,
//           // PrimaryButton(
//           //   text: 'Save Address',
//           //   onTap: () async {
//           //     if (currentLatLng != null) {
//           //       final prefs = await SharedPreferences.getInstance();
//           //       List<String> savedAddresses = prefs.getStringList('savedAddresses') ?? [];
//           //
//           //       String addressWithLatLng = '$address:${currentLatLng.latitude},${currentLatLng.longitude}';
//           //
//           //       if (!savedAddresses.contains(addressWithLatLng)) {
//           //         savedAddresses.add(addressWithLatLng);
//           //         await prefs.setStringList('savedAddresses', savedAddresses);
//           //
//           //          await prefs.setDouble('saved_latitude', currentLatLng.latitude);
//           //         await prefs.setDouble('saved_longitude', currentLatLng.longitude);
//           //       }
//           //
//           //       AppRouter.push(const SavedAddressesScreen());
//           //     }
//           //   },
//           // ),


//         ],
//       ),
//     );
//   }
// }