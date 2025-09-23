import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/base_api_service.dart';
import 'package:edriver_updated/src/core/services/network_service/entities/loader_entity.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/modules/user/home/data/dtos/get_all_packages.dart';
import 'package:edriver_updated/src/modules/user/home/data/dtos/get_single_package_dto.dart';
import 'package:edriver_updated/src/modules/user/home/domain/repository/home_repo.dart';
///
///
class HomeRepositoryImpl implements HomeRepository {
  final BaseApiService _apiService;

  HomeRepositoryImpl(this._apiService);
  @override
  Future<GetAllPackagesModel> getAllPackage() async {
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
          endpoint: ApiRoutes.getAllPackages,
        ),
      );
      return getAllPackagesModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }
    @override

  Future<GetSinglePackagesModel> getSinglePackage(int packageId)async{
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
          endpoint: "${ApiRoutes.getAllPackages}/$packageId",
        ),
      );
      return getSinglePackagesModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }
}
