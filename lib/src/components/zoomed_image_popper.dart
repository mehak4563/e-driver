

import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
popImageDialog(String img) {
  showGeneralDialog<String>(
    context: AppRouter.navKey.currentState!.context,
    barrierColor: AppColors.primaryGreen.withOpacity(0.6),
    pageBuilder: (
        BuildContext context,
        Animation<double> animation,
        Animation<double> secondaryAnimation,
        ) {
      return QrDialog(img: img);
    },
  );
}

class QrDialog extends StatelessWidget {
  final String img;
  const QrDialog({super.key, required this.img});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryGreen.withOpacity(0.5),
      body: Stack(
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              // child: Image.asset(
              //   AppAssets.appIcon,
              //   height: 100,
              //   fit: BoxFit.fitWidth,
              // ),

            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () {
                  AppRouter.back();
                },
                child: Container(
                  width: 35.w,
                  height: 35.h,
                  alignment: Alignment.center,
                  margin: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
