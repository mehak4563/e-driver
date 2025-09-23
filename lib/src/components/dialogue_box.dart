import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<bool?> showCustomExitDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Exit App"),
          content: const Text("Are you sure you want to exit the app?"),
          actions: <Widget>[
            TextButton(
              child:  Text("Cancel",style: TextStyle(color: AppColors.backgroundBloodColor),),
              onPressed: () {
                Navigator.of(context).pop(false);
              },
            ),
            TextButton(
              child: const Text("Exit"),
              onPressed: () {
                SystemNavigator.pop();

              },
            ),
          ],
        );
      },
    );
  }
