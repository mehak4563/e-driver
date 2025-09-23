import 'package:edriver_updated/src/core/services/network_service/base_api_service.dart';
import 'package:edriver_updated/src/core/services/network_service/entities/file_entity.dart';
import 'package:edriver_updated/src/core/services/network_service/entities/loader_entity.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/basic_info_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/cnic_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/get_bank_detail_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/get_registation_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/license_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/phone_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/post_bank_details_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/post_confrimation_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/post_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/bank_details_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/basic_info_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/cnic_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/license_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/phone_registration_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/post_confrimation_registration_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/post_registration_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';
import 'package:flutter/foundation.dart';

///
///
class DriverAuthRepositoryImpl implements DriverAuthRepository {
  final BaseApiService _apiService;

  DriverAuthRepositoryImpl(this._apiService);

  @override
  Future<BasicInfoModel> basicInformation(
      BasicInfoEntity basicInfoEntity, String imagePath) async {
    try {
      var response = imagePath == ''
          ? await _apiService.requestPOST(
              headers: {
                "Content-Type": "application/json",
              },
              apiRoute: ApiRouteEntity(
                base: ApiRoutes.driverUrl,
                endpoint: ApiRoutes.basicInformation,
              ),
              data: basicInfoEntity.toJson(),
            )
          : await _apiService.requestMultiPartPOST(
              apiRoute: ApiRouteEntity(
                base: ApiRoutes.driverUrl,
                endpoint: ApiRoutes.basicInformation,
              ),
              files: [
                FileEntity(
                  name: 'driverPicture',
                  path: imagePath,
                ),
              ],
              data: basicInfoEntity.toJson(),
              headers: {
                "Content-Type": "application/json",
              },
            );
      return basicInfoModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e');
      rethrow;
    }
  }

  @override
  Future<CnicModel> cnic(CnicEntity cnicEntity, String cnicFrontImage,
      String cnicBackImage) async {
    try {
      var response = await _apiService.requestMultiPartPOST(
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.driverUrl,
          endpoint: ApiRoutes.cnic,
        ),
        files: [
          FileEntity(
            name: 'cnicFront',
            path: cnicFrontImage,
          ),
          FileEntity(
            name: 'cnicBack',
            path: cnicBackImage,
          ),
        ],
        data: cnicEntity.toJson(),
        headers: {
          "Content-Type": "application/json",
          'Accept': 'application/json'
        },
      );
      return cnicModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e');
      rethrow;
    }
  }

  @override
  Future<GetBankDetailsModel> getBankDetails() async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      var response = await _apiService.requestGET(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.getBankDetails,
        ),
      );
      return getBankDetailsModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<LicenseModel> postLicense(LicenseEntity entity,
      String licenseFrontImage, String licenseBackImage) async {
    try {
      var response = await _apiService.requestMultiPartPOST(
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.driverUrl,
          endpoint: ApiRoutes.postLicense,
        ),
        files: [
          FileEntity(
            name: 'licenseFront',
            path: licenseFrontImage,
          ),
          FileEntity(
            name: 'licenseBack',
            path: licenseBackImage,
          ),
        ],
        data: entity.toJson(),
        headers: {
          "Content-Type": "application/json",
          'Accept': 'application/json'
        },
      );
      return licenseModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e');
      rethrow;
    }
  }

  @override
  Future<RegistrationModel> registeration(RegistrationEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.driverUrl,
          endpoint: ApiRoutes.confrimRegistration,
        ),
        data: entity.toJson(),
      );
      return registrationModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<GetRegistrationModel> getRegisteration(String phoneNumber) async {
    try {
      final headers = {'Content-Type': 'application/json'};
      if (kDebugMode) {
        print('==============================================');
      }
      if (kDebugMode) {
        print(phoneNumber);
      }
      var response = await _apiService.requestGET(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.driverUrl,
          endpoint: "registration-info?phone=$phoneNumber",
        ),
      );
      if (kDebugMode) {
        print('===========================================================');
        print(phoneNumber);
      }
      return getRegistrationModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<PhoneRegistrationModel> phoneRegistration(
      PhoneRegistrationEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.driverUrl,
          endpoint: ApiRoutes.phoneRegistration,
        ),
        data: entity.toJson(),
      );
      return phoneRegistrationModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<PostBankModel> postBankDetails(BankDetailsEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.driverUrl,
          endpoint: ApiRoutes.bankDetail,
        ),
        data: entity.toJson(),
      );
      return postBankModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<PostConfirmRegistrationModel> postConfirmRegistration(
      PostConfirmRegistrationEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json'
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.driverUrl,
          endpoint: ApiRoutes.postConfirmRegistration,
        ),
        data: entity.toJson(),
      );
      return postConfirmRegistrationModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }
}
