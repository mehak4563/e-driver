import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/theme/app_textstyles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class SelectableTile extends StatelessWidget {
  final String? title;
  final bool? selected;
  final bool? isGray;
  final Widget? suffix;
  final VoidCallback? onTap;
  final bool showIcon;

  const SelectableTile({
    super.key,
    this.onTap,
    this.title,
    this.selected = true,
    this.isGray = false,
    this.showIcon = true,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    Color getBackgroundColor() {
      if (isGray ?? false) {
        return AppColors.appColor3;
      }
      return (selected ?? false) ? AppColors.appColor : AppColors.primaryWhite;
    }

    Color getTextColor() {
      if (isGray ?? false) {
        return AppColors.primaryWhite;
      }
      return (selected ?? false)
          ? AppColors.primaryWhite
          : AppColors.primaryBlack;
    }

    Color getBorderColor() {
      if (isGray ?? false) {
        return AppColors.appColor2;
      }
      return (selected ?? false) ? AppColors.primaryWhite : AppColors.appColor2;
    }

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.sp),
        decoration: BoxDecoration(
          color: getBackgroundColor(),
          border: Border.all(color: getBorderColor()),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            if (showIcon) SizedBox(width: 10.sp),
            Expanded(
              child: CustomText(
                title ?? "Instructor Details",
                alignment: Alignment.centerLeft,
                textStyle: AppTextStyles.middleBlackBoldTextStyle.copyWith(
                  color: getTextColor(),
                ),
              ),
            ),
            if ((selected ?? false) && !(isGray ?? false)) const Spacer(),
            if ((selected ?? false) && !(isGray ?? false))
              Icon(
                CupertinoIcons.check_mark,
                color: getTextColor(),
              ),
            suffix ?? const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
