import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/base_api_service.dart';
import 'package:edriver_updated/src/core/services/network_service/entities/file_entity.dart';
import 'package:edriver_updated/src/core/services/network_service/entities/loader_entity.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/modules/user/profile/data/dtos/profile_dto.dart';
import 'package:edriver_updated/src/modules/user/profile/data/dtos/update_profile_dto.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/entities/update_profile_entity.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/repository/profile_repo.dart';

///
///
class ProfileRepositoryImpl implements ProfileRepository {
  final BaseApiService _apiService;

  ProfileRepositoryImpl(this._apiService);
  @override
  Future<GetProfileModel> getProfile() async {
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
          endpoint: ApiRoutes.profile,
        ),
      );
      return getProfileModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<UpdateProfileModel> updateProfile(
      UpdateProfileEntity updateUserEntity, String imagePath) async {
    try {
      var response = imagePath == ''
          ? await _apiService.requestPOST(
              headers: {
                "Content-Type": "application/json",
                "Authorization": "Bearer ${AuthHandler.ref.acessToken}",
              },
              apiRoute: ApiRouteEntity(
                base: ApiRoutes.baseUrl,
                endpoint: ApiRoutes.updateUserProfile,
              ),
              data: updateUserEntity.toJson(),
            )
          : await _apiService.requestMultiPartPOST(
              apiRoute: ApiRouteEntity(
                base: ApiRoutes.baseUrl,
                endpoint: ApiRoutes.updateUserProfile,
              ),
              files: [
                FileEntity(
                  name: 'image',
                  path: imagePath,
                ),
              ],
              data: updateUserEntity.toJson(),
              headers: {
                "Content-Type": "application/json",
                "Authorization": "Bearer ${AuthHandler.ref.acessToken}",
              },
            );
      return updateProfileModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e');
      rethrow;
    }
  }
}
