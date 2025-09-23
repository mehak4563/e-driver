import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:flutter/material.dart';

class PrimaryDialog extends StatelessWidget {
  final VoidCallback onConfirm;
  final Widget? titleWidget;
  final Widget? contentwidget;
  final String? title;
  final String? content;
  final EdgeInsetsGeometry? contentPadding;
  final EdgeInsetsGeometry? titlePadding;
  final EdgeInsetsGeometry? actionsPadding;
  final EdgeInsets? insetPadding;
  final List<Widget>? actions;
  const PrimaryDialog(
      {super.key,
      required this.onConfirm,
      this.title,
      this.contentwidget,
      this.titleWidget,
      this.content,
      this.contentPadding,
      this.titlePadding,
      this.insetPadding,
      this.actionsPadding,
      this.actions});
  Future<dynamic> execute() {
    return showDialog(
      context: AppRouter.context,
      barrierDismissible: false,
      builder: (context) {
        return PrimaryDialog(
          onConfirm: onConfirm,
          titleWidget: titleWidget,
          contentwidget: contentwidget,
          title: title,
          content: content,
          contentPadding: contentPadding,
          titlePadding: titlePadding,
          insetPadding: insetPadding,
          actionsPadding: actionsPadding,
          actions: actions,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.primaryWhite,
      titlePadding: titlePadding,
      contentPadding: contentPadding,
      insetPadding: insetPadding,
      actionsPadding: actionsPadding,
      title: Center(
        child: titleWidget ??
            Text(
              '$title',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryBlack,
                  ),
            ),
      ),
      content: Padding(
        padding: AppInsets.symmetric(horizontal: 20),
        child: contentwidget ??
            Text(
              '$content',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
      ),
      actions: actions ??
          [
            Row(
              children: [
                // Expanded(
                //   child: TextButton(
                //     onPressed: () {
                //       Navigator.of(context).pop(); // Close dialog
                //     },
                //     style: TextButton.styleFrom(
                //       shape: RoundedRectangleBorder(borderRadius: 12.circular),
                //     ),
                //     child: const Text('Cancel'),
                //   ),
                // ),
                Expanded(
                  child: PrimaryButton(
                    borderRadius: 4,
                    useGradient: false,
                    backgroundColor: AppColors.errorRed.withOpacity(0.8),
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    text: 'Cancel',
                    textColor: Colors.black,
                  ),
                ),
                6.pw,
                Expanded(
                  child: PrimaryButton(
                    borderRadius: 4,
                    useGradient: false,
                    backgroundColor: AppColors.appColor,
                    //width: 120.w,
                    onTap: () {
                      Navigator.of(context).pop(); // Close dialog
                      onConfirm();
                    },
                    text: 'Confirm',
                  ),
                ),
              ],
            )
          ],
    );
  }
}
