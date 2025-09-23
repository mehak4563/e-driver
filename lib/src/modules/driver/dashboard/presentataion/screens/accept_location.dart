import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/widget/bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/components/value_box.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/provider/dashboard_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AcceptLocationScreen extends ConsumerStatefulWidget {
  final String pickupLocation;
  final String dropOffLocation;
  final String price;

  const AcceptLocationScreen({
    Key? key,
    required this.pickupLocation,
    required this.dropOffLocation,
    required this.price,
  }) : super(key: key);

  @override
  ConsumerState<AcceptLocationScreen> createState() =>
      _AcceptLocationScreenState();
}

class _AcceptLocationScreenState extends ConsumerState<AcceptLocationScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(locationAcceptanceProvider).setupMapMarkers(
          widget.pickupLocation,
          widget.dropOffLocation,
        );
    // Optionally get real route from Directions API
    // ref.read(locationAcceptanceProvider).getRouteFromDirectionsAPI();
  }

  void _showReviewDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: ReviewBottomSheet(
          duration: ref.read(locationAcceptanceProvider).duration,
          onComplete: () {
            Navigator.pop(context);
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final locationProvider = ref.watch(locationAcceptanceProvider);

    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: locationProvider.onMapCreated,
            initialCameraPosition: CameraPosition(
              target: locationProvider.pickup,
              zoom: 15,
            ),
            markers: locationProvider.markers,
            polylines: locationProvider.polylines,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
          ),
          // Loading indicator for route calculation
          if (locationProvider.isLoadingRoute)
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(AppColors.appColor),
                        ),
                      ),
                      8.pw,
                      CustomText(
                        'Calculating route...',
                        textStyle: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.primaryBlack,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        'Trip Details',
                        textStyle: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBlack,
                        ),
                      ),
                      CustomText(
                        widget.price,
                        textStyle: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.appColor2,
                        ),
                      ),
                    ],
                  ),
                  12.ph,
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: AppColors.appColor2,
                          shape: BoxShape.circle,
                        ),
                      ),
                      8.pw,
                      Expanded(
                        child: CustomText(
                          widget.pickupLocation,
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.primaryBlack,
                          ),
                        ),
                      ),
                    ],
                  ),
                  8.ph,
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: AppColors.appColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      8.pw,
                      Expanded(
                        child: CustomText(
                          widget.dropOffLocation,
                          textStyle: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.primaryBlack,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: AppColors.borderGrey,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                  16.ph,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ValueBox(
                        icon: Icons.access_time,
                        value: locationProvider.isCheckedIn
                            ? "Check Out"
                            : "Check In",
                        hintText: locationProvider.isCheckedIn
                            ? "Check Out"
                            : "Check In",
                        isTimeBox: true,
                        isLoading: locationProvider.isCheckInLoading,
                        onTap: locationProvider.isCheckInLoading
                            ? null
                            : locationProvider.toggleCheckIn,
                      ),
                      ValueBox(
                        icon: Icons.timer,
                        value: locationProvider
                            .formatDuration(locationProvider.duration),
                        hintText: "Duration",
                        isTimeBox: true,
                        onTap: () {},
                      ),
                    ],
                  ),
                  16.ph,
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          text: 'CANCEL',
                          backgroundColor: AppColors.errorColor,
                        ),
                      ),
                      16.pw,
                      Expanded(
                        child: PrimaryButton(
                          onTap: () {
                            if (locationProvider.isCheckedIn) {
                              locationProvider.toggleCheckIn();
                            }
                            _showReviewDialog();
                          },  
                          text: 'COMPLETE',
                        ),
                      ),
                    ],
                  ),
                  16.ph,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
