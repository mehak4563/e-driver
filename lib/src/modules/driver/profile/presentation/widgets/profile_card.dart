import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfoCardProfile extends StatelessWidget {
  final String? title, unit, value;
  final IconData? icon;
  final Color? color;
  final VoidCallback? onTap;
  final bool showArrowDropDown;

  const InfoCardProfile({
    super.key,
    this.color,
    this.showArrowDropDown = true,
    this.title,
    this.unit,
    this.value,
    this.icon,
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
          minWidth: AppSize.screenWidth / 6,
          maxHeight: AppSize.screenHeight / 6,
          minHeight: AppSize.screenHeight / 6,
        ),
        padding: EdgeInsets.all(AppSize.isMobile ? 12.sp : 8.sp),
        decoration: BoxDecoration(
          color: color ?? AppColors.peachBg,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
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
            if (showArrowDropDown)
              Icon(
                Icons.arrow_drop_down, // Use default if null
                size: 32.sp,
                color: AppColors.primaryBlack,
              ),
            CustomText(
              title ?? "Title",
              textStyle: TextStyle(
                fontSize: AppSize.middleSize - 2,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            CustomText(
              value ?? "Update Your Details",
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.subtitle,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Icon(
              icon ?? Icons.dashboard, // Use default if null
              size: 32.sp,
              color: AppColors.primaryBlack,
            ),
          ],
        ),
      ),
    );
  }
}
