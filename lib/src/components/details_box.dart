


import 'package:edriver_updated/src/core/theme/app_textstyles.dart';
import 'package:edriver_updated/src/core/utils/app_helpers.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsBox extends StatelessWidget {
  final String title, value;
  final Color? color;

  const DetailsBox({
    super.key,
    this.color,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        AppHelpers.copyToClipboard(value);
      },
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.simpleBlackTextStyle(
                textSize: AppSize.textSize,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              value,
              style: AppTextStyles.simpleBlackTextStyle(
                textSize: AppSize.textSize,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
