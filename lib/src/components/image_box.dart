import 'dart:io';

import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/modules/driver/authentication/presentation/controller/registration_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ImageBox extends StatelessWidget {
  final VoidCallback? onTap;
  final IconData? icon;
  final File? pickedFile;
  final String text;
  final String? profileImage;

  const ImageBox({
    super.key,
    this.onTap,
    this.icon,
    this.pickedFile,
    required this.text,
    this.profileImage,
  });

  @override
  Widget build(BuildContext context) {
    return HookConsumer(
      builder: (context, ref, child) {
        var image = ref.watch(driverRegistrationProvider);
        appPrint('Profile Image $profileImage');

        return InkWell(
          onTap: onTap,
          child: Container(
            width: AppSize.maxWidth,
            height: 200.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.appColor2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Modified image display logic to match ProfileAppbar
                _buildImageContent(context, image),
                SizedBox(height: 10.h),
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.subtitle,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildImageContent(BuildContext context, dynamic imageProvider) {
    if (pickedFile != null) {
      return Image.file(
        pickedFile!,
        height: 140.h,
        fit: BoxFit.cover,
      );
    } else if (profileImage != null && profileImage!.isNotEmpty) {
      return SizedBox(
        height: 140.h,
        child: Image.network(
          "https://edriver_updated.cybersecure11.com/${profileImage!}",
          height: 140.h,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildDefaultIcon(),
        ),
      );
    }
    return _buildDefaultIcon();
  }

  Widget _buildDefaultIcon() {
    return Icon(
      icon ?? Icons.image,
      size: 90.sp,
      color: AppColors.appColor2,
    );
  }
}
