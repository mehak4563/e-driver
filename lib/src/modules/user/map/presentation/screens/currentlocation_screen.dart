import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/modules/user/map/presentation/widget/add_address_selection_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../../components/custom_text.dart';
import '../../../../../components/primary_button.dart';
import '../controller/map_controller.dart';

class GetUserCurrentLocation extends ConsumerWidget {
  const GetUserCurrentLocation({super.key});

  static const CameraPosition kGooglePlex = CameraPosition(
    target: LatLng(24.8607, 67.0011),
    zoom: 14,
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final currentLocation = ref.watch(locationNotifier);
    // final locationNotifier = ref.read(locationNotifier.notifier);
    //
    final locationNotifier = ref.watch(locationProvider);
    //  final locationNotifierRead = ref.read(locationProvider);
    final LatLng? currentLatLng = locationNotifier.currentLatLng;

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 2,
                child: currentLatLng != null
                    ? GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: currentLatLng,
                          zoom: 14,
                        ),
                        markers: locationNotifier.markers,
                        onMapCreated: (GoogleMapController controller) {},
                      )
                    : const Center(child: CircularProgressIndicator()),
              ),
            ],
          ),
          Positioned(
            top: 50,
            left: 15,
            right: 15,
            child: _buildSearchBox(),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.39.h,
            // minChildSize: 0.1,
            //  maxChildSize: 0.6,
            builder: (BuildContext context, ScrollController scrollController) {
              return _buildBottomSheet(
                  context, locationNotifier.address, currentLatLng, ref);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBox() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search the place you want to go",
                border: InputBorder.none,
              ),
              onChanged: (value) {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSheet(BuildContext context, String address,
      LatLng? currentLatLng, WidgetRef ref) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom +
                20, // handle keyboard
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Center(
                      child: Container(
                        height: 5,
                        width: 50,
                        color: Colors.grey[300],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          'Confirm Address',
                          textStyle: TextStyle(
                            fontSize: AppSize.appBarElevation,
                            fontWeight: FontWeight.bold,
                            color: AppColors.logoColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    CustomText(
                      'Address: $address',
                      textStyle: TextStyle(
                        fontSize: AppSize.middleSize,
                        fontWeight: FontWeight.normal,
                        color: AppColors.primaryBlack,
                      ),
                    ),
                    20.ph,
                    PrimaryButton(
                      text: 'Add Address Details',
                      onTap: () {
                        if (currentLatLng != null) {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (context) => AddAddressBottomSheet(
                              initialAddress: address,
                              initialLatLng: currentLatLng,
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Location not available')),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
