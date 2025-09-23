import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ValueBox extends StatelessWidget {
  final IconData? icon;
  final String? value;
  final VoidCallback? onTap;
  final Color? iconColor;
  final String? hintText;
  final bool isTimeBox;
  final bool isLoading;

  const ValueBox({
    super.key,
    this.icon,
    this.onTap,
    this.value,
    this.iconColor,
    this.hintText,
    this.isTimeBox = false,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: isTimeBox ? 150.w : 62.w,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.appColor2),
          color: AppColors.transparent,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading) ...[
              const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor:
                      AlwaysStoppedAnimation<Color>(AppColors.appColor2),
                ),
              ),
              6.pw,
              const Flexible(
                child: Text(
                  "Loading...",
                  style: TextStyle(
                    color: AppColors.appColor2,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ] else ...[
              if (icon != null) ...[
                Icon(
                  icon,
                  color: iconColor ?? AppColors.appColor2,
                  size: 20,
                ),
                6.pw,
              ],
              Flexible(
                child: Text(
                  value ?? hintText ?? "Select",
                  style: TextStyle(
                    color: value == null ? Colors.grey : Colors.black,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
