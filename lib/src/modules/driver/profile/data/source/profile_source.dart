import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/base_api_service.dart';
import 'package:edriver_updated/src/core/services/network_service/entities/file_entity.dart';
import 'package:edriver_updated/src/core/services/network_service/entities/loader_entity.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/driver_profile.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_bankdetails_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_cnic_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_license_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_profile.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_bankdetails_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_cnic_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_license_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_profile_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/repository/profile_repo.dart';

class DriverProfileRepositoryImpl implements DriverProfileRepository {
  final BaseApiService _apiService;

  DriverProfileRepositoryImpl(this._apiService);

  @override
  Future<GetDriverProfile> getDriverProfile() async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
      };
      var response = await _apiService.requestGET(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.getDriverProfile,
        ),
      );
      return getDriverProfileFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<UpdateLicenseModel> updateLicense(UpdateLicenseEntity entity,
      String licenseFrontImage, String licenseBackImage) async {
    try {
      if (licenseFrontImage.isEmpty && licenseBackImage.isEmpty) {
        var response = await _apiService.requestPOST(
          headers: {
            "Content-Type": "application/json",
            'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
          },
          apiRoute: ApiRouteEntity(
            base: ApiRoutes.baseUrl,
            endpoint: ApiRoutes.updateLicense,
          ),
          data: entity.toJson(),
        );
        return updateLicenseModelFromJson(response);
      }

      List<FileEntity> files = [];
      if (licenseFrontImage.isNotEmpty) {
        files.add(FileEntity(name: 'licenseFront', path: licenseFrontImage));
      }
      if (licenseBackImage.isNotEmpty) {
        files.add(FileEntity(name: 'licenseBack', path: licenseBackImage));
      }

      var response = await _apiService.requestMultiPartPOST(
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.updateLicense,
        ),
        files: files,
        data: entity.toJson(),
        headers: {
          "Content-Type": "application/json",
          'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
        },
      );

      return updateLicenseModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e');
      rethrow;
    }
  }

  @override
  Future<UpdateBankDetailsModel> updateBankDetails(
      UpdateBankDetailsEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        "Content-Type": "application/json",
        'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.updateBankDetails,
        ),
        data: entity.toJson(),
      );
      return updateBankDetailsModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<UpdateCnicModel> updateCnic(UpdateCnicEntity entity,
      String cnicFrontImage, String cnicBackImage) async {
    try {
      if (cnicFrontImage.isEmpty && cnicBackImage.isEmpty) {
        var response = await _apiService.requestPOST(
          headers: {
            "Content-Type": "application/json",
            'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
          },
          apiRoute: ApiRouteEntity(
            base: ApiRoutes.baseUrl,
            endpoint: ApiRoutes.updateCnic,
          ),
          data: entity.toJson(),
        );
        return updateCnicModelFromJson(response);
      }

      List<FileEntity> files = [];
      if (cnicFrontImage.isNotEmpty) {
        files.add(FileEntity(name: 'cnicFront', path: cnicFrontImage));
      }
      if (cnicBackImage.isNotEmpty) {
        files.add(FileEntity(name: 'cnicBack', path: cnicBackImage));
      }

      var response = await _apiService.requestMultiPartPOST(
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.updateCnic,
        ),
        files: files,
        data: entity.toJson(),
        headers: {
          "Content-Type": "application/json",
          'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
        },
      );

      return updateCnicModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e');
      rethrow;
    }
  }

  @override
  Future<UpdateDriverProfileModel> updateDriverProfile(
      UpdateDriverProfileEntity entity, String imagePath) async {
    try {
      var response = imagePath == ''
          ? await _apiService.requestPOST(
              headers: {
                "Content-Type": "application/json",
                'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
              },
              apiRoute: ApiRouteEntity(
                base: ApiRoutes.baseUrl,
                endpoint: ApiRoutes.updateProfile,
              ),
              data: entity.toJson(),
            )
          : await _apiService.requestMultiPartPOST(
              apiRoute: ApiRouteEntity(
                base: ApiRoutes.baseUrl,
                endpoint: ApiRoutes.updateProfile,
              ),
              files: [
                FileEntity(
                  name: 'driverPicture',
                  path: imagePath,
                ),
              ],
              data: entity.toJson(),
              headers: {
                "Content-Type": "application/json",
                'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
              },
            );
      return updateDriverProfileModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e');
      rethrow;
    }
  }
}
