// ignore_for_file: use_build_context_synchronously

import 'package:edriver_updated/src/components/custom_button.dart';
import 'package:edriver_updated/src/components/prompts.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/modules/user/map/presentation/controller/address_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../../components/bottom_rounded_header.dart';
import '../../../../../components/chkout_detail_card.dart';
import '../../../../../components/custom_text.dart';
import '../../../../../components/primary_button.dart';
import '../../../home/presentation/screens/home_screen.dart';
import '../controller/booking_provider.dart';
import '../../domain/entities/check_entity.dart';
import 'payment_webview_screen.dart';

class ConfirmAddressScreen extends ConsumerWidget {
  final LatLng selectedLatLng;
  final String address;

  const ConfirmAddressScreen({
    Key? key,
    required this.selectedLatLng,
    required this.address,
  }) : super(key: key);

  // void _showOrderPlacedDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(15),
  //         ),
  //         title: const Icon(
  //           Icons.check_circle,
  //           color: AppColors.logoColor,
  //           size: 60,
  //         ),
  //         content: Column(
  //           mainAxisSize: MainAxisSize.min,
  //           crossAxisAlignment: CrossAxisAlignment.center,
  //           children: [
  //             const CustomText(
  //               alignment: Alignment.center,
  //               'Booking Confirmed',
  //               textStyle: TextStyle(
  //                 fontWeight: FontWeight.bold,
  //                 fontSize: 20,
  //               ),
  //             ),
  //             10.ph,
  //             const CustomText(
  //               'Your driver will be there very soon',
  //               textAlign: TextAlign.center,
  //               textStyle: TextStyle(
  //                 fontSize: 16,
  //               ),
  //             ),
  //             20.ph,
  //             CustomButton(
  //               height: 30.h,
  //               backgroundColor: AppColors.logoColor,
  //               textColor: AppColors.primaryWhite,
  //               text: 'OK',
  //               onTap: () {
  //                 AppRouter.pushAndRemoveUntil(const HomePage());
  //               },
  //             ),
  //           ],
  //         ),
  //       );
  //     },
  //   );
  // }

