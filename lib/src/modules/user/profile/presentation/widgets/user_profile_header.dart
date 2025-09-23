import 'dart:io';

import 'package:edriver_updated/src/components/custom_back_button.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/widgets/custom_circular_avator.dart';
import 'package:edriver_updated/src/modules/user/profile/presentation/provider/profile_provider.dart';
import 'package:edriver_updated/src/modules/user/profile/presentation/widgets/network_snap.dart';
import 'package:flutter/cupertino.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProfileAppbar extends StatelessWidget {
  final bool? showLogo;
  final String? value;
  final String? title;
  final double? secondTextXOffset;
  final double? secondTextYOffset;
  final double? searchXOffset;
  final double? searchYOffset;
  final bool showSearchField;
  final String? secondTitle;
  final TextStyle? style1;
  final String? profileImage;

  const ProfileAppbar({
    super.key,
    this.showLogo,
    this.value,
    this.title,
    this.searchYOffset,
    this.style1,
    this.searchXOffset,
    this.secondTextXOffset,
    this.secondTextYOffset,
    this.showSearchField = false,
    this.secondTitle,
    this.profileImage,
  });

  @override
  Widget build(BuildContext context) {
    return HookConsumer(
      builder: (context, ref, child) {
        var profile = ref.watch(userProfileProvider);
        appPrint('Profile Image $profileImage');
        return Stack(
          children: [
            Container(
              height: 180.h,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF03A9C2),
                    Color(0xFF003744),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: AppInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const CustomBackButton(),
                    // 12.ph,
                    Text(
                      'Your Profile',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.primaryWhite,
                            fontWeight: FontWeight.w700,
                            fontSize: 16.sp,
                          ),
                    ),
                    32.ph,
                  ],
                ),
              ),
            ),
            Padding(
              padding: AppInsets.only(top: 120.h),
              child: Align(
                alignment: Alignment.center,
                child: SizedBox.square(
                  dimension: 135.h,
                  child: profile.image != null
                      ? GestureDetector(
                          onTap: profile.imageChanger,
                          child: Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(4.28.r),
                                  topRight: Radius.circular(64.22.r),
                                  bottomLeft: Radius.circular(64.22.r),
                                  bottomRight: Radius.circular(64.22.r),
                                ),
                                child: Image.file(
                                  File(profile.image!.path),
                                  width: 135.h,
                                  height: 135.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              _buildCameraOverlay(),
                            ],
                          ),
                        )
                      : (profileImage != null && profileImage!.isNotEmpty
                          ? GestureDetector(
                              onTap: profile.imageChanger,
                              child: Stack(
                                alignment: Alignment.bottomCenter,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(4.28.r),
                                      topRight: Radius.circular(64.22.r),
                                      bottomLeft: Radius.circular(64.22.r),
                                      bottomRight: Radius.circular(64.22.r),
                                    ),
                                    child: NetworkSnap(
                                      imageUrl: profileImage ??
                                          "https://edriver.cybersecure11.com/${profileImage!}",
                                      width: 135.h,
                                      height: 135.h,
                                      fit: BoxFit.cover,
                                      // errorBuilder:
                                      //     (context, error, stackTrace) =>
                                      //         _buildDefaultAvatar(
                                      //             profile.imageChanger),
                                    ),
                                  ),
                                  _buildCameraOverlay(),
                                ],
                              ),
                            )
                          : _buildDefaultAvatar(profile.imageChanger)),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

Widget _buildCameraOverlay() {
  return Container(
    height: 50.h,
    width: 128.w,
    decoration: BoxDecoration(
      color: AppColors.primaryBlack.withOpacity(0.5),
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(65.w),
        bottomRight: Radius.circular(65.w),
      ),
    ),
    child: Icon(
      CupertinoIcons.camera_fill,
      color: AppColors.primaryWhite,
      size: 18.sp,
    ),
  );
}

Widget _buildDefaultAvatar(VoidCallback onTap) {
  return CustomCircularAvatar(
    height: 50.h,
    width: 50.h,
    onTap: onTap,
    iconPath: 'asset/images/camera_icon.svg',
  );
}
