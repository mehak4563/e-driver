
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../components/custom_text.dart';
import '../../../../../components/details_box.dart';
import '../../../../../components/info_box.dart';
import '../../../../../components/zoomed_image_popper.dart';
class DriverProfile extends StatelessWidget {
  const DriverProfile({super.key});

  @override
  Widget build(context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.sp),
        child: SafeArea(
          bottom: false,
          child: Consumer(
            builder: (context, ref, child) {

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const BackButton(),
                        CustomText(
                          "My Profile",
                          textStyle: TextStyle(
                            fontSize: AppSize.headSize,
                            fontWeight: FontWeight.w700,
                            color: AppColors.title,
                          ),
                        ),
                        // const Spacer(),
                        // IconButton(
                        //   onPressed: () {
                        //     //AppRouter.push(const UpdateDoctorDetails());
                        //   },
                        //   icon: const Icon(Icons.edit_outlined),
                        // ),
                      ],
                    ),
                    const Divider(),
                    10.ph,
                    Align(
                      alignment: Alignment.center,
                      child: InkWell(
                        onTap: () {
                          popImageDialog(AppAssets.driverProfile);
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.asset(
                            AppAssets.driverProfile,
                            height: 100,
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                      ),
                    ),
                    CustomText(
                      "Driver Name",
                      alignment: Alignment.center,
                      textStyle: TextStyle(
                        fontSize: AppSize.headSize,
                        fontWeight: FontWeight.bold,
                        color: AppColors.title,
                      ),
                    ),
                    20.ph,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const InfoBox(
                              heading: 'Driving License',
                              title: "DLFA10101010101",
                            ),
                            20.ph,
                            const InfoBox(
                              heading: 'Maximum Rides',
                              title: "10",
                            ),
                          ],
                        ),
                        // 20.pw,
                        const VerticalDivider(),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const InfoBox(
                              heading: 'License Validity',
                              title: "23 Aug 2029",
                            ),
                            20.ph,
                            const InfoBox(
                              heading: '4.4 / 5',
                              title: "Rating",
                            ),
                          ],
                        ),
                      ],
                    ),
                    10.ph,
                    const Divider(),
                    10.ph,
                    const DetailsBox(
                      title: 'Email',
                      value: 'user@icloud.com',
                    ),
                    10.ph,
                    const DetailsBox(
                      title: 'Phone',
                      value: '+923361222933',
                    ),
                    // const DetailsBox(
                    //   title: 'Address',
                    //   value:
                    //   'Engitech Services (Pvt.) Ltd., opp. Askari -4, Karachi, Pakistan',
                    // ),
                    10.ph,
                    const DetailsBox(
                      title: 'Experience',
                      value: 'Experienced user with 10 years.',
                    ),
                    // 20.ph,
                    // PrimaryButton(
                    //   onTap: () {
                    //     AppRouter.push(const ChangePassword());
                    //   },
                    //   text: "Change Password",
                    // ),

                    kBottomNavigationBarHeight.ph,
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

