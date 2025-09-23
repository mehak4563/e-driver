
import 'package:edriver_updated/src/core/theme/app_textstyles.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_back_button.dart';
import 'custom_text.dart';

class ScreenHeader extends StatelessWidget {
  final bool? showLogo;
  final String? value;



  const ScreenHeader({super.key, this.showLogo,this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: kToolbarHeight.h * 2.5,
      width: AppSize.maxWidth,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF03A9C2),Color(0xFF003744),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              value??"Plan My Trip",
              alignment: Alignment.centerLeft,
              textStyle: AppTextStyles.headWhiteBoldTextStyle,


            ),
          ],
        ),
      ),
    );
    
  }
  
}

  @override
  Size get preferredSize => Size.fromHeight(50.h);


class ScreenHeaderWithButton extends StatelessWidget {
  final String? value;
  final VoidCallback? onTap;

  const ScreenHeaderWithButton({super.key, this.onTap, this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: kToolbarHeight.h * 2.3,
      width: AppSize.maxWidth,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF03A9C2),Color(0xFF003744),
            ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 24.sp),
              child:  const CustomBackButton(),

            ),
            CustomText(
              value??"Plan My Trip",
              alignment: Alignment.centerLeft,
              textStyle: AppTextStyles.headWhiteBoldTextStyle,


            ),
            20.pw,
          ],
        ),
      ),
    );
  }
}
