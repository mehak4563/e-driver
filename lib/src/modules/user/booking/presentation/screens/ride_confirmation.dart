import 'package:edriver_updated/src/components/custom_containor.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/components/prompts.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/get_driver_list_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/presentation/widget/booking_option.dart';
import 'package:edriver_updated/src/modules/user/booking/presentation/widget/cost_calculation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../../components/bottom_rounded_header.dart';
import '../../../map/presentation/screens/save_address.dart';
import '../controller/booking_provider.dart';
import 'driver_list_screen.dart';

class BookingScreen extends ConsumerStatefulWidget {
  final String address;
  final double? initialLatitude;
  final double? initialLongitude;
  final int packageId;

  const BookingScreen({
    Key? key,
    required this.address,
    this.initialLatitude,
    this.initialLongitude,
    this.packageId = 0,
  }) : super(key: key);

  @override
  ConsumerState<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends ConsumerState<BookingScreen> {
  late String address;
  double? latitude;
  double? longitude;

  @override
  void initState() {
    super.initState();
    address = widget.address;
    latitude = widget.initialLatitude;
    longitude = widget.initialLongitude;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(bookingProvider).setAddress(address,
          lat: latitude, lng: longitude, locationId: widget.packageId);
      ref.read(bookingProvider).getSinglePackage(widget.packageId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bookingNotifier = ref.watch(bookingProvider);

    void handleConfirmBooking() {
      if (address.isEmpty) {
        Prompts.showSnackBar(
            'Please confirm your address before finding a user..',
            color: AppColors.appColor);
      } else if (latitude == null || longitude == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Location coordinates are missing.'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.subtitle,
          ),
        );
      } else if (bookingNotifier.selectedValue == null ||
          bookingNotifier.selectedValue! <= 0) {
        Prompts.showSnackBar('Please select a value before finding a user.');
      } else {
        final entity = GetDriverListEntity(
          calculationCriteria: bookingNotifier
                  .getSinglePackagesData?.data?.calculationCriteria ??
              'Hours',
        );

        bookingNotifier.getDriverList(entity).then((_) {
          if (bookingNotifier.getDriverListData != null) {
            LatLng addressLocation = LatLng(latitude!, longitude!);
            AppRouter.push(DriverScreen(
                confirmedAddress: address, addressLocation: addressLocation));
          }
        });
      }
    }

    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(
            value: 'Confirm Ride',
          ),
          Expanded(
            child: Padding(
              padding: AppInsets.all(all: 16.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (bookingNotifier.selectedOption != null &&
                        bookingNotifier.selectedOption!.isNotEmpty)
                      const BookingOptionContainer(),
                    20.ph,
                    _buildAddressContainer(
                      context,
                    ),
                    20.ph,
                    const CostCalculation(),
                    30.ph,
                    PrimaryButton(
                      loader:
                          bookingNotifier.hasLoader(ApiRoutes.getDriverList),
                      onTap: handleConfirmBooking,
                      text: 'Find a Driver',
                      enabled: bookingNotifier.selectedValue != null &&
                          bookingNotifier.selectedValue! > 0,
                    ),
                    10.ph,
                    // Manual test button to add job request
                    // PrimaryButton(
                    //   onTap: _addJobRequestManually,
                    //   text: 'Add Job Request (Test)',
                    //   backgroundColor: AppColors.secondaryPurpleLight1,
                    // ),
                    const SizedBox(height: kBottomNavigationBarHeight),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressContainer(BuildContext context) {
    return CustomContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Confirm Address',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(
            address,
            style: TextStyle(color: AppColors.primaryDGrey),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: InkWell(
              onTap: () async {
                final result = await Navigator.push<Map<String, dynamic>>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SavedAddressesScreen(
                      isSelectingForBooking: true,
                    ),
                  ),
                );

                if (result != null && mounted) {
                  setState(() {
                    address = (result['address'] as String?) ?? '';
                    latitude = result['latitude'] as double?;
                    longitude = result['longitude'] as double?;
                  });
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    ref.read(bookingProvider).setAddress(
                          address,
                          lat: latitude,
                          lng: longitude,
                          locationId: result['locationId'] as int?,
                        );
                  });
                }
              },
              // child: Chip(
              //   padding: const EdgeInsets.symmetric(horizontal: 8),
              //   label: const Text(
              //     "Select Address",
              //     style: TextStyle(color: Colors.white),
              //   ),
              //   backgroundColor: AppColors.logoColor,
              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(20),
              //   ),
              // ),
              child: const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}
