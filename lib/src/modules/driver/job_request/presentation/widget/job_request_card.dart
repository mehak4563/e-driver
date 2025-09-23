
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/screens/accept_location.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../components/custom_text.dart';

class JobRequestCard extends StatelessWidget {
  final String price;
  final String pickupLocation;
  final String dropOffLocation;
  final String message;

  const JobRequestCard({
    Key? key,
    required this.price,
    required this.pickupLocation,
    required this.dropOffLocation,
    required this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showConfirmationDialog(context),
      child: Container(
        padding: AppInsets.all(all: 8),
        margin: AppInsets.symmetric(vertical: 4, horizontal: 2.5),
        decoration: BoxDecoration(
          color: Colors.white,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  'Job Request',
                  textStyle: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                CustomText(
                  price,
                  textStyle: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.appColor2,
                  ),
                ),
              ],
            ),
            8.ph,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.location_on, color: Colors.blue),
                SizedBox(width: 8.w),
                Expanded(
                  child: CustomText(
                    'Pickup: $pickupLocation',
                    textStyle: TextStyle(
                        fontSize: 14.sp, color: AppColors.primaryBlack),
                  ),
                ),
              ],
            ),
            8.ph,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.location_on, color: AppColors.appColor),
                SizedBox(width: 8.w),
                Expanded(
                  child: CustomText(
                    'Drop-off: $dropOffLocation',
                    textStyle: TextStyle(
                        fontSize: 14.sp, color: AppColors.primaryBlack),
                  ),
                ),
              ],
            ),
            8.ph,
            CustomText(
              'Message: $message',
              textStyle: TextStyle(fontSize: 14.sp, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmationDialog(BuildContext context) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: CustomText(
            "Confirm",
            alignment: Alignment.topLeft,
            textStyle: TextStyle(
              fontSize: AppSize.headSize,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlack,
            ),
          ),
          content: const Text(
              'Are you sure you want to accept or decline this job request?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Decline',
                  style: TextStyle(color: AppColors.errorColor)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AcceptLocationScreen(
                      pickupLocation: pickupLocation,
                      dropOffLocation: dropOffLocation,
                      price: price,
                    ),
                  ),
                );
              },
              child: const Text('Accept',
                  style: TextStyle(color: AppColors.appColor2)),
            ),
          ],
        );
      },
    );
  }
}
