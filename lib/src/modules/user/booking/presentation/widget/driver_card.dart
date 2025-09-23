import 'package:edriver_updated/src/components/custom_button.dart';
import 'package:edriver_updated/src/components/custom_containor.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/modules/user/home/domain/entities/driver_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../components/custom_text.dart';
import '../screens/checkout.dart';
import '../screens/driver_profile_screen.dart';

class DriverCard extends StatelessWidget {
  final Driver driver;
  final LatLng? addressLocation;
  final String? confirmedAddress;

  const DriverCard({
    Key? key,
    required this.driver,
    this.addressLocation,
    this.confirmedAddress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppInsets.all(all: 8.0),
      child: CustomContainer(
        child: ListTile(
          contentPadding: AppInsets.all(all: 8.0),
          title: CustomText(driver.name ?? '',textStyle: const TextStyle(fontWeight: FontWeight.bold),),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                const  Text('Rating: '),

                  RatingBarIndicator(
                    rating: driver.rating ?? 0,
                    itemBuilder: (context, index) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    itemCount: 5,
                    itemSize: 20.0,
                    direction: Axis.horizontal,
                  ),
                  3.pw,
                  Flexible(
                    child: CustomText(
                      '${driver.rating ?? 0}',
                      textStyle: TextStyle(
                        fontSize: 14.0,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ],
              ),
              CustomText('Bio: ${driver.bio}'),
              CustomText('Price: ${driver.price}'),
              CustomText('Maximum Rides: ${driver.maximumRides}'),
              const Divider(),
4.ph,              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomButton(
                    height: 50,
                    width: 100,
                    backgroundColor: AppColors.appColor,
                    text: 'Book',
                    onTap: () {
                      AppRouter.push(
                        ConfirmAddressScreen(
                          selectedLatLng: addressLocation ?? const LatLng(0.0, 0.0),
                          address: confirmedAddress ?? 'Unknown Address',
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),
                  CustomButton(
                    height: 50,
                    width: 110,
                    backgroundColor: AppColors.primaryWhite,
                    text: 'Details',
                    textColor: AppColors.logoColor,
                    onTap: () {
                      AppRouter.push(const DriverProfile());
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
