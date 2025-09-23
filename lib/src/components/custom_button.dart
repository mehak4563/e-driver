import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart'; // Ensure this import is included

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final bool loader, enabled;
  final Color? backgroundColor, textColor, borderColor;
  final double height;
  final double width;
  final double? borderRadius;
  final Widget? prefixIcon;

  const CustomButton({
    super.key,
    this.textColor,
    this.borderColor,
    this.height = 56,
    required this.text,
    required this.onTap,
    this.enabled = true,
    this.loader = false,
    this.backgroundColor,
    this.width = double.infinity,
    this.borderRadius,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: enabled
            ? loader
                ? AppColors.primaryDGrey
                : (backgroundColor ?? AppColors.primaryBlack)
            : AppColors.borderGrey,
        borderRadius: BorderRadius.circular(borderRadius ?? 30),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: enabled ? onTap : null,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: 1.5,
              color: borderColor ?? AppColors.borderGrey,
            ),
            borderRadius: BorderRadius.circular(borderRadius ?? 30),
          ),
          backgroundColor:
              Colors.transparent, // Ensure button background is transparent
          elevation: 0, // Remove any additional elevation
        ),
        child: loader
            ? const SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 4.0,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (prefixIcon !=
                      null) // Display the prefix icon if it's provided
                    Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: prefixIcon,
                    ),
                  Visibility(
                    visible: text == 'Done',
                    child: const Padding(
                      padding: EdgeInsets.only(right: 10.0),
                      //   child: SvgPicture.asset(AppAssets.iconCheck),
                    ),
                  ),
                  Text(
                    text,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: enabled
                              ? (textColor ?? Colors.white)
                              : AppColors.borderGrey,
                        ),
                  ),
                ],
              ),
      ),
    );
  }
}
