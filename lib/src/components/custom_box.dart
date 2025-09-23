

import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomBox extends StatelessWidget {
  final VoidCallback? onTap;
  final String? title;
  final String? image;

  const CustomBox({
    Key? key,
    this.onTap,
    this.title,
    this.image,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 300,
        padding: AppInsets.all(all: 20),
        decoration: BoxDecoration(
          color: AppColors.ambulances,
         border: Border.all(color: Colors.blue),

          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(
              image ?? AppAssets.grandDeal,  // Ensure this points to a valid image path
              width: 200.w,
              height: 200.h,
              errorBuilder: (context, error, stackTrace) {
                // This will show a placeholder in case of error
                return const Icon(Icons.error);
              },
            ),
            const SizedBox(height: 10),
            CustomText(
              title ?? "",
              alignment: Alignment.center,
              textStyle: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
