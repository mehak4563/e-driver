

import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RatingBarDriver extends StatelessWidget {
  final int rating;
  final int maxRating = 5;

  const RatingBarDriver({Key? key, required this.rating}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxRating, (index) {
        return Container(
          margin: AppInsets.symmetric(horizontal: 4, vertical: 35.h),
          width: 45,
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.appColor2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Icon(
              index < rating ? Icons.star : Icons.star_border,
              color: index < rating ? AppColors.appColor2 : Colors.grey,
              size: 24,
            ),
          ),
        );
      }),
    );
  }
}
