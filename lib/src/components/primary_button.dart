import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';

class PrimaryButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final bool loader, enabled;
  final Color? textColor, borderColor;
  final double? height, width, borderRadius;
  final Color? backgroundColor;
  final bool useGradient; // NEW PARAMETER

  const PrimaryButton({
    Key? key,
    this.textColor,
    this.borderColor,
    this.height = 48,
    required this.text,
    required this.onTap,
    this.enabled = true,
    this.loader = false,
    this.width = double.infinity,
    this.borderRadius,
    this.backgroundColor,
    this.useGradient = true, // default to true
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        
        decoration: BoxDecoration(
          gradient: useGradient && enabled
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF03A9C2),
                    Color(0xFF003744),
                  ],
                )
              : null,
          color: !useGradient
              ? (enabled
                  ? (backgroundColor ?? AppColors.primaryWhite)
                  : AppColors.primaryWhite)
              : null,
          borderRadius: BorderRadius.circular(borderRadius ?? 30),
          boxShadow: enabled && useGradient
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    offset: const Offset(0, 4),
                    blurRadius: 4,
                  ),
                ]
              : null,
        ),
        child: ElevatedButton(
          
          onPressed: enabled ? onTap : null,
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 8),
            ),
            elevation: 0,
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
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
                    Visibility(
                      visible: text == Strings.submitted,
                      child: Padding(
                        padding: EdgeInsets.only(right: 10.w),
                        // child: SvgPicture.asset(AppAssets.iconCheck),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        text,
                        textAlign: TextAlign.center,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: enabled
                                      ? (textColor ?? Colors.white)
                                      : AppColors.borderGrey,
                                ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
