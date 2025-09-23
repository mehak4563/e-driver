import 'dart:io';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/provider/profile_provider.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/widgets/custom_circular_avator.dart';
import 'package:edriver_updated/src/modules/user/profile/presentation/widgets/network_snap.dart';
import 'package:flutter/cupertino.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProfilePicture extends StatelessWidget {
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

  const ProfilePicture({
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
        var profile = ref.watch(profileProvider);
        appPrint('Profile Image $profileImage');
        final profileData = profile.profileData?.data;

        return Stack(
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: AppInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [12.ph],
                ),
              ),
            ),
            Padding(
              padding: AppInsets.only(left: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Profile Picture
                  SizedBox(
                    height: 135.h,
                    width: 135.h,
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
                                        imageUrl: profileImage!,
                                        width: 135.h,
                                        height: 135.h,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    _buildCameraOverlay(),
                                  ],
                                ),
                              )
                            : _buildDefaultAvatar(profile.imageChanger)),
                  ),

                  16.pw,

                  // Text Info
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        profileData?.profile?.name ?? 'Name not found',
                        style: TextStyle(
                          fontSize: 25.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBlack,
                        ),
                      ),
                      4.ph,
                      Text(
                        profileData?.profile?.phone ?? 'Phone not found',
                        style: TextStyle(
                          fontSize: 20.sp,
                          color: AppColors.primaryBlack,
                        ),
                      ),
                      // 4.ph,
                      // Text(
                      //   profileData?.email ?? 'Email not found',
                      //   style: TextStyle(
                      //     fontSize: 14.sp,
                      //     color: AppColors.primaryBlack,
                      //   ),
                      // ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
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
}
