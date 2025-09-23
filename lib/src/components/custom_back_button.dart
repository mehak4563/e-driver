import 'dart:core';

import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';


class CustomBackButton extends StatelessWidget {
  const CustomBackButton({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: AppRouter.back,
      child: Container(
        width: AppSize.buttonHeight,
        height: AppSize.buttonHeight,
        decoration: BoxDecoration(
          color: AppColors.primaryWhite,
          boxShadow: [
            BoxShadow(
              color: AppColors.subtitle.withOpacity(0.3),
              offset: const Offset(5.0, 5.0),
              blurRadius: 10.0,
              spreadRadius: 2.0,
            ),
          ],
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: AppColors.title,
          size: AppSize.iconSize,
        ),
      ),
    );
  }
}

class PlainBackButton extends StatelessWidget {
  const PlainBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: AppRouter.back,
      icon: Icon(
        Icons.arrow_back_ios_new_rounded,
        color: AppColors.title,
        size: AppSize.iconSize,
      ),
    );
  }
}
