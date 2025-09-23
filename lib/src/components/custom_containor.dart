import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final double? borderRadius;
  final List<BoxShadow>? boxShadow;
  final double? height;

  const CustomContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(8),
    this.margin = const EdgeInsets.symmetric(vertical: 4, horizontal: 2.5),
    this.color = Colors.white,
    this.borderRadius = 8,
    this.boxShadow = const [
      BoxShadow(
        blurRadius: 4,
        spreadRadius: 2,
        color: AppColors.borderGrey,
        offset: Offset(2, 2),
      ),
    ],
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      margin: margin,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(borderRadius!),
        boxShadow: boxShadow,
      ),
      child: child,
    );
  }
}
