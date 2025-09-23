import 'dart:io';

import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/services/registry_service/di.dart';
import 'package:edriver_updated/src/core/utils/app_constants.dart';
import 'package:edriver_updated/src/core/utils/app_helpers.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/core/utils/buffers.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/screens/bottom_nav_bar.dart';
import 'package:edriver_updated/src/modules/user/authentication/data/dto/change_password_dto.dart';
import 'package:edriver_updated/src/modules/user/authentication/data/dto/forgot_password_dto.dart';
import 'package:edriver_updated/src/modules/user/authentication/data/dto/registration_dto.dart';
import 'package:edriver_updated/src/modules/user/authentication/data/dto/reset_password_dto.dart';
import 'package:edriver_updated/src/modules/user/authentication/data/dto/sign_in_dto.dart';
import 'package:edriver_updated/src/modules/user/authentication/data/dto/verify_otp.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/change_password_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/forgot_password_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/registration_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/reset_password_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/sign_in_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/verify_otp_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/repositories/auth_repo.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/usecase/change_password_usecase.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/usecase/forgot_password_usecase.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/usecase/reset_password_usecase.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/usecase/signin_usecase.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/usecase/signup_usecase.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/usecase/verify_otp_usecase.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/screens/login_screen.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/screens/reset_new_password_screen.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/screens/verify_otp_screen.dart';
import 'package:edriver_updated/src/modules/user/home/presentation/screens/home_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:image_picker/image_picker.dart';

final authProvider = ChangeNotifierProvider.autoDispose((_) => AuthProvider());

class AuthProvider extends ChangeNotifier with Buffers {
  ImageProvider image = NetworkImage(IMAGE_VENDOR);
  // final Prefs _prefs = locator<Prefs>();

  AuthProvider() {
    email = TextEditingController();
    password = TextEditingController();
    bName = TextEditingController();
    bDesc = TextEditingController();
    bPhone = TextEditingController();
    pass = TextEditingController();
    confirmPass = TextEditingController();
    fEmail = TextEditingController();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    bName.dispose();
    bDesc.dispose();
    bPhone.dispose();
    pass.dispose();
    confirmPass.dispose();
    fEmail.dispose();
    super.dispose();
  }

  late TextEditingController email, fEmail, password;
  late TextEditingController pass, confirmPass;
  late TextEditingController bName, bDesc, bPhone;
  final loginFormKey = GlobalKey<FormState>();
  final signUpFormKey = GlobalKey<FormState>();
  bool visible = false;
  bool cVisible = false;
  //String selectedValue = Role.Blood.name;

  void toggle() {
    visible = !visible;
    notifyListeners();
  }

  void cToggle() {
    cVisible = !cVisible;
    notifyListeners();
  }

  // void onChanged(String? newValue) {
  //   selectedValue = newValue!;
  //   appPrint(selectedValue);
  //   notifyListeners();
  // // }
  // validateLogin() async {
  //   if (!loginFormKey.currentState!.validate()) {
  //     await _prefs.store(Prefs.kUserRole, selectedValue);
  //     _login();
  //   }
  // }

  XFile? pickedFile;
  File? loadedFile;

  pickFile() async {
    pickedFile = await AppHelpers.pick();
    appPrint("***PATH: ${pickedFile!.name}***");
    loadedFile = File(pickedFile!.path);
    appPrint("***PATH: ${loadedFile!.absolute}***");
    notifyListeners();
  }

  validateProfile() {
    // if () {
    //   _update();
    // }
  }

  void clearControllers() {
    email.clear();
    password.clear();
    pass.clear();
    confirmPass.clear();
    bName.clear();
    bDesc.clear();
    bPhone.clear();
    fEmail.clear();
    notifyListeners();
  }

  Future<void> onAnimationCompleted() async {
    try {
      final loggedIn = await AuthHandler.ref.isLoggedIn;

      if (loggedIn) {
        await AuthHandler.ref.init();

        final role = AuthHandler.ref.userRole ?? 'user';
        if (kDebugMode) {
          print('User role: $role');
        }

        if (role == 'driver') {
          AppRouter.pushReplacement(const BottomNavBar());
        } else {
          AppRouter.pushReplacement(const HomePage());
        }
      } else {
        AppRouter.pushReplacement(const LoginPage());
      }
    } catch (e) {
      appPrint(e.toString());
      AppRouter.pushReplacement(const LoginPage());
    }
  }

  final SignUpUseCase _signUpUseCase = SignUpUseCase(locator<AuthRepository>());
  final SignInUseCase _signInUseCase = SignInUseCase(locator<AuthRepository>());
  final ForgotPasswordUsecase _forgotPasswordUsecase =
      ForgotPasswordUsecase(locator<AuthRepository>());

  final VerifyOtpUsecase _verifyOtpUseCase =
      VerifyOtpUsecase(locator<AuthRepository>());
  final ResetPasswordUsecase _resetPasswordUsecase =
      ResetPasswordUsecase(locator<AuthRepository>());

  final ChangePasswordUsecase _changePasswordUsecase =
      ChangePasswordUsecase(locator<AuthRepository>());

  SignUpModel? signUpData;

  Future<void> signUp(SignUpEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.signUp,
      onSuccess: () async {
        signUpData = await _signUpUseCase.execute(entity);
        _signUpCallback(signUpData);
      },
    );
  }

  _signUpCallback(SignUpModel? data) {
    AppRouter.pushReplacement(const LoginPage());
  }

  SignInModel? signInData;

  Future<void> logIn(SignInEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.signIn,
      onSuccess: () async {
        signInData = await _signInUseCase.execute(entity);
        _signInCallback(signInData);
      },
    );
  }

  _signInCallback(SignInModel? signInData) async {
    final user = signInData?.data?.user;
    final token = signInData?.data?.token;
    final role = user?.role ?? 'user';

    await AuthHandler.ref.storeToken(token, true);
    AuthHandler.ref.setupUser(user, true);

    if (role == 'driver') {
      AppRouter.pushReplacement(const BottomNavBar());
    } else {
      AppRouter.pushReplacement(const HomePage());
    }
  }

  ForgotPasswordModel? forgotPasswordData;

  Future<void> forgotPassword(ForgotPasswordEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.signIn,
      onSuccess: () async {
        forgotPasswordData = await _forgotPasswordUsecase.execute(entity);
        AppRouter.back();
        AppRouter.push(
          OtpScreen(
            email: entity.email.toString(),
          ),
        );
      },
    );
  }

  VerifyOtpModel? verifyOtpData;

  Future<void> verifyOtp(VerifyOtpEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.verifyOtp,
      onSuccess: () async {
        verifyOtpData = await _verifyOtpUseCase.execute(entity);
        AppRouter.push(
          CreateNewPassword(
              email: entity.email.toString(), otp: entity.otpCode.toString()),
        );
      },
    );
  }

  ResetPasswordModel? resetPasswordData;

  Future<void> resetPassword(ResetPasswordEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.resetPassword,
      onSuccess: () async {
        resetPasswordData = await _resetPasswordUsecase.execute(entity);
      },
    );
  }

  ChangePasswordModel? changePasswordData;
  Future<void> changePassword(ChangePasswordEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.changePassword,
      onSuccess: () async {
        changePasswordData = await _changePasswordUsecase.execute(entity);
      },
    );
  }
}
