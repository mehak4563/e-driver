import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../components/bottom_rounded_header.dart';
import '../../../../../components/custom_button.dart';
import '../../../../../components/custom_text.dart';
import '../../data/dto/get_driver_list_dto.dart';
import '../controller/booking_provider.dart';
import 'checkout.dart';

class DriverScreen extends ConsumerStatefulWidget {
  final String confirmedAddress;
  final LatLng addressLocation;

  const DriverScreen({
    Key? key,
    required this.confirmedAddress,
    required this.addressLocation,
  }) : super(key: key);

  @override
  ConsumerState<DriverScreen> createState() => _DriverScreenState();
}

class _DriverScreenState extends ConsumerState<DriverScreen> {
  double? selectedRating;
  bool sortByHighestPrice = false;
  bool sortByLowestPrice = false;
  bool sortByMaximumRides = false;
  bool sortByMinimumRides = false;

  @override
  Widget build(BuildContext context) {
    final bookingNotifier = ref.watch(bookingProvider);
    final drivers = bookingNotifier.getDriverListData?.data ?? [];

    List<Datum> filteredDrivers = selectedRating == null
        ? drivers
        : drivers
            .where((driver) => (driver.rating ?? 0) >= selectedRating!)
            .toList();

    if (sortByHighestPrice) {
      filteredDrivers.sort((a, b) => (double.tryParse(b.rate ?? '0') ?? 0)
          .compareTo(double.tryParse(a.rate ?? '0') ?? 0));
    } else if (sortByLowestPrice) {
      filteredDrivers.sort((a, b) => (double.tryParse(a.rate ?? '0') ?? 0)
          .compareTo(double.tryParse(b.rate ?? '0') ?? 0));
    }

    if (sortByMaximumRides) {
      filteredDrivers.sort(
          (a, b) => (b.completedRides ?? 0).compareTo(a.completedRides ?? 0));
    } else if (sortByMinimumRides) {
      filteredDrivers.sort(
          (a, b) => (a.completedRides ?? 0).compareTo(b.completedRides ?? 0));
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final isLargeScreen = screenWidth > 600;

    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(
            value: 'Drivers list',
          ),
          20.ph,
          Padding(
            padding: AppInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  'Confirmed Address:',
                  textStyle: TextStyle(
                      fontSize: isLargeScreen ? 20 : 18,
                      fontWeight: FontWeight.bold),
                ),
                CustomText(
                  widget.confirmedAddress,
                  textStyle: TextStyle(
                      fontSize: isLargeScreen ? 18 : 16,
                      color: AppColors.textFeild),
                ),
                SizedBox(
                  height: 200.h,
                  width: double.infinity,
                  child: GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: widget.addressLocation,
                      zoom: 14,
                    ),
                    markers: {
                      Marker(
                        markerId: const MarkerId('confirmedAddress'),
                        position: widget.addressLocation,
                        infoWindow: const InfoWindow(title: 'Delivery Address'),
                      ),
                    },
                  ),
                ),
                20.ph,
              ],
            ),
          ),
          Padding(
            padding: AppInsets.symmetric(horizontal: 8, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ChoiceChip(
                    label: const CustomText('Top Rated'),
                    selected: selectedRating == 4.0,
                    onSelected: (selected) {
                      setState(() {
                        selectedRating = selected ? 4.0 : null;
                        sortByMaximumRides = false;
                        sortByLowestPrice = false;
                      });
                    },
                  ),
                  10.pw,
                  ChoiceChip(
                    label: const CustomText('Max Rides'),
                    selected: sortByMaximumRides,
                    onSelected: (selected) {
                      setState(() {
                        sortByMaximumRides = selected;
                        sortByLowestPrice = false;
                      });
                    },
                  ),
                  10.pw,
                  ChoiceChip(
                    label: const CustomText('Lowest Price'),
                    selected: sortByLowestPrice,
                    onSelected: (selected) {
                      setState(() {
                        sortByLowestPrice = selected;
                        sortByMaximumRides = false;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemCount: filteredDrivers.length,
              itemBuilder: (context, index) {
                final driver = filteredDrivers[index];
                return Container(
                  margin:
                      AppInsets.symmetric(horizontal: isLargeScreen ? 32 : 16),
                  decoration: BoxDecoration(
                    color: AppColors.primaryWhite,
                    borderRadius: BorderRadius.circular(8.r),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 4,
                        spreadRadius: 2,
                        color: AppColors.borderGrey,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: AppInsets.all(all: 16.0),
                    title: Text(
                      driver.name ?? '',
                      style: TextStyle(
                        fontSize: isLargeScreen
                            ? AppSize.middleSize + 2
                            : AppSize.middleSize,
                        color: AppColors.primaryBlack,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomText(
                              'Rating:',
                              textStyle: TextStyle(
                                fontSize: AppSize.containerBorder,
                                color: AppColors.primaryDGrey,
                              ),
                            ),
                            RatingBarIndicator(
                              rating: driver.rating?.toDouble() ?? 0,
                              itemBuilder: (context, index) => const Icon(
                                Icons.star,
                                color: Colors.amber,
                              ),
                              itemCount: 5,
                              itemSize: 20.0,
                              direction: Axis.horizontal,
                            ),
                            // 10.pw,
                            Flexible(
                              child: CustomText(
                                '${driver.rating ?? 0}',
                                textStyle: TextStyle(
                                  fontSize: AppSize.containerBorder,
                                  color: AppColors.primaryDGrey,
                                ),
                              ),
                            ),
                          ],
                        ),
                        4.ph,
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: CustomText(
                            'Completed Rides: ${driver.completedRides ?? 0}',
                            textStyle: TextStyle(
                              fontSize: AppSize.containerBorder,
                              color: AppColors.primaryDGrey,
                            ),
                          ),
                        ),
                        4.ph,
                        CustomText(
                          'Rate: ${driver.rate ?? '0'} per ${driver.calculationCriteria ?? 'hour'}',
                          textStyle: TextStyle(
                            fontSize: AppSize.containerBorder,
                            color: AppColors.primaryDGrey,
                          ),
                        ),
                        const Divider(),
                        4.ph,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            CustomButton(
                              height: 50.h,
                              width: 100,
                              backgroundColor: AppColors.appColor,
                              text: 'Book',
                              onTap: () {
                                AppRouter.push(
                                  ConfirmAddressScreen(
                                    selectedLatLng: widget.addressLocation,
                                    address: widget.confirmedAddress,
                                  ),
                                );
                              },
                            ),
                            // 8.pw,
                            // CustomButton(
                            //   height: 50,
                            //   width: 110,
                            //   backgroundColor: AppColors.primaryWhite,
                            //   text: 'Details',
                            //   textColor: AppColors.logoColor,
                            //   onTap: () {
                            //     AppRouter.push(const DriverProfile());
                            //   },
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      
    );
  }
}
