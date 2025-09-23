// ignore_for_file: deprecated_member_use

import 'package:cached_network_image/cached_network_image.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/modules/user/profile/presentation/widgets/shimmer_box.dart';

class NetworkSnap extends StatelessWidget {
  final double? height, width, radius;
  final String? imageUrl;
  final String? imagePlaceHolder;
  final BoxFit? fit;
  final Color? color;
  final Widget Function(BuildContext, String, Object)? errorWidget;
  const NetworkSnap({
    super.key,
    this.fit,
    this.width,
    this.height,
    this.radius,
    this.imageUrl,
    this.color,
    this.imagePlaceHolder,
    this.errorWidget,
  });
  @override
  Widget build(BuildContext context) {
    // bool isValidUrl = (imageUrl ?? "").isValidUrl;
    // if (!isValidUrl) {
    //   return const SizedBox.shrink();
    // }
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius ?? 10.r),
      child: CachedNetworkImage(
        height: height ?? 34.sp,
        width: width ?? 34.sp,
        imageUrl: "$imageUrl",
        color: color,
        fit: fit ?? BoxFit.cover,
        placeholder: (_, __) => const ShimmerBox(),
        // errorWidget: (_, __, ___) => const SizedBox(),
        errorWidget: errorWidget ??
            (_, __, ___) => SvgPicture.asset(
                  imagePlaceHolder ?? 'asset/images/profile.svg',
                  fit: BoxFit.fill,
                  color: AppColors.appColor,
                ),
      ),
    );
  }
}
