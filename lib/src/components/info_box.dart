

import 'package:edriver_updated/src/core/theme/app_textstyles.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';

class InfoBox extends StatelessWidget {
  final String? heading, title;

  const InfoBox({
    super.key,
    this.title,
    this.heading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // icon?? const SizedBox.shrink(),
        // (icon == null && image != null) ? CachedNetworkImage(
        //   imageUrl: image ?? "http://sub.dev.healthsolutions.com.pk/public/Speciality/radiology-selected.png",
        //   height: 30.sp,
        // ) : const SizedBox.shrink(),
        FittedBox(
          child: Text(
            heading ?? "",
            maxLines: 1,
            style: AppTextStyles.middleBlackTextStyle.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        6.ph,
        Text(
          title ?? "",
          style: AppTextStyles.simpleBlackTextStyle(
            textSize: AppSize.textSize,
          ),
        ),
      ],
    );
  }
}
