// import 'dart:convert';
// import 'package:edriver/src/core/utils/app_routers.dart';
// import 'package:edriver/src/core/utils/buffers.dart';
// import 'package:edriver/src/modules/user/authentication/models/auth_model.dart';
// import 'package:edriver/src/modules/user/home/presentation/screens/home_screen.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';

// final authController = ChangeNotifierProvider.autoDispose(
//   (ref) => AuthController(),
// );

// class AuthController extends ChangeNotifier with Buffers {
//   AuthController() {
//     fetchUser();
//   }
//   bool? isRemembered = true;
//   bool card1 = false;
//   bool card2 = false;
//   bool card3 = false;
//   bool isLoading = false;
//   bool isLoadingSignUp = false;
//   void changeLoading(bool value) {
//     isLoading = value;
//     notifyListeners();
//   }

//   void changeLoadingSignUp(bool value) {
//     isLoadingSignUp = value;
//     notifyListeners();
//   }

//   UserModel? userModel;
//   void updateCard1(bool value) {
//     card1 = value;
//     notifyListeners();
//   }

//   void updateCard2(bool value) {
//     card2 = value;
//     notifyListeners();
//   }

//   void updateCard3(bool value) {
//     card3 = value;
//     notifyListeners();
//   }

//   void updateRemembered(bool? value) {
//     isRemembered = value;
//     notifyListeners();
//   }

//   Future<void> onAnimationCompleted() async {
//     if (kDebugMode) {
//       print("[UserModel]: $userModel");
//     }
//     if (userModel != null) {
//       AppRouter.pushReplacement(const HomePage());
//     } else {
//       AppRouter.pushReplacement(loginScreen);
//     }
//   }

//   final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

//   get loginScreen => null;
//   void fetchUser() async {
//     try {
//       var data = await _secureStorage.read(key: 'user');
//       if (kDebugMode) {
//         print(data);
//       }
//       if (data != null) {
//         userModel = UserModel.fromJson(jsonDecode(data));
//       }
//     } catch (e) {
//       if (kDebugMode) {
//         print("Error fetching user: $e");
//       }
//     }
//   }
// }
