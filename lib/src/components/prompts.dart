import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Prompts {
  static Future<void> noInternetDialog() async {
    ScaffoldMessenger.of(AppRouter.navKey.currentContext!).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        // backgroundColor: pinchToastColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        content: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Text(
            "No Internet Connection",
            style: TextStyle(
              color: Colors.white,
              fontSize: 12.sp,
            ),
          ),
        ),
        action: SnackBarAction(
          label: 'Close',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(AppRouter.navKey.currentContext!)
                .hideCurrentSnackBar();
          },
        ),
        duration: const Duration(seconds: 5),
      ),
    );
  }

  static void showMaterialBanner(String message,
      {Duration? duration, Color? color}) {
    final context = AppRouter.context;

    // Clear any existing MaterialBanner
    ScaffoldMessenger.of(context).clearMaterialBanners();

    // Show the MaterialBanner
    ScaffoldMessenger.of(context).showMaterialBanner(
      MaterialBanner(
        content: Text(
          message,
           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white,
            ),
        ),
        backgroundColor: color ?? Colors.black54,
        actions: [
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
            },
            child: Text(
              'Dismiss',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white,
            ),
            ),
          ),
        ],
        onVisible: () {
          Future.delayed(const Duration(seconds: 5), () {
            ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
          });
        },
        elevation: 6,
        padding: const EdgeInsets.only(top: 0, left: 8),
        margin: const EdgeInsets.all(8),
      ),
    );
  }

  static void showSnackBar(String message, {Duration? duration, Color? color}) {
    ScaffoldMessenger.of(AppRouter.context).clearSnackBars();
    ScaffoldMessenger.of(AppRouter.navKey.currentContext!).showSnackBar(
      SnackBar(
        backgroundColor: color ?? AppColors.logoColor,
        behavior: SnackBarBehavior.floating,
        // backgroundColor: pinchToastColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        content: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Text(
            message.contains('Exception:')
                ? message.replaceAll('Exception: ', '')
                : message,
            style: TextStyle(
              color: AppColors.primaryWhite,
              fontSize: 12.sp,
            ),
          ),
        ),
        action: SnackBarAction(
          label: 'Close',
          textColor: AppColors.primaryWhite,
          onPressed: () {
            ScaffoldMessenger.of(AppRouter.navKey.currentContext!)
                .hideCurrentSnackBar();
          },
        ),
        duration: duration ?? const Duration(seconds: 5),
      ),
    );
  }

  static void popMessenger(String message,
      {Duration? duration, bool? isSuccess}) {
    ScaffoldMessenger.of(AppRouter.navKey.currentContext!).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.logoColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(13),
        ),
        showCloseIcon: true,
        content: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            mainAxisSize: MainAxisSize.min, // Prevent overflow
            children: [
              Container(
                width: 30.w,
                height: 30.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.background,
                  border: Border.all(
                    color: AppColors.borderGrey,
                  ),
                ),
                child: Icon(
                  isSuccess == true
                      ? CupertinoIcons.check_mark
                      : CupertinoIcons.exclamationmark,
                  size: 18.sp,
                ),
              ),
              10.pw,
              Expanded(
                // Take the remaining width
                child: Text(
                  message.contains('Exception:')
                      ? message.replaceAll('Exception: ', '')
                      : message,
                  style: TextStyle(color: AppColors.textColor, fontSize: 14.sp),
                  maxLines: 2, // Limit lines
                  overflow: TextOverflow.ellipsis, // Handle overflow
                ),
              ),
            ],
          ),
        ),
        duration: duration ?? const Duration(seconds: 5),
        width: 0.9.sw, // Use 90% of the screen width
        padding: EdgeInsets.symmetric(
            horizontal: 10.w, vertical: 5.h), // Responsive padding
      ),
    );
  }

  static void showPermissionSnackBar(String message, VoidCallback onTap) {
    ScaffoldMessenger.of(AppRouter.navKey.currentContext!).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        // backgroundColor: pinchToastColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        content: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Text(
            message,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12.sp,
            ),
          ),
        ),
        action: SnackBarAction(
          label: 'GO',
          textColor: Colors.white,
          onPressed: () {
            onTap();
            ScaffoldMessenger.of(AppRouter.context).hideCurrentSnackBar();
          },
        ),
        duration: const Duration(seconds: 6),
      ),
    );
  }

  static showLogoutAlert(
    context, {
    required String title,
    VoidCallback? onLogout,
    content,
  }) {
    return showCupertinoDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => CupertinoAlertDialog(
        title: Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Text(
            title,
            // style: AppTextTheme.titleMediumBlue16?.copyWith(
            //   color: colorScheme.blueGray900,
            //   fontWeight: FontWeight.w500,
            // ),
          ),
        ),
        content: Text(
          content,
          // style: AppTextTheme.titleMediumBlack14?.copyWith(
          //   fontWeight: FontWeight.w400,
          // ),
        ),
        actions: <Widget>[
          CupertinoDialogAction(
            child: const Text(
              "Cancel",
              // style: AppTextTheme.titleMediumBlack16?.copyWith(
              //   fontSize: 17.sp,
              //   fontWeight: FontWeight.w500,
              // ),
            ),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          CupertinoDialogAction(
            child: const Text(
              "Logout",
              // style: AppTextTheme.titleMediumBlack16?.copyWith(
              //   color: colorScheme.redA700,
              //   fontSize: 17.sp,
              //   fontWeight: FontWeight.w500,
              // ),
            ),
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
  }

  static showDeleteAccountAlert(
    context, {
    required String title,
    required TextEditingController controller,
    VoidCallback? onSubmit,
    onTapSuffix,
    required bool isObscure,
    content,
  }) {
    return showCupertinoDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => CupertinoAlertDialog(
        title: Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Text(
            title,
            // style: AppTextTheme.titleMediumBlue16?.copyWith(
            //   color: colorScheme.blueGray900,
            //   fontWeight: FontWeight.w500,
            // ),
          ),
        ),
        content: Column(
          children: [
            Text(
              content,
              // style: AppTextTheme.titleMediumBlack14?.copyWith(
              //   fontWeight: FontWeight.w400,
              // ),
            ),
            10.ph,
            CupertinoTextField(
              controller: controller,
              obscureText: isObscure,
              placeholder: Strings.password,
              // suffix: CupertinoButton(
              //   onPressed: onTapSuffix,
              //   child: SvgPicture.asset(
              //     !isObscure
              //         ? Assets.iconsVisibilityOff
              //         : Assets.iconsVisibilityOn,
              //   ),
              // ),
            ),
          ],
        ),
        actions: <Widget>[
          CupertinoDialogAction(
            child: const Text(
              "Cancel",
              // style: AppTextTheme.titleMediumBlack16?.copyWith(
              //   color: theme.primaryColor,
              //   fontSize: 17.sp,
              //   fontWeight: FontWeight.w500,
              // ),
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            onPressed: onSubmit,
            child: const Text(
              "Confirm",
              // style: AppTheme..titleMediumBlack16?.copyWith(
              //   color: colorScheme.blueGray900,
              //   fontSize: 17.sp,
              //   fontWeight: FontWeight.w500,
              // ),
            ),
          ),
        ],
      ),
    );
  }
}
