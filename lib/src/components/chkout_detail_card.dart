import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CheckOutInfoCard extends StatelessWidget {
  final String? title, unit, value;
  final String? image;
  final Color? color;
  final VoidCallback? onTap;

  const CheckOutInfoCard({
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
        // constraints: BoxConstraints(
        //   maxWidth: AppSize.isMobile
        //       ? AppSize.screenWidth / 5
        //       : AppSize.screenWidth / 3.2,
        //   minWidth: AppSize.screenWidth / 6,
        //
        //   maxHeight: AppSize.screenHeight / 6,
        //   minHeight: AppSize.screenHeight / 7,
        // ),
        padding: EdgeInsets.all(AppSize.isMobile ? 12.sp : 8.sp),
        decoration: BoxDecoration(
          color: color ?? AppColors.peachBg,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              blurRadius: 4.r,
              spreadRadius: 2.r,
              color: AppColors.borderGrey,
              offset: const Offset(2, 2),
            )
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  title ?? "Total Sales",
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  // maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                4.ph,
                SizedBox(
                  width: 210.w,
                  child: CustomText(
                    value ?? "Fair pricing",
                    textStyle: TextStyle(
                        fontSize: 14,
                        //  fontWeight: FontWeight.bold,
                        color: AppColors.primaryDGrey),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            10.pw,
            Image.asset(
              image ?? AppAssets.driver,
              height: (AppSize.screenHeight / 7) / 1.5,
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
