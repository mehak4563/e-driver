import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/base_api_service.dart';
import 'package:edriver_updated/src/core/services/network_service/entities/loader_entity.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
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

///
///
class AuthRepositoryImpl implements AuthRepository {
  final BaseApiService _apiService;

  AuthRepositoryImpl(this._apiService);
  @override
  Future<SignUpModel> signUp(SignUpEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.signUp,
        ),
        data: entity.toJson(),
      );
      return signUpModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

    @override
  Future<SignInModel> logIn(SignInEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.signIn,
        ),
        data: entity.toJson(),
      );
      return signInModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }
 @override
  Future<ForgotPasswordModel> forgotPassword(ForgotPasswordEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.forgotPassword,
        ),
        data: entity.toJson(),
      );
      return forgotPasswordModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }
  @override
  Future<VerifyOtpModel> verifyOtp(VerifyOtpEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.verifyOtp,
        ),
        data: entity.toJson(),
      );
      return verifyOtpModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

 @override
  Future<ResetPasswordModel> resetPassword(ResetPasswordEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',

      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.resetPassword,
        ),
        data: entity.toJson(),
      );
      return resetPasswordModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }
 @override
  Future<ChangePasswordModel> changePassword(ChangePasswordEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.changePassword,
        ),
        data: entity.toJson(),
      );
      return changePasswordModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }


}
