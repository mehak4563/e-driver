
import 'dart:async';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class DefaultTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String fieldName;
  final TextInputType? textInputType;
  final String? Function(String?)? validator;
  final bool obscureText;
  final bool? isLastField;
  final int? maxLines, maxLength, minLines;
  final List<TextInputFormatter>? inputformater;
  final TextCapitalization? textCapitalization;
  final bool removeSpacing;
  final Widget? prefixIcon;

  const DefaultTextField({
    super.key,
    required this.fieldName,
    this.controller,
    this.textInputType,
    this.validator,
    this.obscureText = false,
    this.isLastField,
    this.maxLines,
    this.maxLength,
    this.inputformater,
    this.textCapitalization,
    this.removeSpacing = false,
    this.prefixIcon,
    this.minLines,
  });

  @override
  State<DefaultTextField> createState() => _DefaultTextFieldState();
}

class _DefaultTextFieldState extends State<DefaultTextField> {
  Timer? _timer;
  late bool _obscureText;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;

    // Listener to reset obscureText when focus changes
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus && widget.obscureText) {
        setState(() {
          _obscureText = true; // Reset to obscure text
        });
      }
    });

    if (widget.removeSpacing) {
      widget.controller?.addListener(removeSpaces);
    }
  }

  void removeSpaces() {
    String? text = widget.controller?.text;
    if (text != null && text.contains(' ')) {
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
  void dispose() {
    if (widget.removeSpacing) {
      widget.controller?.removeListener(removeSpaces);
    }
    _timer?.cancel();
    _focusNode.dispose(); // Dispose focus node to avoid memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            blurRadius: 3,
            spreadRadius: 5,
            color: Colors.white10,
          ),
        ],
      ),
      child: TextFormField(
        controller: widget.controller,
        focusNode: _focusNode, // Attach focus node
        keyboardType: widget.textInputType ?? TextInputType.text,
        inputFormatters: widget.inputformater ?? [],
        textCapitalization:
            widget.textCapitalization ?? TextCapitalization.none,
        validator: widget.validator,

        textInputAction: widget.isLastField == true
            ? TextInputAction.done
            : TextInputAction.next,
        obscureText: _obscureText,
        minLines: widget.minLines ?? 1,
        maxLines: widget.maxLines ?? 1,
        maxLength: widget.maxLength,

        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          isDense: true,
          fillColor: AppColors.primaryWhite,
          hintText: widget.fieldName,
          hintStyle:  const TextStyle(
            color: AppColors.textFeild,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:  const BorderSide(
              color: AppColors.appColor2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: AppColors.errorRed,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(
              color: AppColors.errorRed,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:  const BorderSide(
              color: AppColors.textFeildtext,
            ),
          ),
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.obscureText
              ? IconButton(
                  icon: _obscureText
                      ? SvgPicture.asset(AppAssets.eyeOffIcn)
                      : SvgPicture.asset(AppAssets.eyeOnIcn),
                  color: AppColors.textFeild,
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }
}
