

import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomCircularAvatar extends StatelessWidget {
  final Object iconPath;
  final double? height;
  final double? width;
  final VoidCallback? onTap;
  const CustomCircularAvatar(
      {super.key, required this.iconPath, this.height, this.width, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: width ?? 135.w,
      // height: height ?? 120.h,
      decoration: BoxDecoration(
        color: AppColors.primaryWhite,
        border: Border.all(color: Colors.white, width: 3),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(4.28.r),
          topRight: Radius.circular(64.22.r),
          bottomLeft: Radius.circular(64.22.r),
          bottomRight: Radius.circular(64.22.r),
        ),
      ),
      child: Center(
        child: GestureDetector(
          onTap: onTap,
          child: SvgPicture.asset(
            iconPath.toString(),
            height: height ?? 64.h,
            width: width ?? 64.w,
          ),
        ),
      ),
    );
  }
}
