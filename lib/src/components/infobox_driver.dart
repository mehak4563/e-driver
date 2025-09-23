
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class InfoCardDriver extends StatelessWidget {
  final String? title, unit, value;
  final Color? color;
  final VoidCallback? onTap;
  final String? image;


  const InfoCardDriver({
    super.key,
    this.color,
    this.image,
    this.title,
    this.unit,
    this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: AppSize.isMobile
              ? AppSize.screenWidth / 5
              : AppSize.screenWidth / 3.2,
          minWidth: AppSize.screenWidth / 7,
          maxHeight: AppSize.screenHeight / 5,
          minHeight: AppSize.screenHeight / 7,
        ),
        padding: EdgeInsets.all(AppSize.isMobile ? 16.sp : 8.sp),
        decoration: BoxDecoration(
          // gradient: LinearGradient(
          //   colors: [color ?? const Color(0xFF03A9C2),Color(0xFF003744)],
          //   begin: Alignment.topCenter,
          //   end: Alignment.bottomCenter,
          // ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: [
                CustomText(
                  value ?? "12400",
                  textStyle: TextStyle(
                    fontSize: AppSize.middleSize - 2,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryWhite,
                  ),
                ),
              ],
            ),
            Image.asset(
              image ?? AppAssets.driver,
              height: (AppSize.screenHeight / 7) / 1.75,
              fit: BoxFit.contain,
            ),
            CustomText(
              title ?? "Total Sales",
              alignment: Alignment.bottomRight,
              textStyle: TextStyle(
                fontSize: AppSize.middleSize - 2,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
