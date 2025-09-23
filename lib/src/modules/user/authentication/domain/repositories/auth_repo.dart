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

///
/// In domain repository we write abstract layer of API to manage it from implementation layer.
///
abstract interface class AuthRepository {
  Future<SignUpModel> signUp(SignUpEntity entity);
  Future<SignInModel> logIn(SignInEntity entity);
  Future<ForgotPasswordModel> forgotPassword(ForgotPasswordEntity entity);
  Future<VerifyOtpModel> verifyOtp(VerifyOtpEntity entity);
  Future<ResetPasswordModel> resetPassword(ResetPasswordEntity entity);
  Future<ChangePasswordModel> changePassword(ChangePasswordEntity entity);
}
