import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class InfoCard extends StatelessWidget {
  final String? title, unit, value;
  final String? image;
  final Color? color;
  final VoidCallback? onTap;

  const InfoCard({
    super.key,
    this.color,
    this.title,
    this.unit,
    this.value,
    this.image,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: AppSize.isMobile
              ? AppSize.screenWidth / 5.1
              : AppSize.screenWidth / 3.2,
          minWidth: AppSize.screenWidth / 8,
          maxHeight: AppSize.screenHeight / 5,
          minHeight: AppSize.screenHeight / 8,
        ),
        padding: EdgeInsets.all(AppSize.isMobile ? 12.sp : 8.sp),
        decoration: BoxDecoration(
          color: color ?? AppColors.peachBg,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              offset: const Offset(0, 4),
              blurRadius: 6,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomText(
              title ?? "Total Sales",
              textStyle: TextStyle(
                fontSize: AppSize.middleSize - 2,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            CustomText(
              value ?? "Total Sales",
              textStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.subtitle),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            Image.asset(
              image ?? AppAssets.driver,
              height: (AppSize.screenHeight / 7) / 2.8,
              fit: BoxFit.contain,
            ),
            //const Spacer(),
            // CustomText(
            //   title ?? "Total Sales",
            //   textStyle: TextStyle(
            //     fontSize: AppSize.middleSize - 2,
            //     fontWeight: FontWeight.bold,
            //   ),
            //   maxLines: 1,
            //   overflow: TextOverflow.ellipsis,
            // ),
          ],
        ),
      ),
    );
  }
}
