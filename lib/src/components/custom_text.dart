import 'package:edriver_updated/src/core/theme/app_textstyles.dart';
import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final TextStyle? textStyle;
  final AlignmentGeometry? alignment;
  final TextOverflow? overflow;
  final int? maxLines;

  const CustomText(
      this.text, {
        super.key,
        this.alignment,
        this.textStyle,
        this.textAlign,
        this.overflow,
        this.maxLines,
      });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment ?? Alignment.topLeft,
      child: Text(

        text,
        textAlign: textAlign ?? TextAlign.start,
        style: textStyle ?? AppTextStyles.simpleBlackTextStyle(),
        overflow: overflow,
        maxLines: maxLines,
      ),
    );
  }
}