  void _showPaymentSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Icon(
            Icons.check_circle,
            color: AppColors.logoColor,
            size: 60,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CustomText(
                alignment: Alignment.center,
                'Payment Successful!',
                textStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              10.ph,
              const CustomText(
                'Your booking has been confirmed. Your driver will be there very soon.',
                textAlign: TextAlign.center,
                textStyle: TextStyle(
                  fontSize: 16,
                ),
              ),
              20.ph,
              CustomButton(
                height: 30.h,
                backgroundColor: AppColors.logoColor,
                textColor: AppColors.primaryWhite,
                text: 'OK',
                onTap: () {
                  Navigator.of(context).pop(); // Close dialog
                  AppRouter.pushAndRemoveUntil(const HomePage());
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _navigateToPayment(
      BuildContext context, BookingNotifier bookingNotifier) async {
    const String userEmail = "user@example.com";
    const String userMobile = "1234567890";
    const String userName = "User Name";

    final totalAmount = bookingNotifier.calculateTotalCost().toString();

    final paymentResult = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentWebViewScreen(
          amount: totalAmount,
          email: userEmail,
          customerMobile: userMobile,
          customerName: userName,
          description:
              "Booking payment for ${bookingNotifier.selectedCard?.title}",
        ),
      ),
    );

    if (paymentResult == true) {
      _showPaymentSuccessDialog(context);
    } else {
      Prompts.showSnackBar(
        'Payment was cancelled or failed. Please try again.',
        color: AppColors.subtitle,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookingNotifier = ref.watch(bookingProvider);
    final selectedCard = bookingNotifier.selectedCard;
    final addressItem = ref.watch(addressProvider);

    final CameraPosition cameraPosition = CameraPosition(
      target: selectedLatLng,
      zoom: 14,
    );

    void handleConfirmBooking() {
      if (bookingNotifier.selectedCard == null) {
        Prompts.showSnackBar('Please select a package first');
        return;
      }

      if (bookingNotifier.locationId == null) {
        Prompts.showSnackBar('Location information is missing');
        return;
      }

      if (bookingNotifier.selectedValue == null ||
          bookingNotifier.selectedValue! <= 0) {
        Prompts.showSnackBar('Please select a valid duration');
        return;
      }

      final entity = CheckOutEntity(
        packageId: bookingNotifier.selectedCard?.id.toInt(),
        locationId: addressItem.confrimAddressData?.data?.id,
        calculationCriteria:
            bookingNotifier.getSinglePackagesData?.data?.calculationCriteria,
        count: bookingNotifier.selectedValue,
        totalCost: bookingNotifier.calculateTotalCost(),
      );

      bookingNotifier.checkOut(entity).then((_) {
        if (bookingNotifier.checkOutData?.success == true) {
          _navigateToPayment(context, bookingNotifier);
        } else {
          Prompts.showSnackBar(
            bookingNotifier.checkOutData?.message ??
                'Failed to confirm booking',
            color: AppColors.subtitle,
          );
        }
      }).catchError((error) {
        Prompts.showSnackBar(
          'An error occurred while confirming your booking',
          color: AppColors.subtitle,
        );
      });
    }

    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(
            value: 'Checkout Screen',
          ),
          Expanded(
            child: Padding(
              padding: AppInsets.all(all: 16.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: AppInsets.all(all: 8),
                      margin: AppInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: AppColors.primaryWhite,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 4.r,
                            spreadRadius: 2.r,
                            color: AppColors.borderGrey,
                            offset: const Offset(2, 2),
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.primaryWhite,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            height: 200,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8.r),
                              child: GoogleMap(
                                initialCameraPosition: cameraPosition,
                                markers: {
                                  Marker(
                                    markerId:
                                        const MarkerId('confirmed_location'),
                                    position: selectedLatLng,
                                    infoWindow: InfoWindow(
                                      title: 'Selected Location',
                                      snippet: address,
                                    ),
                                  ),
                                },
                              ),
                            ),
                          ),
                          20.ph,
                          CustomText(
                            'Confirmed Address:',
                            textStyle: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          10.ph,
                          CustomText(
                            address,
                            textStyle: TextStyle(fontSize: 16.sp),
                          ),
                          // SizedBox(
                          //   width: 150.w,
                          //   child: PrimaryButton(
                          //     borderRadius: 6,
                          //     textColor: AppColors.primaryWhite,
                          //     text: 'Share location',
                          //     loader: false,
                          //     onTap: () {
                          //       // final rideDetails = _getRideShareMessage(
                          //       //     bookingNotifier, address, selectedLatLng);
                          //       // Share.share(rideDetails);
                          //     },
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                    10.ph,
                    if (selectedCard != null)
                      Container(
                        padding: AppInsets.all(all: 8),
                        width: double.infinity,
                        child: CheckOutInfoCard(
                          color: AppColors.primaryWhite,
                          title: selectedCard.title,
                          image: selectedCard.image,
                          value: selectedCard.value,
                          onTap: () {},
                        ),
                      ),
                    10.ph,
                    if (bookingNotifier.selectedOption?.isNotEmpty ?? false)
                      Container(
                        padding: AppInsets.all(all: 16),
                        margin: AppInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryWhite,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              blurRadius: 4.r,
                              spreadRadius: 2.r,
                              color: AppColors.borderGrey,
                              offset: const Offset(2, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              'Cost Calculation:',
                              textStyle: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            10.ph,
                            _buildCostRow('Distance per hour Charges',
                                '${bookingNotifier.getSinglePackagesData?.data?.rate}'),
                            _buildCostRow('Platform fees',
                                '${bookingNotifier.platformFee}'),
                            const Divider(),
                            if (bookingNotifier.selectedValue != null &&
                                bookingNotifier.selectedValue! > 0)
                              _buildCostRow('Total Cost',
                                  '${bookingNotifier.calculateTotalCost()}'),
                          ],
                        ),
                      ),
                    30.ph,
                    SizedBox(
                      width: double.infinity,
                      child: PrimaryButton(
                        textColor: AppColors.primaryWhite,
                        text: 'Confirm Booking',
                        loader: bookingNotifier.hasLoader(ApiRoutes.checkOut),
                        onTap: handleConfirmBooking,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCostRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: TextStyle(fontSize: 12, color: AppColors.primaryDGrey)),
        Text(value,
            style: TextStyle(fontSize: 12, color: AppColors.primaryDGrey)),
      ],
    );
  }

//   String _getRideShareMessage(
//       BookingNotifier bookingNotifier, String address, LatLng latLng) {
//     final package = bookingNotifier.selectedCard?.title ?? 'N/A';
//     final duration = bookingNotifier.selectedValue?.toString() ?? 'N/A';
//     final totalCost = bookingNotifier.calculateTotalCost().toString();

//     // final location = 'https://maps.google.com/maps?q=${latLng.latitude},${latLng.longitude}&z=15';

//     final locationWithAddress =
//         'https://maps.google.com/maps?q=${Uri.encodeComponent(address)}';

//     return '''
// 🚗 Ride Share Invitation!
// Package: $package
// Duration: $duration
// Pickup/Drop-off: $address
// Location: $locationWithAddress
// Total Cost: $totalCost

// ''';
//   }

  // void _shareToWhatsApp(String message) async {
  //   final url = 'https://wa.me/?text=${Uri.encodeComponent(message)}';
  //   // ignore: deprecated_member_use
  //   if (await canLaunch(url)) {
  //     await launch(url);
  //   } else {
  //     // fallback to generic share
  //     Share.share(message);
  //   }
}
