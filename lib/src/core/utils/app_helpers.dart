import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../components/prompts.dart';

class AppHelpers {

  static final ImagePicker _picker = ImagePicker();

  static Future<XFile?> pick() async {
    return await _picker.pickImage(source: ImageSource.gallery);
  }

  static Future<XFile?> capture() async {
    return await _picker.pickImage(source: ImageSource.camera);
  }
  static Future<XFile?> captureDevice({CameraDevice? cameraDevice}) async {
    final ImagePicker picker = ImagePicker();
    return await picker.pickImage(source: ImageSource.camera, preferredCameraDevice: CameraDevice.front);
  }
  static Future<DateTime?> pickDate(BuildContext context) async {
    return await showDatePicker (
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
    );
  }

  static Future<TimeOfDay?> pickTime(BuildContext context) async {
    return await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
  }
  static Future<void> handleDateTimePicker(
      BuildContext context,
      ValueNotifier<DateTime?> dateNotifier,
   //   ValueNotifier<TimeOfDay?> timeNotifier,
      bool isDate,
      ) async {
    if (isDate) {
      final pickedDate = await pickDate(context);
      if (pickedDate != null) {
        dateNotifier.value = pickedDate;
      }
    } else {
      // final pickedTime = await pickTime(context);
      // if (pickedTime != null) {
      //   timeNotifier.value = pickedTime;
      // }
    }
  }


  static Future<XFile?> selectImageSource(BuildContext context) async {
    return showModalBottomSheet<XFile?>(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library,color: AppColors.appColor2,),
                title: const CustomText("Pick from Gallery"),
                onTap: () async {
                  // ignore: use_build_context_synchronously
                  Navigator.pop(context, await pick());
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt,color: AppColors.appColor2,),
                title: const CustomText("Capture from Camera"),
                onTap: () async {
                  // ignore: use_build_context_synchronously
                  Navigator.pop(context, await capture());
                },
              ),
            ],
          ),
        );
      },
    );
  }



  /// Give time like 3 minutes/seconds ago etc
  static String getFormattedDate(DateTime date) {
    DateTime dateTime = DateTime.now().toLocal();
    DateTime newDate = date.toLocal();
    int inDays = dateTime.difference(date.toLocal()).inDays;
    int inHours = dateTime.difference(date.toLocal()).inHours;
    int inMinutes = dateTime.difference(date.toLocal()).inMinutes;
    int inSeconds = dateTime.difference(date.toLocal()).inSeconds;
    if (dateTime.year == newDate.year) {
      if (dateTime.month == newDate.month) {
        if (dateTime.day == newDate.day) {
          if (inHours > 0) {
            return "$inHours hours";
          } else if (inMinutes > 0) {
            return "$inMinutes minutes";
          } else {
            return "$inSeconds seconds";
          }
        } else if (inDays == 1 || inDays == 0) {
          return "yesterday";
        } else {
          return "Earlier";
        }
      }
      return "Earlier";
    }
    return "Earlier";
  }

  static DateFormat formatter = DateFormat('yyyy-MM-dd');

  static copyToClipboard(value) {
    Clipboard.setData(ClipboardData(text: value)).then(
          (_) => Prompts.showSnackBar("Text copied to clipboard"),
    );
  }


}
