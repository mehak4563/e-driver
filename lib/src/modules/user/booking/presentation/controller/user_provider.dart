
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
final userProvider =
ChangeNotifierProvider.autoDispose((_) => UserProvider());

class UserProvider extends ChangeNotifier {


  // XFile? pickedClassPicture;
  // File? loadedClassPicture;
  //
  // captureClassPicture() async {
  //   pickedClassPicture = await AppHelpers.capture();
  //   print("***PATH: ${pickedClassPicture!.name}***");
  //   loadedClassPicture = File(pickedClassPicture!.path);
  //   print("***PATH: ${loadedClassPicture!.absolute}***");
  //   notifyListeners();
  // }



  ///
  /// Instructor Details
  ///


  List<String> buffers = [];
  final String bufferId = 'start';

  // Future<void> startClass() async {
  //   try {
  //     print("START CLASS");
  //     buffers.add(bufferId);
  //     notifyListeners();
  //     var currentLocation = await LocationService().findUserCurrentLocation();
  //     print("currentLocation: ${currentLocation?.toJson()}");
  //     Prompts.popMessenger('Class Started Successfully', isSuccess: true);
  //   } finally {
  //     buffers.remove(bufferId);
  //     notifyListeners();
  //   }
  // }
  //
  // Future<void> endClass() async {
  //   try {
  //     print("END CLASS");
  //     buffers.add(bufferId);
  //     notifyListeners();
  //     var currentLocation = await LocationService().findUserCurrentLocation();
  //     print("currentLocation: ${currentLocation?.toJson()}");
  //     Prompts.popMessenger('Class Ended Successfully', isSuccess: true);
  //   } finally {
  //     buffers.remove(bufferId);
  //     notifyListeners();
  //   }
  // }

}
