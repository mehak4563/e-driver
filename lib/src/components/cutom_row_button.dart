
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CostRowButton extends StatelessWidget {
  final String? title;
  final String? value;
  final String? heading;


  const CostRowButton({
    Key? key,
    this.heading,
     this.title,
     this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          heading??'',
          textStyle: TextStyle(
            fontSize: AppSize.middleSize * 0.9,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryBlack,
          ),
        ),
        CustomText(
          title??'',
          textStyle: TextStyle(
            fontSize: 12.sp,
            color: AppColors.primaryDGrey,
          ),
        ),
        CustomText(
          value??'',
          textStyle: TextStyle(
            fontSize: 12.sp,
            color: AppColors.primaryDGrey,
          ),
        ),
      ],
    );
  }
}
