// import 'package:dartz/dartz_streaming.dart' as dartz;
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';

class CountryCodeContainer extends StatelessWidget {
  final String countryCode;
  final String? flagIcon;
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final double? containerBorderRadius;

  const CountryCodeContainer({
    super.key,
    required this.countryCode,
    this.flagIcon,
    this.height,
    this.width,
    this.backgroundColor,
    this.textStyle,
    this.containerBorderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 48.h,
      width: width ?? 112.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(containerBorderRadius ?? 8),
        color: backgroundColor ?? AppColors.primaryBlack,
      ),
      child: Padding(
        padding: AppInsets.only(
          left: 16,
          right: 16,
        ),
        child: Row(
          children: [
            Text(
              countryCode,
              style: textStyle ??
                  Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primaryText,
                        fontWeight: FontWeight.w600,
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
