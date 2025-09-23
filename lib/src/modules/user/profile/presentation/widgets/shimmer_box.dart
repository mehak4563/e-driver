import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerBox extends StatelessWidget {
  final bool? showIcon;
  final double? height, width, borderRadius;
  const ShimmerBox({
    super.key,
    this.width,
    this.height,
    this.showIcon,
    this.borderRadius,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 34.sp,
      height: height ?? 34.sp,
      child: Shimmer.fromColors(
        baseColor: Colors.grey,
        highlightColor: Colors.white70,
        direction: ShimmerDirection.ltr,
        child: Container(
          alignment: Alignment.bottomLeft,
          decoration: BoxDecoration(
            color: Colors.white24,
            borderRadius: BorderRadius.circular(borderRadius ?? 10),
          ),
          child: showIcon == true
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset("asset/images/Logo.svg"),
                )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}











