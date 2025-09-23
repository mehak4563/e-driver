import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:flutter/material.dart';
import '../../../../../components/custom_text.dart';
import '../widget/rating_bar.dart';

class RatePerformance extends StatelessWidget {
  const RatePerformance({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const CustomText(
          "Rate the Performance",
          textStyle: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.title,
          ),
        ),
        20.ph,
         const RatingBarDriver(
          rating: 4,
        ),
      ],
    );
  }
}
