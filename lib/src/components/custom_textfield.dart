import 'dart:async';

import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatefulWidget {
  final Widget? suffixIcon, prefix, prefixIcon;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final TextCapitalization? textCapitalization;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;
  final bool? obscureText, enabled;
  final String? hint, label;
  final Color? fillColor, borderColor;
  final int? maxLines, maxLength;
  final AutovalidateMode? autoValidateMode;
  final List<TextInputFormatter>? inputformater;
  final double? height, width, borderRadius;
  final bool removeSpacing;
  final bool removeSpecialCharacter;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    this.label,
    this.hint,
    this.prefix,
    this.validator,
    this.suffixIcon,
    this.prefixIcon,
    this.controller,
    this.obscureText,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization,
    this.maxLines,
    this.enabled,
    this.fillColor,
    this.borderColor,
    this.autoValidateMode,
    this.maxLength,
    this.inputformater,
    this.height,
    this.width,
    this.borderRadius,
    this.removeSpacing = false,
    this.removeSpecialCharacter = false,
    this.onChanged,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.removeSpacing) {
      widget.controller?.addListener(removeSpaces);
    }
  }

  void removeSpaces() {
    String? text = widget.controller?.text;
    if (text!.contains(' ')) {
      _timer?.cancel();
      _timer = Timer(const Duration(milliseconds: 500), () {
        widget.controller?.text = text.replaceAll(' ', '');
        widget.controller?.selection = TextSelection.fromPosition(
          TextPosition(offset: widget.controller!.text.length),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      inputFormatters: widget.inputformater ?? [],
      enabled: widget.enabled ?? true,
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.top,
      textInputAction: widget.textInputAction ?? TextInputAction.next,
      textCapitalization: widget.textCapitalization ?? TextCapitalization.words,
      controller: widget.controller,
      obscureText: widget.obscureText ?? false,
      autovalidateMode:
          widget.autoValidateMode ?? AutovalidateMode.onUserInteraction,
      keyboardType: widget.keyboardType ?? TextInputType.text,
      validator: widget.validator,
      maxLines: widget.maxLines ?? 1,
      maxLength: widget.maxLength,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        counterText: "",
        filled: true,
        fillColor: widget.fillColor ?? AppColors.primaryWhite,
        enabledBorder: OutlineInputBorder(
          borderSide:
              BorderSide(color: widget.borderColor ?? AppColors.textFeild),
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.appColor2),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              BorderSide(color: widget.borderColor ?? AppColors.textFeild),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.errorRed),
        ),
        hintText: widget.hint,
        isDense: true,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.suffixIcon ??
            Padding(
              padding: EdgeInsets.only(left: 4.sp),
              child: const Icon(
                Icons.visibility,
                color: AppColors.transparent,
              ),
            ),
        hintStyle: const TextStyle(
          color: AppColors.textFeildtext,
          fontSize: 16,
        ),
        labelStyle: const TextStyle(
          color: AppColors.primarydarkBlueNavy,
          fontSize: 16,
        ),
      ),
    );
  }
}